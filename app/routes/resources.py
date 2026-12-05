"""
Resources
    GET      /resources                                  READ library: all active resources, search, filters
    GET/POST /communities/<id>/resources/new             CREATE resource   (sp_share_resource)
    GET/POST /resources/<id>/edit                        UPDATE resource   (sp_update_resource)
    POST     /resources/<id>/remove                      soft delete       (sp_remove_resource)
"""
import re

from flask import Blueprint, abort, flash, g, redirect, render_template, request, url_for

from .. import db
from ..auth import login_required

bp = Blueprint("resources", __name__)

URL_RE = re.compile(r"^https?://[^\s/$.?#].[^\s]*$", re.IGNORECASE)


def get_resource(resource_id):
    resource = db.query("SELECT * FROM v_resource_list WHERE resource_id = %s",
                        (resource_id,), one=True)
    if resource is None:
        abort(404)
    return resource


def can_manage(author_id):
    return g.user is not None and (g.user["user_id"] == author_id or g.user["role"] == "moderator")


def validate(form):
    values = {"title": form.get("title", "").strip(),
              "url": form.get("url", "").strip(),
              "content": form.get("content", "").strip(),
              "category_id": form.get("category_id", type=int)}
    errors = {}
    if not values["title"]:
        errors["title"] = "Give the resource a title."
    elif len(values["title"]) > 200:
        errors["title"] = "Keep the title under 200 characters."
    if not URL_RE.match(values["url"]):
        errors["url"] = "Enter a full link that starts with http:// or https://"
    elif len(values["url"]) > 500:
        errors["url"] = "The link is too long."
    if not values["content"]:
        errors["content"] = "Tell others why this resource is useful."
    if not values["category_id"]:
        errors["category_id"] = "Choose a category."
    return values, errors


def categories():
    return db.query("SELECT category_id, name FROM resource_category ORDER BY name")


@bp.route("/resources")
def library():
    search = request.args.get("q", "").strip()
    category = request.args.get("category", type=int)
    topic = request.args.get("topic", "").strip()

    sql = "SELECT * FROM v_resource_list WHERE status = 'active'"
    params = []
    if search:
        sql += " AND (title LIKE %s OR content LIKE %s)"
        params += [f"%{search}%", f"%{search}%"]
    if category:
        sql += " AND category_id = %s"
        params.append(category)
    if topic:
        sql += " AND topic_name = %s"
        params.append(topic)
    sql += " ORDER BY creation_date DESC"

    resources, cats, topics = [], [], []
    try:
        resources = db.query(sql, params)
        cats = categories()
        topics = db.query("SELECT name FROM health_topic ORDER BY name")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return render_template("resources/library.html", resources=resources, categories=cats,
                           topics=topics, search=search, category=category, topic=topic,
                           can_manage=can_manage)


@bp.route("/communities/<int:community_id>/resources/new", methods=["GET", "POST"])
@login_required
def create(community_id):
    community = db.query("SELECT community_id, name, status FROM community WHERE community_id = %s",
                         (community_id,), one=True)
    if community is None:
        abort(404)

    values, errors = {}, {}
    if request.method == "POST":
        values, errors = validate(request.form)
        if not errors:
            try:
                db.call_proc("sp_share_resource",
                             (g.user["user_id"], community_id, values["category_id"],
                              values["title"], values["url"], values["content"], None))
                flash("Thanks for sharing! The resource is now in the community.", "success")
                return redirect(url_for("communities.detail", community_id=community_id) + "#resources")
            except db.DatabaseError as err:
                flash(str(err), "danger")

    return render_template("resources/form.html", mode="new", community=community,
                           values=values, errors=errors, categories=categories())


@bp.route("/resources/<int:resource_id>/edit", methods=["GET", "POST"])
@login_required
def edit(resource_id):
    resource = get_resource(resource_id)
    back = url_for("communities.detail", community_id=resource["community_id"]) + "#resources"
    if not can_manage(resource["user_id"]):
        flash("You can only edit your own resources.", "danger")
        return redirect(back)

    values = {k: resource[k] for k in ("title", "url", "content", "category_id")}
    errors = {}
    if request.method == "POST":
        values, errors = validate(request.form)
        if not errors:
            try:
                db.call_proc("sp_update_resource",
                             (g.user["user_id"], resource_id, values["category_id"],
                              values["title"], values["url"], values["content"]))
                flash("Changes saved.", "success")
                return redirect(back)
            except db.DatabaseError as err:
                flash(str(err), "danger")

    return render_template("resources/form.html", mode="edit", resource=resource,
                           community={"community_id": resource["community_id"],
                                      "name": resource["community_name"], "status": "active"},
                           values=values, errors=errors, categories=categories())


@bp.route("/resources/<int:resource_id>/remove", methods=["POST"])
@login_required
def remove(resource_id):
    resource = get_resource(resource_id)
    try:
        db.call_proc("sp_remove_resource", (g.user["user_id"], resource_id))
        flash("Resource removed. It no longer appears in the community.", "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    next_page = request.form.get("next", "")
    if next_page.startswith("/") and not next_page.startswith("//"):
        return redirect(next_page)
    return redirect(url_for("communities.detail", community_id=resource["community_id"]) + "#resources")
