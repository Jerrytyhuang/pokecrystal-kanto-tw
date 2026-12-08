#!/usr/bin/env python3
"""grid.py OUT.png COLS SCALE file1.png[:label] ... -> contact sheet of GB screenshots."""
import sys
from PIL import Image, ImageDraw, ImageFont
out, cols, sc = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
items = [a.split(":", 1) if ":" in a else (a, a.rsplit("/", 1)[-1][:-4]) for a in sys.argv[4:]]
H = 18
rows = (len(items) + cols - 1) // cols
W = Image.new("RGB", (cols * 160 * sc, rows * (144 * sc + H)), "white")
d = ImageDraw.Draw(W)
f = None
for fp, kw in (("/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc", {"index": 3}), ("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", {})):
    try: f = ImageFont.truetype(fp, 13, **kw); break
    except Exception: pass
for i, (p, lab) in enumerate(items):
    x, y = (i % cols) * 160 * sc, (i // cols) * (144 * sc + H)
    d.text((x + 3, y + 2), lab, fill="black", font=f)
    W.paste(Image.open(p).convert("RGB").resize((160 * sc, 144 * sc), 0), (x, y + H))
W.save(out)
