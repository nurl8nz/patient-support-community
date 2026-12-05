"""
Communities
    GET  /                                  list, search, filter, "my communities"
    GET  /communities/<id>                  community page: members, discussions, resources
    POST /communities/<id>/join             CREATE membership   (sp_join_community)
    POST /communities/<id>/leave            DELETE membership   (sp_leave_community)
    POST /communities/<id>/status           moderator archives / reactivates (sp_set_community_status)
"""
from flask import (Blueprint, abort, current_app, flash, g, redirect, render_template,
                   request, url_for)

from .. import db
from ..auth import login_required, moderator_required

bp = Blueprint("communities", __name__)

CIRCLE_SIZE = 12   # how many members are drawn around the community circle


@bp.route("/")
def index():
    topic = request.args.get("topic", "").strip()
    search = request.args.get("q", "").strip()
    mine = request.args.get("mine") == "1" and g.user is not None

    sql = "SELECT * FROM v_community_overview WHERE 1 = 1"
    params = []
    if topic:
        sql += " AND topic_name = %s"
        params.append(topic)
    if search:
        sql += " AND (name LIKE %s OR description LIKE %s)"
        params += [f"%{search}%", f"%{search}%"]
    if mine:
        sql += " AND community_id IN (SELECT community_id FROM membership WHERE user_id = %s)"
        params.append(g.user["user_id"])
    sql += " ORDER BY status = 'archived', name"

    communities, topics, joined, interests = [], [], set(), set()
    try:
        communities = db.query(sql, params)
        topics = db.query("SELECT name FROM health_topic ORDER BY name")
        if g.user:
            rows = db.query("SELECT community_id FROM membership WHERE user_id = %s",
                            (g.user["user_id"],))
            joined = {row["community_id"] for row in rows}
            rows = db.query("SELECT topic_name FROM v_user_topics WHERE user_id = %s",
                            (g.user["user_id"],))
            interests = {row["topic_name"] for row in rows}
    except db.DatabaseError as err:
        flash(str(err), "danger")

    recommendations = None
    if g.user and not (mine or search or topic):
        recommendations = get_recommendations(g.user["user_id"])

    return render_template("communities/index.html", communities=communities,
                           topics=topics, joined=joined, interests=interests,
                           topic=topic, search=search, mine=mine,
                           recommendations=recommendations)


def get_recommendations(user_id):
    """kNN recommendations; the home page still works if the model cannot run."""
    try:
        from ..recommender import recommend_for_user
        return recommend_for_user(user_id)
    except Exception as err:            # missing library or database problem
        current_app.logger.warning("Recommendations unavailable: %s", err)
        return None


@bp.route("/communities/<int:community_id>")
def detail(community_id):
    community = db.query("SELECT * FROM v_community_overview WHERE community_id = %s",
                         (community_id,), one=True)
    if community is None:
        abort(404)

    is_member = False
    if g.user:
        is_member = bool(db.scalar("SELECT fn_is_member(%s, %s)",
                                   (g.user["user_id"], community_id)))

    members = db.query("SELECT * FROM v_community_members WHERE community_id = %s "
                       "ORDER BY join_date LIMIT %s", (community_id, CIRCLE_SIZE))

    discussions = db.query(
        "SELECT * FROM v_discussion_summary WHERE community_id = %s "
        "ORDER BY status = 'closed', creation_date DESC", (community_id,))

    resources = db.query("SELECT * FROM v_resource_list WHERE community_id = %s "
                         "AND status = 'active' ORDER BY creation_date DESC", (community_id,))

    return render_template("communities/detail.html", community=community,
                           is_member=is_member, members=members,
                           discussions=discussions, resources=resources)


@bp.route("/communities/<int:community_id>/join", methods=["POST"])
@login_required
def join(community_id):
    try:
        db.call_proc("sp_join_community", (g.user["user_id"], community_id))
        flash("You joined the community. Welcome!", "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("communities.detail", community_id=community_id))


@bp.route("/communities/<int:community_id>/leave", methods=["POST"])
@login_required
def leave(community_id):
    try:
        db.call_proc("sp_leave_community", (g.user["user_id"], community_id))
        flash("You left the community.", "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("communities.detail", community_id=community_id))


@bp.route("/communities/<int:community_id>/status", methods=["POST"])
@moderator_required
def set_status(community_id):
    status = request.form.get("status", "")
    try:
        db.call_proc("sp_set_community_status", (g.user["user_id"], community_id, status))
        flash("Community archived." if status == "archived" else "Community reactivated.",
              "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("communities.detail", community_id=community_id))
