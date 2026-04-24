import logging
import random
import string
from flask import Flask, render_template, request, jsonify

# Logging Konfiguration
logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

app = Flask(__name__)

def generate_password(length=12):
    """Interne Logik: Generiert ein sicheres Passwort."""
    logger.info(f"Generiere Passwort mit Länge: {length}")
    characters = string.ascii_letters + string.digits + string.punctuation
    password = ''.join(random.choice(characters) for i in range(length))
    
    # "Stärke" simulieren
    strength = "Stark" if length >= 12 else "Mittel" if length >= 8 else "Schwach"
    return {"password": password, "strength": strength}

@app.route("/")
def index():
    logger.info("Hauptseite geladen.")
    return render_template("index.html")

@app.route("/generate", methods=["POST"])
def handle_generate():
    data = request.json
    try:
        # User-Input auslesen
        length = int(data.get("length", 12))
        if length > 50: length = 50 # Sicherheit
        
        result = generate_password(length)
        logger.info(f"Passwort erfolgreich generiert ({result['strength']}).")
        return jsonify(result)
    except Exception as e:
        logger.error(f"Fehler bei der Generierung: {e}")
        return jsonify({"error": "Ungültige Eingabe"}), 400

if __name__ == "__main__":
    app.run(debug=True, port=5000)