"""
Registration, login, logout, and access control.

g.user holds the logged-in user (or None) on every request.
Use @login_required and @moderator_required on routes that need them.
"""
import re
from functools import wraps

from flask import (Blueprint, flash, g, redirect, render_template, request,
                   session, url_for)
from werkzeug.security import check_password_hash, generate_password_hash

from . import db

bp = Blueprint("auth", __name__, url_prefix="/auth")

EMAIL_RE = re.compile(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
USERNAME_RE = re.compile(r"^[A-Za-z0-9_.]{3,50}$")
PHONE_RE = re.compile(r"^[0-9+()\-\s]{7,20}$")


# ---------------------------------------------------------------------
# Access control
# ---------------------------------------------------------------------
@bp.before_app_request
def load_logged_in_user():
    user_id = session.get("user_id")
    g.user = None
    if user_id is not None:
        g.user = db.query(
            "SELECT user_id, username, display_name, email, role "
            "FROM user WHERE user_id = %s", (user_id,), one=True)
        if g.user is None:          # account no longer exists
            session.clear()


def login_required(view):
    @wraps(view)
    def wrapped(*args, **kwargs):
        if g.user is None:
            flash("Log in to continue.", "warning")
            return redirect(url_for("auth.login", next=request.path))
        return view(*args, **kwargs)
    return wrapped


def moderator_required(view):
    @wraps(view)
    @login_required
    def wrapped(*args, **kwargs):
        if g.user["role"] != "moderator":
            flash("Only moderators can open this page.", "danger")
            return redirect(url_for("communities.index"))
        return view(*args, **kwargs)
    return wrapped


# ---------------------------------------------------------------------
# Validation
# ---------------------------------------------------------------------
def validate_registration(form):
    """Returns (cleaned values, dict of field errors)."""
    values = {
        "username": form.get("username", "").strip(),
        "email": form.get("email", "").strip().lower(),
        "display_name": form.get("display_name", "").strip(),
        "phone_number": form.get("phone_number", "").strip(),
        "password": form.get("password", ""),
        "confirm": form.get("confirm", ""),
    }
    errors = {}
    if not USERNAME_RE.match(values["username"]):
        errors["username"] = "Use 3 to 50 letters, numbers, dots, or underscores."
    if not EMAIL_RE.match(values["email"]) or len(values["email"]) > 100:
        errors["email"] = "Enter a valid email address."
    if not 1 <= len(values["display_name"]) <= 100:
        errors["display_name"] = "Enter the name other members will see."
    if values["phone_number"] and not PHONE_RE.match(values["phone_number"]):
        errors["phone_number"] = "Use 7 to 20 digits. You can include spaces, +, -, and ( )."
    if len(values["password"]) < 8:
        errors["password"] = "Use at least 8 characters."
    elif values["password"] != values["confirm"]:
        errors["confirm"] = "The passwords do not match."
    return values, errors


# ---------------------------------------------------------------------
# Routes
# ---------------------------------------------------------------------
@bp.route("/register", methods=["GET", "POST"])
def register():
    if g.user:
        return redirect(url_for("communities.index"))

    values, errors = {}, {}
    if request.method == "POST":
        values, errors = validate_registration(request.form)
        if not errors:
            try:
                user_id, _ = db.execute(
                    "INSERT INTO user (username, email, phone_number, password_hash, display_name) "
                    "VALUES (%s, %s, %s, %s, %s)",
                    (values["username"], values["email"], values["phone_number"] or None,
                     generate_password_hash(values["password"]), values["display_name"]))
            except db.DatabaseError as err:
                message = str(err)
                if "username" in message:
                    errors["username"] = message
                elif "email" in message:
                    errors["email"] = message
                else:
                    flash(message, "danger")
            else:
                session.clear()
                session["user_id"] = user_id
                flash(f"Welcome, {values['display_name']}! Your account is ready.", "success")
                return redirect(url_for("communities.index"))

    return render_template("auth/register.html", values=values, errors=errors)


@bp.route("/login", methods=["GET", "POST"])
def login():
    if g.user:
        return redirect(url_for("communities.index"))

    username = ""
    if request.method == "POST":
        username = request.form.get("username", "").strip()
        password = request.form.get("password", "")
        if not username or not password:
            flash("Enter your username and password.", "danger")
        else:
            user = db.query("SELECT user_id, password_hash, display_name FROM user "
                            "WHERE username = %s", (username,), one=True)
            if user is None or not check_password_hash(user["password_hash"], password):
                flash("The username or password is incorrect.", "danger")
            else:
                session.clear()
                session["user_id"] = user["user_id"]
                flash(f"Welcome back, {user['display_name']}.", "success")
                next_page = request.args.get("next", "")
                if next_page.startswith("/") and not next_page.startswith("//"):
                    return redirect(next_page)
                return redirect(url_for("communities.index"))

    return render_template("auth/login.html", username=username)


@bp.route("/logout", methods=["POST"])
def logout():
    session.clear()
    flash("You are logged out.", "success")
    return redirect(url_for("auth.login"))
