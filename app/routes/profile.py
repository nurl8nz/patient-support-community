"""
Profile
    GET  /profile                     READ details, activity, communities, followed topics
    POST /profile/details             UPDATE display name, email, phone   (prepared statement)
    POST /profile/interests           replace followed topics             (sp_set_user_interests)
    POST /profile/password            UPDATE password hash                (prepared statement)
    POST /profile/delete              DELETE the account                  (prepared statement)
"""
from flask import Blueprint, flash, g, redirect, render_template, request, session, url_for
from werkzeug.security import check_password_hash, generate_password_hash

from .. import db
from ..auth import EMAIL_RE, PHONE_RE, login_required

bp = Blueprint("profile", __name__, url_prefix="/profile")


def load_profile(user_id):
    user = db.query("SELECT user_id, username, email, phone_number, display_name, "
                    "registration_date, role FROM user WHERE user_id = %s", (user_id,), one=True)
    stats = db.query("SELECT * FROM v_user_activity WHERE user_id = %s", (user_id,), one=True)
    followed = {row["topic_id"] for row in
                db.query("SELECT topic_id FROM v_user_topics WHERE user_id = %s", (user_id,))}
    topics = [dict(t, followed=t["topic_id"] in followed) for t in
              db.query("SELECT topic_id, name, description FROM health_topic ORDER BY name")]
    communities = db.query("SELECT * FROM v_user_memberships WHERE user_id = %s "
                           "ORDER BY join_date DESC", (user_id,))
    discussions = db.query(
        "SELECT discussion_id, title, community_name, creation_date, comment_count, status "
        "FROM v_discussion_summary WHERE author_id = %s ORDER BY creation_date DESC LIMIT 5",
        (user_id,))
    return dict(user=user, stats=stats, topics=topics, communities=communities,
                discussions=discussions)


def render_profile(values=None, errors=None, password_error=None, delete_error=None):
    data = load_profile(g.user["user_id"])
    if values is None:
        values = {k: data["user"][k] or "" for k in ("display_name", "email", "phone_number")}
    return render_template("profile/profile.html", values=values, errors=errors or {},
                           password_error=password_error, delete_error=delete_error, **data)


@bp.route("")
@login_required
def view():
    return render_profile()


@bp.route("/details", methods=["POST"])
@login_required
def update_details():
    values = {"display_name": request.form.get("display_name", "").strip(),
              "email": request.form.get("email", "").strip().lower(),
              "phone_number": request.form.get("phone_number", "").strip()}
    errors = {}
    if not 1 <= len(values["display_name"]) <= 100:
        errors["display_name"] = "Enter the name other members will see."
    if not EMAIL_RE.match(values["email"]) or len(values["email"]) > 100:
        errors["email"] = "Enter a valid email address."
    if values["phone_number"] and not PHONE_RE.match(values["phone_number"]):
        errors["phone_number"] = "Use 7 to 20 digits. You can include spaces, +, -, and ( )."

    if not errors:
        try:
            db.execute("UPDATE user SET display_name = %s, email = %s, phone_number = %s "
                       "WHERE user_id = %s",
                       (values["display_name"], values["email"], values["phone_number"] or None,
                        g.user["user_id"]))
            flash("Your details are saved.", "success")
            return redirect(url_for("profile.view"))
        except db.DatabaseError as err:
            if "email" in str(err):
                errors["email"] = str(err)
            else:
                flash(str(err), "danger")
    return render_profile(values=values, errors=errors)


@bp.route("/interests", methods=["POST"])
@login_required
def update_interests():
    topic_ids = [t for t in request.form.getlist("topic_id") if t.isdigit()]
    try:
        db.call_proc("sp_set_user_interests", (g.user["user_id"], ",".join(topic_ids)))
        flash("Your health topics are saved. Matching communities are marked on the home page.",
              "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("profile.view") + "#topics")


@bp.route("/password", methods=["POST"])
@login_required
def change_password():
    current = request.form.get("current_password", "")
    new = request.form.get("new_password", "")
    confirm = request.form.get("confirm_password", "")
    row = db.query("SELECT password_hash FROM user WHERE user_id = %s",
                   (g.user["user_id"],), one=True)

    if not check_password_hash(row["password_hash"], current):
        error = "Your current password is incorrect."
    elif len(new) < 8:
        error = "Use at least 8 characters for the new password."
    elif new != confirm:
        error = "The new passwords do not match."
    else:
        try:
            db.execute("UPDATE user SET password_hash = %s WHERE user_id = %s",
                       (generate_password_hash(new), g.user["user_id"]))
            flash("Your password is changed.", "success")
            return redirect(url_for("profile.view"))
        except db.DatabaseError as err:
            error = str(err)
    return render_profile(password_error=error)


@bp.route("/delete", methods=["POST"])
@login_required
def delete_account():
    password = request.form.get("password", "")
    row = db.query("SELECT password_hash FROM user WHERE user_id = %s",
                   (g.user["user_id"],), one=True)
    if not check_password_hash(row["password_hash"], password):
        return render_profile(delete_error="The password is incorrect. Your account was not deleted.")
    try:
        db.execute("DELETE FROM user WHERE user_id = %s", (g.user["user_id"],))
    except db.DatabaseError as err:
        return render_profile(delete_error=str(err))
    session.clear()
    flash("Your account and everything you posted are deleted.", "success")
    return redirect(url_for("communities.index"))
