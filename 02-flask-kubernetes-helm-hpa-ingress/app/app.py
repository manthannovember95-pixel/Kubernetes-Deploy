from flask import Flask, jsonify
import os

def create_app():
    app = Flask(__name__)
    version = os.getenv("APP_VERSION", "1.0.0")

    @app.get("/")
    def home():
        return jsonify(message="Flask on Kubernetes", version=version)

    @app.get("/health")
    def health():
        return jsonify(status="ok")

    return app
