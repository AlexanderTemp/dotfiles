import re
from pathlib import Path


def colors():
    c = {"primary": "#61afef", "on_surface": "#abb2bf", "error": "#ff8f8f"}
    path = Path.home() / ".config/matugen/colors.css"
    if path.exists():
        c.update(re.findall(r"@define-color (\w+) (#[0-9a-fA-F]{6});", path.read_text()))
    return c
