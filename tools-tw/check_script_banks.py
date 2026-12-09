#!/usr/bin/env python3
"""Lint: a map script's applymovement / writetext / jumptext / opentext-style pointers are
read from the script's own bank, so every target label in maps/gen1 (and Kanto era maps)
must sit in the same ROM bank as the map's scripts (pokecrystal.sym after the build)."""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sym = {}
for l in (ROOT / "pokecrystal.sym").read_text().splitlines():
    m = re.match(r"([0-9a-f]{2}):([0-9a-f]{4}) (\S+)", l)
    if m:
        sym[m[3]] = int(m[1], 16)
CMDS = r"(?:applymovement\s+\w+,|writetext|jumptext|jumptextfaceplayer|showtext|scall|sjump|iftrue|iffalse|ifequal\s+\w+,|ifnotequal\s+\w+,|ifgreater\s+\w+,|ifless\s+\w+,|winlosstext|scrolltext)\s*"
bad = 0
for f in sorted((ROOT / "maps/gen1").glob("*.asm")):
    s = f.read_text()
    labels = re.findall(r"^(\w+)_MapScripts:", s, re.M)
    if not labels or labels[0] + "_MapScripts" not in sym:
        continue
    bank = sym[labels[0] + "_MapScripts"]
    for m in re.finditer(r"\b" + CMDS + r"(\w+)(?:\s*,\s*(\w+))?", s):
        for lab in (m[1], m[2]):
            if lab and lab in sym and not lab.startswith(".") and sym[lab] != bank and not lab[0].isdigit():
                print(f"{f.name}: {lab} in bank ${sym[lab]:02x}, scripts in bank ${bank:02x}")
                bad += 1
    for m in re.finditer(r"^\ttrainer (.*)$", s, re.M):
        for lab in re.findall(r"\b([A-Za-z_]\w*(?:Text|Script))\b", m[1]):
            if lab in sym and sym[lab] != bank:
                print(f"{f.name}: trainer {lab} in bank ${sym[lab]:02x}, scripts in bank ${bank:02x}")
                bad += 1
print(f"check_script_banks: {bad} cross-bank script pointers")
sys.exit(1 if bad else 0)
