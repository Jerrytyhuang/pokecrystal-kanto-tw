#!/usr/bin/env python3
"""Flag textbox lines wider than the 18 columns of the dialogue box.

A 2-byte CJK glyph is 2 columns, a 1-byte char (digits, ？！。 etc.) is 1,
<PLAYER>/<RIVAL> count as 8 columns (4 glyphs). Usage: lint_text_width.py [paths]
"""
import re, sys, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[1]
cjk = set(re.findall(r'charmap "(.)"', (ROOT / "data/kanto_tw/charmap_zh.asm").read_text()))
TOK = {"<PLAYER>": 8, "<RIVAL>": 8, "<PLAY_G>": 8, "<USER>": 10, "<TARGET>": 10, "<ENEMY>": 10}
LINE_RE = re.compile(r'^\s*(text|line|cont|para|next|db)\s+"([^"]*)"')
DEFS = {}
def width(s):
    w = 0
    # {d:CONST} prints the constant's decimal value
    s = re.sub(r"\{d:(\w+)\}", lambda m: DEFS.get(m.group(1), "0000"), s)
    # digit runs are drawn as 12 px cells, two digits per 2 columns, so a
    # run of n digits takes n columns plus one if n is odd
    s = re.sub(r"[0-9]+", lambda m: "\x01" * (len(m.group(0)) + len(m.group(0)) % 2), s)
    for tok in re.findall(r"<[^>]*>|.", s):
        if tok == "@": break
        if tok.startswith("<") and len(tok) > 1:
            w += TOK.get(tok, 0)
        else:
            w += 2 if tok in cjk else 1
    return w
paths = sys.argv[1:] or ["maps", "data/text", "data/phone", "data/items/descriptions.asm", "data/moves/descriptions.asm"]
bad = 0
for p in paths:
    for f in sorted((ROOT / p).rglob("*.asm")) if (ROOT / p).is_dir() else [ROOT / p]:
        src = f.read_text(errors="ignore")
        DEFS.update(re.findall(r"^DEF (\w+)\s+EQU\s+(\d+)", src, re.M))
        for i, l in enumerate(src.splitlines(), 1):
            m = LINE_RE.match(l)
            if not m or not any(c in cjk for c in m.group(2)):
                continue
            w = width(m.group(2))
            if w > 18:
                bad += 1
                print(f"{f.relative_to(ROOT)}:{i}: {w} cols: {m.group(2)}")
print(f"{bad} over-wide lines", file=sys.stderr)
sys.exit(1 if bad else 0)
