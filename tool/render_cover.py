"""Render the editable project cover. Requires Python Playwright + Chromium.

    pip install playwright
    python -m playwright install chromium
    python tool/render_cover.py

The HTML uses the project's bundled fonts and actual UI screenshots.
"""

from pathlib import Path

from playwright.sync_api import sync_playwright


def main():
    root = Path(__file__).resolve().parents[1]
    with sync_playwright() as playwright:
        browser = playwright.chromium.launch()
        page = browser.new_page(viewport={"width": 1600, "height": 800}, device_scale_factor=1)
        page.goto((root / "docs/cover.html").as_uri(), wait_until="networkidle")
        page.evaluate("document.fonts.ready")
        page.locator(".cover").screenshot(path=str(root / "docs/cover.png"))
        browser.close()


if __name__ == "__main__":
    main()
