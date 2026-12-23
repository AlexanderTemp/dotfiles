#!/usr/bin/env python3
"""Binance Futures mark prices for waybar; coinwatch_menu.py edits the coins in coinwatch.json."""
import json
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from pathlib import Path
from urllib.parse import quote

from theme import colors

API = "https://fapi.binance.com/fapi/v1"
COINS_FILE = Path.home() / ".config/waybar/coinwatch.json"

C = colors()
UP, DOWN, FLAT = "#9ADE7B", C["error"], C["on_surface"]
HEADER, DIM = C["primary"], C["on_surface"]

def arrow_and_color(change):
    if change > 0:
        return "↑", UP
    if change < 0:
        return "↓", DOWN
    return "→", FLAT

def load_coins():
    return json.loads(COINS_FILE.read_text())

def get(path, symbol):
    req = urllib.request.Request(f"{API}/{path}?symbol={quote(symbol)}", headers={"User-Agent": "dotfiles-coinwatch"})
    try:
        with urllib.request.urlopen(req, timeout=5) as resp:
            return json.load(resp)
    except (OSError, ValueError):
        return None

def fetch(coins):
    symbols = [c["symbol"] for c in coins]
    with ThreadPoolExecutor(16) as pool:
        marks = pool.map(lambda s: get("premiumIndex", s), symbols)
        tickers = pool.map(lambda s: get("ticker/24hr", s), symbols)
        return {
            s: (float(m["markPrice"]), float(t["priceChangePercent"]))
            for s, m, t in zip(symbols, marks, tickers) if m and t
        }

def main():
    coins = load_coins()
    data = fetch(coins)
    if coins and not data:
        print(json.dumps({"text": "no data", "tooltip": "Binance did not respond", "class": "error"}))
        return

    bar_parts = []
    rows = []
    width = max((len(c["label"]) for c in coins), default=0) + 1

    for coin in coins:
        label, decimals = coin["label"], coin["decimals"]
        if coin["symbol"] not in data:
            rows.append(f"  {label:<{width}}unavailable")
            continue
        price, change = data[coin["symbol"]]
        arrow, color = arrow_and_color(change)
        price_fmt = f"{price:,.{decimals}f}"
        change_fmt = f"{abs(change):.2f}"

        rows.append(
            f"  {label:<{width}}<span foreground='{color}'>${price_fmt:<14} {arrow}{change_fmt}%</span>"
        )

        if coin["bar"]:
            sign = "+" if change > 0 else "-" if change < 0 else ""
            bar_parts.append(f"{label} ${price_fmt} <span foreground='{color}'>{sign}{change_fmt}%</span>")

    text = "   ".join(bar_parts) or "coinwatch"

    sep = f"<span foreground='{DIM}' fgalpha='50%'>{'─' * 30}</span>"
    header = f"<span font_weight='bold' foreground='{HEADER}'>coinwatch</span>"
    updated = f"<span foreground='{DIM}' fgalpha='50%'>Updated {datetime.now():%H:%M:%S}</span>"

    tooltip_body = "\n".join([header, sep, *rows, sep, updated])
    tooltip = f"<span font_family='FantasqueSansM Nerd Font Mono'>{tooltip_body}</span>"

    print(json.dumps({"text": text, "tooltip": tooltip, "class": "ok"}))

if __name__ == "__main__":
    main()
