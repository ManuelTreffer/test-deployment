import pytest
from app import generate_password

def test_password_length():
    """Prüft, ob die angeforderte Länge korrekt umgesetzt wird."""
    length = 16
    result = generate_password(length)
    assert len(result["password"]) == length

def test_password_strength_logic():
    """Prüft, ob die Stärken-Einteilung stimmt."""
    weak = generate_password(4)
    strong = generate_password(20)
    
    assert weak["strength"] == "Schwach"
    assert strong["strength"] == "Stark"

def test_password_is_random():
    """Prüft, ob zwei aufeinanderfolgende Passwörter unterschiedlich sind."""
    p1 = generate_password(12)["password"]
    p2 = generate_password(12)["password"]
    assert p1 != p2