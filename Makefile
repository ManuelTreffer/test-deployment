# Variablen
PYTHON = uv run python
PYTEST = uv run pytest
APP_NAME = app.py
PROJECT_DIR = deployment_project

.PHONY: help install run test test-unit test-e2e clean run-ci setup-playwright

# Standard-Befehl: Zeigt die Hilfe an
help:
	@echo "-----------------------------------------------------------------------"
	@echo "                      PROJEKT AUTOMATISIERUNG                          "
	@echo "-----------------------------------------------------------------------"
	@echo "make install         - Installiert Abhängigkeiten via uv"
	@echo "make setup-playwright - Installiert Playwright Browser & System-Deps"
	@echo "make run             - Startet die Flask-App lokal"
	@echo "make test            - Führt alle Tests aus (Unit & E2E)"
	@echo "make test-unit       - Führt nur Unit-Tests aus"
	@echo "make test-e2e        - Führt nur E2E-Tests aus (Server muss laufen!)"
	@echo "make run-ci          - Spezialbefehl für die GitLab CI Pipeline"
	@echo "make clean           - Löscht temporäre Dateien und Cache"
	@echo "-----------------------------------------------------------------------"

# 1. Installation
install:
	@echo "Installiere Abhängigkeiten..."
	uv sync

setup-playwright:
	@echo "Installiere Playwright Browser..."
	uv run playwright install --with-deps chromium

# 2. Ausführung
run:
	@echo "Starte Flask-App..."
	$(PYTHON) $(APP_NAME)

# 3. Testing
test: test-unit test-e2e

test-unit:
	@echo "Starte Unit Tests..."
	$(PYTEST) tests/unit/

test-e2e:
	@echo "Starte E2E Tests (Playwright)..."
	# Wir setzen den Headless Modus explizit für die Konsole
	$(PYTEST) tests/e2e/

# 4. CI Pipeline
# Dieser Befehl kombiniert alles für den Runner:
# - System-Packages werden nicht benötigt, da wir ein Docker Image mit Playwright nutzen
run-ci:
	@echo "CI-Run gestartet..."
	uv sync
	# App im Hintergrund starten
	$(PYTHON) $(APP_NAME) & \
	sleep 3; \
	$(PYTEST) tests/unit/ && \
	$(PYTEST) tests/e2e/

# 5. Produktions-Server Simulation (mit Gunicorn)
serve:
	@echo "Starte Gunicorn Produktions-Server..."
	uv run gunicorn -w 2 -b 127.0.0.1:5000 app:app

# 6. Cleanup
clean:
	@echo "Räumt auf..."
	rm -rf .pytest_cache
	rm -rf .venv
	find . -type d -name "__pycache__" -exec rm -rf {} +