"""
Discussions and comments
    GET/POST /communities/<id>/discussions/new   CREATE discussion + tags  (sp_create_discussion)
    GET      /discussions/<id>                    READ discussion with its comment thread
    GET/POST /discussions/<id>/edit               UPDATE title, text, status (sp_update_discussion)
    POST     /discussions/<id>/status             close or reopen           (sp_update_discussion)
    POST     /discussions/<id>/delete             DELETE discussion         (sp_delete_discussion)
    POST     /discussions/<id>/comments           CREATE comment or reply   (sp_add_comment)
    GET/POST /comments/<id>/edit                  UPDATE comment            (sp_update_comment)
    POST     /comments/<id>/delete                DELETE comment            (sp_delete_comment)
"""
from flask import Blueprint, abort, flash, g, redirect, render_template, request, url_for

from .. import db
from ..auth import login_required

bp = Blueprint("discussions", __name__)

MAX_TAGS = 5


# ---------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------
def get_discussion(discussion_id):
    discussion = db.query("SELECT * FROM v_discussion_detail WHERE discussion_id = %s",
                          (discussion_id,), one=True)
    if discussion is None:
        abort(404)
    return discussion


def get_comment(comment_id):
    comment = db.query("SELECT * FROM v_comment_thread WHERE comment_id = %s",
                       (comment_id,), one=True)
    if comment is None:
        abort(404)
    return comment


def can_manage(author_id):
    """Authors manage their own content; moderators manage everyone's."""
    return g.user is not None and (g.user["user_id"] == author_id or g.user["role"] == "moderator")


def parse_tags(raw):
    tags = []
    for part in raw.split(","):
        tag = part.strip().lower()
        if tag and tag not in tags:
            tags.append(tag)
    return tags


def validate_discussion(form):
    values = {"title": form.get("title", "").strip(),
              "content": form.get("content", "").strip(),
              "tags": form.get("tags", "").strip(),
              "status": form.get("status", "open")}
    errors = {}
    if not values["title"]:
        errors["title"] = "Give your discussion a title."
    elif len(values["title"]) > 200:
        errors["title"] = "Keep the title under 200 characters."
    if not values["content"]:
        errors["content"] = "Write a few words so others know what you want to talk about."
    tags = parse_tags(values["tags"])
    if len(tags) > MAX_TAGS:
        errors["tags"] = f"Use at most {MAX_TAGS} tags."
    elif any(len(t) > 50 for t in tags):
        errors["tags"] = "Each tag must be under 50 characters."
    if values["status"] not in ("open", "closed"):
        errors["status"] = "Choose open or closed."
    return values, tags, errors


def build_thread(comments):
    """Turn a flat list of comments into a tree: each comment gets a 'replies' list."""
    by_id = {c["comment_id"]: dict(c, replies=[]) for c in comments}
    roots = []
    for c in by_id.values():
        parent = by_id.get(c["parent_comment_id"])
        (parent["replies"] if parent else roots).append(c)
    return roots


# ---------------------------------------------------------------------
# Discussions
# ---------------------------------------------------------------------
@bp.route("/communities/<int:community_id>/discussions/new", methods=["GET", "POST"])
@login_required
def create(community_id):
    community = db.query("SELECT community_id, name, status FROM community WHERE community_id = %s",
                         (community_id,), one=True)
    if community is None:
        abort(404)

    values, errors = {}, {}
    if request.method == "POST":
        values, tags, errors = validate_discussion(request.form)
        if not errors:
            try:
                result = db.call_proc("sp_create_discussion",
                                      (g.user["user_id"], community_id, values["title"],
                                       values["content"], ", ".join(tags), None))
                flash("Your discussion is posted.", "success")
                return redirect(url_for("discussions.detail", discussion_id=result[5]))
            except db.DatabaseError as err:
                flash(str(err), "danger")

    popular_tags = db.query(
        "SELECT tag_name AS name, COUNT(*) AS uses FROM v_discussion_tags "
        "WHERE community_id = %s GROUP BY tag_name ORDER BY uses DESC, tag_name LIMIT 10",
        (community_id,))
    return render_template("discussions/form.html", mode="new", community=community,
                           values=values, errors=errors, popular_tags=popular_tags)


@bp.route("/discussions/<int:discussion_id>")
def detail(discussion_id):
    discussion = get_discussion(discussion_id)
    tags = db.query("SELECT tag_name AS name FROM v_discussion_tags "
                    "WHERE discussion_id = %s ORDER BY tag_name", (discussion_id,))
    comments = db.query("SELECT * FROM v_comment_thread WHERE discussion_id = %s "
                        "ORDER BY creation_date", (discussion_id,))

    is_member = False
    if g.user:
        is_member = bool(db.scalar("SELECT fn_is_member(%s, %s)",
                                   (g.user["user_id"], discussion["community_id"])))

    return render_template("discussions/detail.html", discussion=discussion, tags=tags,
                           thread=build_thread(comments), comment_count=len(comments),
                           is_member=is_member, can_manage=can_manage)


