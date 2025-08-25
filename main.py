from fastapi import FastAPI, Request, Form
from fastapi.responses import HTMLResponse
from fastapi.templating import Jinja2Templates
from typing import List, Dict
import json

app = FastAPI()
templates = Jinja2Templates(directory="templates")

# Stockage temporaire des alertes
alerts_store: List[Dict] = []

@app.get("/", response_class=HTMLResponse)
async def read_root(request: Request):
    return templates.TemplateResponse("index.html", {"request": request, "alerts": alerts_store})

@app.post("/webhook", status_code=200)
async def grafana_webhook(request: Request):
    data = await request.json()
    alerts_store.append(data)
    print(f"Alerte reçue: {json.dumps(data, indent=2)}")
    return {"status": "success", "message": "Alert received"}
