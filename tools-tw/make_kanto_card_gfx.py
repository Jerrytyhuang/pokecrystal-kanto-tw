#!/usr/bin/env python3
"""Build the Kanto trainer-card badge page graphics (gfx/trainer_card/kanto_*.png).

Sources: pret pokeyellow gfx/trainer_card/badges.png (/workspace/pokeyellow-zh, Gen 1 leader
faces + badges, 16x16 each, alternating face/badge, Brock..Giovanni; Gen 1 draws Giovanni as a
'?', so his face is cropped from pokeyellow gfx/trainers/giovanni.png) and the Johto sheets
already in the repo (numerals, 'BADGES' caption, shine frames).
 - kanto_leaders.png: same 10x9-tile layout as leaders.png: per row the
   numeral tile + a 3x3-tile face.  The 16x16 Gen 1 face sits in the right
   2x2 tiles/bottom 2 rows of the 24x24 cell (the badge sprite covers the
   left part, as with the Johto faces).
 - kanto_badges.png: 8 Gen 1 badges (4 tiles each) + the 3 shared shine
   groups of badges.png.
Run: tools-tw/make_kanto_card_gfx.py [/path/to/pokered/badges.png]
"""
import sys, urllib.request, io
from pathlib import Path
from PIL import Image
import numpy as np

root = Path(__file__).resolve().parents[1]
gfx = root / "gfx/trainer_card"
YELLOW = Path("/workspace/pokeyellow-zh/gfx")
src = sys.argv[1] if len(sys.argv) > 1 else YELLOW / "trainer_card/badges.png"
red = np.array(Image.open(src).convert("L"))
assert red.shape == (256, 16)
faces = [red[32 * i:32 * i + 16] for i in range(8)]
giov = np.array(Image.open(YELLOW / "trainers/giovanni.png").convert("L"))
faces[7] = giov[1:17, 19:35]       # head of the Gen 1 Giovanni pic
badges = [red[32 * i + 16:32 * i + 32] for i in range(8)]

lead = np.array(Image.open(gfx / "leaders.png").convert("L"))
kl = lead.copy()
for i in range(8):
    cell = np.full((24, 24), 255, np.uint8)
    cell[8:24, 8:24] = faces[i]
    for ty in range(3):
        for tx in range(3):
            kl[i * 8:(i + 1) * 8, (1 + ty * 3 + tx) * 8:(2 + ty * 3 + tx) * 8] = cell[ty * 8:(ty + 1) * 8, tx * 8:(tx + 1) * 8]
Image.fromarray(kl, "L").save(gfx / "kanto_leaders.png")

jb = np.array(Image.open(gfx / "badges.png").convert("L"))
kb = np.concatenate(badges + [jb[16 * 8:]], 0)
assert kb.shape == jb.shape
Image.fromarray(kb, "L").save(gfx / "kanto_badges.png")
print("wrote kanto_leaders.png, kanto_badges.png")
