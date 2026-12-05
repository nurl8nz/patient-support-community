"""
Exceptions (reports about content) and the moderator dashboard
    GET/POST /report/<type>/<id>          CREATE exception        (sp_submit_exception)
    GET      /reports/mine                READ the user's own reports
    GET      /moderation                  READ reports by status  (v_report_list, v_pending_exceptions)
    POST     /moderation/<id>/review      UPDATE resolve/dismiss  (sp_review_exception)
"""
from flask import Blueprint, abort, flash, g, redirect, render_template, request, url_for

from .. import db
from ..auth import login_required, moderator_required

bp = Blueprint("moderation", __name__)

CONTENT_TYPES = ("discussion", "comment", "resource")
REASONS = [
    ("spam", "Spam or advertising"),
    ("misinformation", "Medical misinformation"),
    ("harassment", "Harassment or personal attack"),
    ("inappropriate", "Inappropriate or off-topic"),
    ("other", "Something else"),
]
STATUSES = ("pending", "resolved", "dismissed")


def load_content(content_type, content_id):
    """Returns the reported item with author, preview text, and a link back to it."""
    if content_type == "discussion":
        row = db.query("SELECT discussion_id, user_id, title AS preview FROM discussion "
                       "WHERE discussion_id = %s", (content_id,), one=True)
        link = row and url_for("discussions.detail", discussion_id=content_id)
    elif content_type == "comment":
        row = db.query("SELECT discussion_id, user_id, content AS preview FROM comment "
                       "WHERE comment_id = %s", (content_id,), one=True)
        link = row and url_for("discussions.detail", discussion_id=row["discussion_id"]) + f"#comment-{content_id}"
    else:
        row = db.query("SELECT community_id, user_id, title AS preview FROM resource "
                       "WHERE resource_id = %s AND status = 'active'", (content_id,), one=True)
        link = row and url_for("communities.detail", community_id=row["community_id"]) + f"#resource-{content_id}"
    if row is None:
        abort(404)
    return row, link


def content_link(report):
    if report["content_type"] == "resource":
        return url_for("communities.detail", community_id=report["community_id"]) + f"#resource-{report['content_id']}"
    link = url_for("discussions.detail", discussion_id=report["discussion_id"])
    if report["content_type"] == "comment":
        link += f"#comment-{report['content_id']}"
    return link


@bp.app_context_processor
def pending_count():
    """Number of pending reports, shown next to Moderation in the menu."""
    if g.get("user") and g.user["role"] == "moderator":
        try:
            return {"pending_reports": db.scalar("SELECT COUNT(*) FROM v_pending_exceptions")}
        except db.DatabaseError:
            pass
    return {"pending_reports": None}


@bp.route("/report/<content_type>/<int:content_id>", methods=["GET", "POST"])
@login_required
def report(content_type, content_id):
    if content_type not in CONTENT_TYPES:
        abort(404)
    item, back = load_content(content_type, content_id)
    if item["user_id"] == g.user["user_id"]:
        flash("You cannot report your own post. You can edit or delete it instead.", "warning")
        return redirect(back)

    reason, details, error = "", "", None
    if request.method == "POST":
        reason = request.form.get("reason", "")
        details = request.form.get("details", "").strip()
        if reason not in dict(REASONS):
            error = "Choose the reason that fits best."
        elif len(details) > 1000:
            error = "Keep the details under 1000 characters."
        else:
            try:
                db.call_proc("sp_submit_exception",
                             (g.user["user_id"], content_type, content_id, reason, details, None))
                flash("Thank you. A moderator will review your report.", "success")
                return redirect(back)
            except db.DatabaseError as err:
                flash(str(err), "danger")

    return render_template("moderation/report_form.html", content_type=content_type,
                           item=item, back=back, reasons=REASONS, reason=reason,
                           details=details, error=error)


@bp.route("/reports/mine")
@login_required
def my_reports():
    reports = db.query("SELECT * FROM v_report_list WHERE reporter_id = %s "
                       "ORDER BY report_date DESC", (g.user["user_id"],))
    return render_template("moderation/my_reports.html", reports=reports, content_link=content_link,
                           reason_labels=dict(REASONS))


@bp.route("/moderation")
@moderator_required
def dashboard():
    status = request.args.get("status", "pending")
    if status not in STATUSES:
        status = "pending"

    counts = {s: 0 for s in STATUSES}
    for row in db.query("SELECT status, COUNT(*) AS n FROM content_exception GROUP BY status"):
        counts[row["status"]] = row["n"]

    order = "report_date ASC" if status == "pending" else "resolution_date DESC"
    reports = db.query(f"SELECT * FROM v_report_list WHERE status = %s ORDER BY {order}", (status,))
    return render_template("moderation/dashboard.html", reports=reports, status=status,
                           counts=counts, content_link=content_link, reason_labels=dict(REASONS))


@bp.route("/moderation/<int:exception_id>/review", methods=["POST"])
@moderator_required
def review(exception_id):
    decision = request.form.get("decision", "")
    try:
        db.call_proc("sp_review_exception", (g.user["user_id"], exception_id, decision))
        flash("Report resolved." if decision == "resolved" else "Report dismissed.", "success")
    except db.DatabaseError as err:
        flash(str(err), "danger")
    return redirect(url_for("moderation.dashboard"))
