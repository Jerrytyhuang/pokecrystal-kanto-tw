#!/usr/bin/env python3
"""Render maps/gen1/<Label>.blk with the imported Gen 1 tileset (+ collision dots, grid)."""
import sys, re
from pathlib import Path
from PIL import Image, ImageDraw
ROOT = Path(__file__).resolve().parents[1]

def render(label, ts, w, out, grid=True):
    tiles = Image.open(ROOT / f"gfx/tilesets/gen1_{ts}.png").convert("RGB")
    meta = (ROOT / f"data/tilesets/gen1_{ts}_metatiles.bin").read_bytes()
    coll = [l.split(";")[0].replace("tilecoll", "").strip().split(", ") for l in (ROOT / f"data/tilesets/gen1_{ts}_collision.asm").read_text().splitlines() if "tilecoll" in l]
    blk = (ROOT / f"maps/gen1/{label}.blk").read_bytes()
    h = len(blk) // w
    im = Image.new("RGB", (w * 32, h * 32))
    d = ImageDraw.Draw(im)
    col = {"WALL": None, "FLOOR": None, "TALL_GRASS": (0, 160, 0), "WATER": (0, 0, 255), "DOOR": (255, 0, 255)}
    for by in range(h):
        for bx in range(w):
            b = blk[by * w + bx]
            for i in range(16):
                t = meta[b * 16 + i]
                im.paste(tiles.crop(((t % 16) * 8, (t // 16) * 8, (t % 16) * 8 + 8, (t // 16) * 8 + 8)), (bx * 32 + (i % 4) * 8, by * 32 + (i // 4) * 8))
            for q in range(4):
                c = coll[b][q]
                x0, y0 = bx * 32 + (q % 2) * 16, by * 32 + (q // 2) * 16
                if c == "WALL":
                    d.rectangle([x0 + 6, y0 + 6, x0 + 9, y0 + 9], fill=(255, 0, 0))
                elif c != "FLOOR":
                    d.rectangle([x0 + 4, y0 + 4, x0 + 11, y0 + 11], outline=col.get(c, (255, 128, 0)))
    if grid:
        for x in range(0, w * 2, 2):
            d.text((x * 16 + 1, 0), str(x), fill=(0, 0, 255))
        for y in range(0, h * 2, 2):
            d.text((0, y * 16 + 1), str(y), fill=(0, 0, 255))
    im.save(out)

if __name__ == "__main__":
    render(sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4])
