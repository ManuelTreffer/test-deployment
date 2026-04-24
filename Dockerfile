FROM python:3.14-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

# Installiere Abhängigkeiten inkl. gunicorn
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-cache

COPY . .

EXPOSE 5000

# GUNICORN STARTBEFEHL:
# -w 4: Nutze 4 Worker-Prozesse (Standard: 2 x Cores + 1)
# -b: Binde an IP 0.0.0.0 und Port 5000
# app:app -> Datei 'app.py' : Flask-Instanz 'app'
CMD ["uv", "run", "gunicorn", "-w", "4", "-b", "0.0.0.0:5000", "app:app"]