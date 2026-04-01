"""ACUS Pod - Dashboard (placeholder)"""

from fastapi import FastAPI

app = FastAPI(title="ACUS Pod Dashboard")


@app.get("/")
async def index():
    return {"status": "ok", "message": "ACUS Pod is running"}


@app.get("/health")
async def health():
    return {"status": "healthy"}
