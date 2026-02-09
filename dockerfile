# Usa uma imagem leve do Python
FROM python:3.11-slim

# Variáveis de ambiente para o Python não gerar arquivos .pyc e o log sair em tempo real
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POETRY_VERSION=1.6.1 \
    POETRY_VIRTUALENVS_CREATE=false \
    PATH="/root/.local/bin:$PATH"

# Instala curl (necessário para baixar o Poetry)
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

# Passo 5: Instalação do Poetry
RUN curl -sSL https://install.python-poetry.org | python3 -

# Define a pasta de trabalho dentro do container
WORKDIR /app

# Passo 6: Copia os arquivos de dependência e instala
COPY pyproject.toml poetry.lock* /app/
RUN poetry install --no-interaction --no-ansi --no-root

# Copia o restante dos arquivos do projeto
COPY . /app/

# Comando para iniciar a aplicação com reload automático
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]