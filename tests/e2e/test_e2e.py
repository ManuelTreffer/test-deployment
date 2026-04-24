import pytest
from playwright.sync_api import Page, expect

@pytest.mark.e2e
def test_password_generation_flow(page: Page):
    # 1. App aufrufen (Port 5000 muss laufen)
    page.goto("http://127.0.0.1:5000")
    
    # 2. Länge im Input-Feld ändern
    input_field = page.locator("#length")
    input_field.fill("20")
    
    # 3. Button klicken
    page.click("#gen-btn")
    
    # 4. Prüfen, ob das Passwort-Feld sichtbar wird und Text enthält
    result_div = page.locator("#result")
    expect(result_div).to_be_visible()
    expect(result_div).not_to_be_empty()
    
    # 5. Prüfen, ob die Stärken-Anzeige "Stark" ist
    strength_display = page.locator("#strength-display")
    expect(strength_display).to_contain_text("Stärke: Stark")