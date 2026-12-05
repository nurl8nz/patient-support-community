"""
Database helper used by every page of the application.

All SQL goes through four functions:
    query()      SELECT and return rows as dictionaries
    execute()    one INSERT / UPDATE / DELETE as a prepared statement
    call_proc()  CALL a stored procedure (actions with several steps)
    scalar()     SELECT that returns one value, like a function result

Errors from MySQL are turned into a DatabaseError with a message
that can be shown to the user.
"""
import mysql.connector
from flask import current_app, g

# MySQL error numbers we translate into readable messages
ER_SIGNAL_EXCEPTION = 1644      # SIGNAL SQLSTATE '45000' from our triggers and procedures
ER_DUP_ENTRY = 1062             # UNIQUE constraint
ER_CHECK_CONSTRAINT = 3819      # CHECK constraint
ER_NO_REFERENCED_ROW = 1452     # foreign key points to a row that does not exist
ER_ROW_IS_REFERENCED = 1451     # row is still used by another table
ER_DATA_TOO_LONG = 1406
ER_TRUNCATED_WRONG_VALUE = 1265  # for example an invalid ENUM value


class DatabaseError(Exception):
    """An error that is safe to show to the user."""


class ConnectionFailed(Exception):
    """The application could not connect to MySQL."""


# ---------------------------------------------------------------------
# Connection (one per request)
# ---------------------------------------------------------------------
def get_db():
    if "db" not in g:
        cfg = current_app.config
        try:
            g.db = mysql.connector.connect(
                host=cfg["DB_HOST"], port=cfg["DB_PORT"], user=cfg["DB_USER"],
                password=cfg["DB_PASSWORD"], database=cfg["DB_NAME"],
                autocommit=False,
            )
        except mysql.connector.Error as err:
            raise ConnectionFailed(
                "Could not connect to the MySQL database. Check that MySQL is running "
                f"and that the settings in the .env file are correct. ({err.msg})"
            ) from err
    return g.db


def close_db(exception=None):
    conn = g.pop("db", None)
    if conn is not None:
        conn.close()


def init_app(app):
    app.teardown_appcontext(close_db)


# ---------------------------------------------------------------------
# Error translation
# ---------------------------------------------------------------------
def _friendly(err):
    """Turn a mysql.connector error into a message for the user."""
    if err.errno == ER_SIGNAL_EXCEPTION:
        return err.msg                      # our own business-rule messages
    if err.errno == ER_DUP_ENTRY:
        text = err.msg.lower()
        if "username" in text:
            return "This username is already taken."
        if "email" in text:
            return "An account with this email already exists."
        if "name" in text:
            return "This name is already used. Choose another one."
        return "This item already exists."
    if err.errno == ER_CHECK_CONSTRAINT:
        return "Some of the values are not valid. Check the form and try again."
    if err.errno == ER_NO_REFERENCED_ROW:
        return "A related item was not found. It may have been deleted."
    if err.errno == ER_ROW_IS_REFERENCED:
        return "This item is still in use and cannot be deleted."
    if err.errno == ER_DATA_TOO_LONG:
        return "One of the values is too long."
    if err.errno == ER_TRUNCATED_WRONG_VALUE:
        return "One of the selected options is not valid."
    current_app.logger.error("Unexpected database error %s: %s", err.errno, err.msg)
    return "The database could not complete this action. Please try again."


# ---------------------------------------------------------------------
# Public helpers
# ---------------------------------------------------------------------
def query(sql, params=(), one=False):
    """Run a SELECT. Returns a list of dicts, or one dict / None when one=True."""
    cur = get_db().cursor(dictionary=True)
    try:
        cur.execute(sql, params)
        rows = cur.fetchall()
    except mysql.connector.Error as err:
        raise DatabaseError(_friendly(err)) from err
    finally:
        cur.close()
    if one:
        return rows[0] if rows else None
    return rows


def execute(sql, params=()):
    """Run one INSERT / UPDATE / DELETE and commit.
    Returns (lastrowid, rowcount)."""
    conn = get_db()
    cur = conn.cursor()
    try:
        cur.execute(sql, params)
        conn.commit()
        return cur.lastrowid, cur.rowcount
    except mysql.connector.Error as err:
        conn.rollback()
        raise DatabaseError(_friendly(err)) from err
    finally:
        cur.close()


def call_proc(name, args=()):
    """CALL a stored procedure and commit.
    Returns the list of arguments after the call, so OUT parameters can be read.
    Pass None in the position of an OUT parameter."""
    conn = get_db()
    cur = conn.cursor()
    try:
        result = cur.callproc(name, list(args))
        for _ in cur.stored_results():      # drain any result sets
            pass
        conn.commit()
        return list(result)
    except mysql.connector.Error as err:
        conn.rollback()
        raise DatabaseError(_friendly(err)) from err
    finally:
        cur.close()


def scalar(sql, params=()):
    """Run a SELECT that returns one value (for example a function call)."""
    cur = get_db().cursor()
    try:
        cur.execute(sql, params)
        row = cur.fetchone()
    except mysql.connector.Error as err:
        raise DatabaseError(_friendly(err)) from err
    finally:
        cur.close()
    return row[0] if row else None
