from fastapi import FastAPI
import os

app = FastAPI()

@app.get("/")
def home():
    env_status = os.getenv("APP_ENV", "não configurado")
    return {
        "message": "FastAPI rodando no Docker!",
        "ambiente": env_status,
        "instrucao": "Acesse /docs para ver a documentação"
    }