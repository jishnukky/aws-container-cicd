import os
import socket

from flask import Flask

app = Flask(__name__)

VERSION = os.environ.get("APP_VERSION", "dev")


@app.route("/")
def home():
    return f"""
    <h1>Jishnu's container app</h1>
    <p>Version: <b>{VERSION}</b></p>
    <p>Served by container: {socket.gethostname()}</p>
    <p>Built with Docker and deployed automatically by GitHub Actions to Amazon ECS Fargate.</p>
    """


@app.route("/health")
def health():
    return "ok"
