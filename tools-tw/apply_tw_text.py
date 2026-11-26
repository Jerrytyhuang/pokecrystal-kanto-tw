#!/usr/bin/env python3
"""Replace text blocks by label with Traditional Chinese versions.

tools-tw/tw_text/*.txt lines: `Label | asm line | asm line ...` ("" = blank).
Every label is searched in data/text/*.asm (and files given on argv) and its
body (up to the next label) is replaced.  Idempotent.
"""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
FILES = [ROOT / "data/text/battle.asm", ROOT / "data/text/std_text.asm",
         ROOT / "data/text/common_1.asm", ROOT / "data/text/common_2.asm",
         ROOT / "data/text/common_3.asm"] + [Path(a) for a in sys.argv[1:]]

entries = {}
for f in sorted((ROOT / "tools-tw/tw_text").glob("*.txt")):
    for line in f.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        lab, *body = [x.strip() for x in re.split(r"\|", line)]
        entries[lab] = body

done = set()
for f in FILES:
    s = f.read_text(encoding="utf-8")
    parts = re.split(r"(?m)^(?=[A-Za-z_]\w*::?)", s)
    out = []
    for p in parts:
        m = re.match(r"([A-Za-z_]\w*)(::?)([^\n]*)\n", p)
        if m and m.group(1) in entries:
            lab = m.group(1)
            body = "\n".join(("\t" + x) if x else "" for x in entries[lab])
            out.append(f"{lab}{m.group(2)}{m.group(3)}\n{body}\n\n")
            done.add(lab)
        else:
            out.append(p)
    f.write_text("".join(out), encoding="utf-8")
missing = set(entries) - done
print(f"applied {len(done)} blocks; missing: {sorted(missing)}")
