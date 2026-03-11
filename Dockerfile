FROM python:3.12-slim

# Copiamos el binario de uv directamente de su imagen oficial para tener la herramienta disponible
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Configuramos el directorio de trabajo
WORKDIR /app

# Variables de entorno recomendadas de Python y uv
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy

# Copiamos primero los archivos de dependencias para aprovechar la caché de Docker
COPY pyproject.toml uv.lock ./

# Instalamos las dependencias
RUN uv sync --frozen --no-install-project --no-dev

# Copiamos el código fuente de la aplicación
COPY . .

# Instalamos el propio proyecto
RUN uv sync --frozen --no-dev

# Añadimos el entorno virtual al PATH para no tener que prefijar los comandos
ENV PATH="/app/.venv/bin:$PATH"

# Exponemos el puerto que utiliza el servidor FastMCP (8000)
EXPOSE 8000

# Comando para iniciar la aplicación
CMD ["python", "main.py"]
