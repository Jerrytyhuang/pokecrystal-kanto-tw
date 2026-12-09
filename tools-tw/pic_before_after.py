#!/usr/bin/env python3
"""pic_before_after.py OUT.png: trainer pics before (the Crystal class pic the era-1 trainer used)
and after (the Yellow pic now remapped in data/trainers/era1_pics.asm), from the build's PNGs."""
import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
G = Path(__file__).resolve().parents[1] / "gfx/trainers"
PAIRS = [("勁敵 青綠（尼比前）", "rival1", "rival1_g1"), ("勁敵 青綠（22號道路 2）", "rival1", "rival2_g1"),
         ("冠軍 青綠", "rival1", "rival3_g1"), ("武藏＆小次郎", "executive_m", "jessiejames_g1"),
         ("坂木（火箭隊基地）", "executive_m", "giovanni_g1"), ("科拿", "karen", "lorelei_g1"),
         ("菊子", "karen", "agatha_g1"), ("渡（冠軍圖）", "will", "champion"), ("祈禱師", "medium", "channeler_g1")]
SC, CW, H = 3, 56 * 3, 22
f = ImageFont.truetype("/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc", 14, index=3)
W = Image.new("RGB", (len(PAIRS) * (CW + 8) + 70, 2 * (CW + H) + H), "white")
d = ImageDraw.Draw(W)
d.text((4, H + CW // 2), "修正前", fill="black", font=f)
d.text((4, 2 * H + CW + CW // 2), "修正後", fill="black", font=f)
for i, (lab, a, b) in enumerate(PAIRS):
    x = 70 + i * (CW + 8)
    d.text((x, 2), lab, fill="black", font=f)
    for j, n in enumerate((a, b)):
        im = Image.open(G / f"{n}.png").convert("RGB").resize((CW, CW), 0)
        W.paste(im, (x, H + j * (CW + H)))
        d.text((x, H + j * (CW + H) + CW + 2), n, fill="gray", font=f)
W.save(sys.argv[1])
