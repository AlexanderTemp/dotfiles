#!/usr/bin/env python3
"""Fuzzel menu to search Binance Futures contracts and edit the coinwatch list."""
import json
import os
import subprocess
import time
import urllib.request
from decimal import Decimal
from pathlib import Path
from urllib.parse import quote

from coinwatch import API, COINS_FILE, load_coins

CACHE = Path.home() / ".cache/coinwatch-contracts.json"
CACHE_SECONDS = 86400
CONTRACT_TYPES = {"PERPETUAL", "TRADIFI_PERPETUAL"}

def to_coin(contract):
    tick = next(f["tickSize"] for f in contract["filters"] if f["filterType"] == "PRICE_FILTER")
    label = contract["baseAsset"] if contract["quoteAsset"] == "USDT" else contract["symbol"]
    decimals = max(0, -Decimal(tick).normalize().as_tuple().exponent)
    return {"symbol": contract["symbol"], "label": label, "decimals": decimals}

def write_json(path, text):
    tmp = path.with_suffix(".tmp")
    tmp.write_text(text)
    os.replace(tmp, path)

def load_contracts():
    if CACHE.exists() and time.time() - CACHE.stat().st_mtime < CACHE_SECONDS:
        return json.loads(CACHE.read_text())
    try:
        req = urllib.request.Request(f"{API}/exchangeInfo", headers={"User-Agent": "dotfiles-coinwatch"})
        with urllib.request.urlopen(req, timeout=10) as resp:
            found = json.load(resp)["symbols"]
    except (OSError, ValueError):
        if CACHE.exists():
            return json.loads(CACHE.read_text())
        subprocess.run(["notify-send", "coinwatch", "Could not load the Binance coin list"], check=False)
        return []
    contracts = sorted(
        (to_coin(c) for c in found if c["status"] == "TRADING" and c["contractType"] in CONTRACT_TYPES),
        key=lambda c: c["label"],
    )
    CACHE.parent.mkdir(exist_ok=True)
    write_json(CACHE, json.dumps(contracts))
    return contracts

def save_coins(coins):
    lines = ",\n".join("  " + json.dumps(c, ensure_ascii=False) for c in coins)
    write_json(COINS_FILE, f"[\n{lines}\n]\n" if coins else "[]\n")
    subprocess.run(["pkill", "-RTMIN+8", "-x", "waybar"], check=False)

def pick(rows, prompt, placeholder=""):
    result = subprocess.run(
        ["fuzzel", "--dmenu", "--index", "--only-match", "--width", "45", "--lines", str(min(len(rows), 15)),
         "--prompt", prompt, "--placeholder", placeholder],
        input="\n".join(rows), text=True, stdout=subprocess.PIPE, check=False,
    )
    choice = result.stdout.strip()
    return int(choice) if result.returncode == 0 and choice.isdigit() else None

def row(coin):
    mark = {True: "●", False: "○", None: "+"}[coin.get("bar")]
    return f"{mark} {coin['label']:<14} {coin['symbol']}"

def edit(coin, coins):
    if "bar" in coin:
        toggle = "Hide from the bar (keep in tooltip)" if coin["bar"] else "Show in the bar"
        actions = [(toggle, "toggle"), ("Remove", "remove")]
    else:
        actions = [("Add to the bar", "bar"), ("Add to the tooltip only", "tooltip")]
    actions.append(("Open Binance chart", "chart"))

    choice = pick([label for label, _ in actions], f"{coin['label']}: ")
    if choice is None:
        return True
    action = actions[choice][1]
    if action == "chart":
        subprocess.run(["xdg-open", f"https://www.binance.com/en/futures/{quote(coin['symbol'])}"], check=False)
        return False
    if action == "toggle":
        coin["bar"] = not coin["bar"]
    elif action == "remove":
        coins.remove(coin)
    else:
        coins.append({**coin, "bar": action == "bar"})
    save_coins(coins)
    return True

def main():
    contracts = load_contracts()
    while True:
        coins = load_coins()
        watched = {c["symbol"] for c in coins}
        options = coins + [c for c in contracts if c["symbol"] not in watched]
        if not options:
            return
        choice = pick([row(c) for c in options], "Coins: ", "● in bar   ○ tooltip only   + add")
        if choice is None or not edit(options[choice], coins):
            return

if __name__ == "__main__":
    main()
