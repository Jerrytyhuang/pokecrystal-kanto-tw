#!/usr/bin/env python3
"""Replace the English move descriptions in data/moves/descriptions.asm with
the Traditional Chinese lines in tools-tw/move_desc_tw.txt.

Untranslated 1-byte Latin text cannot be shown: its font tiles ($80-$DF) are
the 12x12 glyph ring. Fails if any description stays English. Idempotent.
"""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
ASM = ROOT / "data/moves/descriptions.asm"
tw = {}
for line in (ROOT / "tools-tw/move_desc_tw.txt").read_text(encoding="utf-8").splitlines():
    if line.strip() and not line.startswith("#"):
        lab, l1, l2 = [x.strip() for x in line.split("|")]
        tw[lab + "Description"] = (l1, l2)
s = ASM.read_text(encoding="utf-8")
def sub(m):
    lab = m.group(1)
    if lab not in tw:
        return m.group(0)
    l1, l2 = tw[lab]
    return f'{lab}:\n\tdb   "{l1}"\n\tnext "{l2}@"\n'
s = re.sub(r'(?m)^(\w+Description):\n(?:\t(?:db|next)\s+"[^"]*"\n)+', sub, s)
ASM.write_text(s, encoding="utf-8")
left = [m.group(1) for m in re.finditer(r'(?m)^(\w+Description):\n\t(?:db|next)\s+"([^"]*)"', s)
        if re.search(r"[A-Za-z]{2,}", m.group(2))]
print(f"move descriptions: {len(tw)} translated; English left: {left}")
sys.exit(1 if left else 0)
