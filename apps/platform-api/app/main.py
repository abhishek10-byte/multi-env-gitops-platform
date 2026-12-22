import os
from fastapi import FastAPI, Response
from prometheus_client import CONTENT_TYPE_LATEST, Counter, Histogram, generate_latest

app = FastAPI(title="GitOps Platform API", version="1.0.0")

APP_ENV = os.getenv("APP_ENV", "local")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")
GIT_SHA = os.getenv("GIT_SHA", "dev-local")

REQUEST_COUNT = Counter("platform_requests_total", "Total HTTP requests", ["endpoint", "env"])
REQUEST_LATENCY = Histogram("platform_request_latency_seconds", "Request latency", ["endpoint"])

@app.get("/health")
def health():
    REQUEST_COUNT.labels(endpoint="/health", env=APP_ENV).inc()
    return {"status": "ok", "service": "platform-api", "env": APP_ENV}

@app.get("/version")
def version():
    REQUEST_COUNT.labels(endpoint="/version", env=APP_ENV).inc()
    return {"version": APP_VERSION, "git_sha": GIT_SHA, "env": APP_ENV}

@app.get("/metrics")
def metrics():
    return Response(content=generate_latest(), media_type=CONTENT_TYPE_LATEST)
