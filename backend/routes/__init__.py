from flask import Blueprint, Flask

auth_bp = Blueprint("auth", __name__, url_prefix="/api/auth")
centres_bp = Blueprint("centres", __name__, url_prefix="/api/centres")
bookings_bp = Blueprint("bookings", __name__, url_prefix="/api/bookings")
queue_bp = Blueprint("queue", __name__, url_prefix="/api/queue")
staff_bp = Blueprint("staff", __name__, url_prefix="/api")
government_bp = Blueprint("government", __name__, url_prefix="/api/dashboard")


def register_blueprints(app: Flask) -> None:
    """Register all API route blueprints on the Flask application."""
    for bp in (auth_bp, centres_bp, bookings_bp, queue_bp, staff_bp, government_bp):
        app.register_blueprint(bp)