@bp.route("/discussions/<int:discussion_id>/edit", methods=["GET", "POST"])
@login_required
def edit(discussion_id):
    discussion = get_discussion(discussion_id)
    if not can_manage(discussion["user_id"]):
        flash("You can only edit your own discussions.", "danger")
        return redirect(url_for("discussions.detail", discussion_id=discussion_id))

    values = {"title": discussion["title"], "content": discussion["content"],
              "status": discussion["status"]}
    errors = {}
    if request.method == "POST":
        values, _, errors = validate_discussion(request.form)
        if not errors:
            try:
                db.call_proc("sp_update_discussion",
                             (g.user["user_id"], discussion_id, values["title"],
                              values["content"], values["status"]))
                flash("Changes saved.", "success")
                return redirect(url_for("discussions.detail", discussion_id=discussion_id))
            except db.DatabaseError as err:
                flash(str(err), "danger")

    return render_template("discussions/form.html", mode="edit", discussion=discussion,
                           community={"community_id": discussion["community_id"],
                                      "name": discussion["community_name"]},
                           values=values, errors=errors, popular_tags=[])


@bp.route("/discussions/<int:discussion_id>/status", methods=["POST"])
@login_required
def set_status(discussion_id):
    discussion = get_discussion(discussion_id)
    new_status = "closed" if discussion["status"] == "open" else "open"
    try:
        db.call_proc("sp_update_discussion",
                     (g.user["user_id"], discussion_id, discussion["title"],
                      discussion["content"], new_status))
        flash("Discussion closed. New replies are turned off." if new_status == "closed"
              else "Discussion reopened.", "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("discussions.detail", discussion_id=discussion_id))


@bp.route("/discussions/<int:discussion_id>/delete", methods=["POST"])
@login_required
def delete(discussion_id):
    discussion = get_discussion(discussion_id)
    try:
        db.call_proc("sp_delete_discussion", (g.user["user_id"], discussion_id))
        flash("Discussion deleted.", "success")
        return redirect(url_for("communities.detail", community_id=discussion["community_id"]))
    except db.DatabaseError as err:
        flash(str(err), "danger")
        return redirect(url_for("discussions.detail", discussion_id=discussion_id))


# ---------------------------------------------------------------------
# Comments
# ---------------------------------------------------------------------
@bp.route("/discussions/<int:discussion_id>/comments", methods=["POST"])
@login_required
def add_comment(discussion_id):
    get_discussion(discussion_id)
    content = request.form.get("content", "").strip()
    parent_id = request.form.get("parent_comment_id", type=int)
    if not content:
        flash("Write something before posting your reply.", "danger")
        return redirect(url_for("discussions.detail", discussion_id=discussion_id) + "#reply")
    try:
        result = db.call_proc("sp_add_comment",
                              (g.user["user_id"], discussion_id, parent_id, content, None))
        flash("Your reply is posted.", "success")
        return redirect(url_for("discussions.detail", discussion_id=discussion_id)
                        + f"#comment-{result[4]}")
    except db.DatabaseError as err:
        flash(str(err), "danger")
        return redirect(url_for("discussions.detail", discussion_id=discussion_id))


@bp.route("/comments/<int:comment_id>/edit", methods=["GET", "POST"])
@login_required
def edit_comment(comment_id):
    comment = get_comment(comment_id)
    back = url_for("discussions.detail", discussion_id=comment["discussion_id"]) + f"#comment-{comment_id}"
    if not can_manage(comment["user_id"]):
        flash("You can only edit your own comments.", "danger")
        return redirect(back)

    content, error = comment["content"], None
    if request.method == "POST":
        content = request.form.get("content", "").strip()
        if not content:
            error = "A comment cannot be empty."
        else:
            try:
                db.call_proc("sp_update_comment", (g.user["user_id"], comment_id, content))
                flash("Comment updated.", "success")
                return redirect(back)
            except db.DatabaseError as err:
                flash(str(err), "danger")

    return render_template("discussions/comment_edit.html", comment=comment,
                           content=content, error=error, back=back)


@bp.route("/comments/<int:comment_id>/delete", methods=["POST"])
@login_required
def delete_comment(comment_id):
    comment = get_comment(comment_id)
    try:
        db.call_proc("sp_delete_comment", (g.user["user_id"], comment_id))
        flash("Comment deleted.", "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("discussions.detail", discussion_id=comment["discussion_id"]))
