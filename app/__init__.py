"""Application factory: creates the Flask app and registers all parts."""
import os

from dotenv import load_dotenv
from flask import Flask, g, render_template

from . import db
from .auth import bp as auth_bp
from .routes.communities import bp as communities_bp
from .routes.discussions import bp as discussions_bp
from .routes.resources import bp as resources_bp
from .routes.moderation import bp as moderation_bp
from .routes.profile import bp as profile_bp


def create_app():
    load_dotenv()

    app = Flask(__name__)
    app.config.update(
        SECRET_KEY=os.environ.get("SECRET_KEY", "dev-secret-key"),
        DB_HOST=os.environ.get("DB_HOST", "localhost"),
        DB_PORT=int(os.environ.get("DB_PORT", "3306")),
        DB_USER=os.environ.get("DB_USER", "root"),
        DB_PASSWORD=os.environ.get("DB_PASSWORD", ""),
        DB_NAME=os.environ.get("DB_NAME", "patient_support"),
    )

    db.init_app(app)
    register_filters(app)
    app.register_blueprint(auth_bp)
    app.register_blueprint(communities_bp)
    app.register_blueprint(discussions_bp)
    app.register_blueprint(resources_bp)
    app.register_blueprint(moderation_bp)
    app.register_blueprint(profile_bp)

    @app.errorhandler(db.ConnectionFailed)
    def database_unavailable(error):
        return render_template("error.html", title="Database unavailable",
                               message=str(error)), 503

    @app.errorhandler(404)
    def not_found(error):
        return render_template("error.html", title="Page not found",
                               message="This page does not exist or was removed."), 404

    @app.errorhandler(500)
    def server_error(error):
        return render_template("error.html", title="Something went wrong",
                               message="The server could not finish this request. "
                                       "Try again, or go back to the home page."), 500

    return app


def register_filters(app):
    """Small helpers used inside the HTML templates."""

    @app.template_filter("date")
    def format_date(value):
        return value.strftime("%b %d, %Y").replace(" 0", " ") if value else ""

    @app.template_global("can_manage")
    def can_manage(author_id):
        """Authors manage their own content; moderators manage everyone's."""
        return g.user is not None and (g.user["user_id"] == author_id
                                       or g.user["role"] == "moderator")

    @app.template_filter("initials")
    def initials(name):
        parts = [p for p in (name or "").split() if p]
        if not parts:
            return "?"
        if len(parts) == 1:
            return parts[0][:2].upper()
        return (parts[0][0] + parts[-1][0]).upper()
