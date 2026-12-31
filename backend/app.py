from flask import Flask, jsonify
from flask_cors import CORS
from flask_jwt_extended import JWTManager

from config import Config
from models import db
from routes import register_blueprints

jwt = JWTManager()


def create_app(config_class: type[Config] = Config) -> Flask:
    """Create and configure the AgriQueue Flask application."""
    app = Flask(__name__)
    app.config.from_object(config_class)

    db.init_app(app)
    jwt.init_app(app)
    CORS(app, resources={r"/api/*": {"origins": app.config["CORS_ORIGINS"]}})

    register_blueprints(app)

    @app.get("/api/health")
    def health_check():
        return jsonify({"status": "ok", "service": "agriqueue-api"}), 200

    return app


app = create_app()

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
