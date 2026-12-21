#!/usr/bin/env python3
"""Replace English words baked into UI tile graphics with 8px Traditional
Chinese glyphs (Fusion Pixel 8px monospaced zh_TW, SIL OFL 1.1).

Idempotent: always starts from the pret originals (git show 9ce4c4e:<png>).
"""
import subprocess, io
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
BDF = ROOT / "tools-tw/fonts/fusion-pixel-8px-monospaced-zh_tw.bdf"
BASE_COMMIT = "9ce4c4e"


def load_bdf(chars):
    want = {ord(c) for c in chars}
    out, cur, bits, bbx = {}, None, None, None
    for line in BDF.read_text().splitlines():
        if line.startswith("ENCODING"):
            cur = int(line.split()[1])
        elif line.startswith("BBX"):
            bbx = list(map(int, line.split()[1:]))
        elif line == "BITMAP":
            bits = []
        elif line == "ENDCHAR":
            if cur in want:
                w, h, xo, yo = bbx
                g = [[0] * 8 for _ in range(8)]
                top = 8 - 1 - (yo + h - 1) - 1  # ascent 7 (FONTBOUNDINGBOX 8 8 0 -1)
                for r, hexrow in enumerate(bits):
                    v = int(hexrow, 16)
                    nb = len(hexrow) * 4
                    for c in range(w):
                        if v >> (nb - 1 - c) & 1:
                            y, x = top + r, xo + c
                            if 0 <= y < 8 and 0 <= x < 8:
                                g[y][x] = 1
                out[chr(cur)] = g
            bits = None
        elif bits is not None:
            bits.append(line.strip())
    missing = [c for c in chars if c not in out and c not in " ▶"]
    assert not missing, missing
    return out


ARROW = [[0] * 8 for _ in range(8)]
for r, n in enumerate([0, 1, 2, 3, 2, 1, 0]):
    for c in range(n + 1):
        ARROW[r][2 + c] = 1 if r < 7 else 0
ARROW[6] = [0] * 8


def original(png):
    data = subprocess.run(["git", "-C", str(ROOT), "show", f"{BASE_COMMIT}:{png}"], capture_output=True, check=True).stdout
    return Image.open(io.BytesIO(data)).convert("L")


def put(im, glyphs, tx, ty, text, fg, bg, rows=range(8), dy=0):
    px = im.load()
    for i, ch in enumerate(text):
        g = ARROW if ch == "▶" else (None if ch == " " else glyphs[ch])
        for y in rows:
            for x in range(8):
                gy = y - dy
                on = g is not None and 0 <= gy < 8 and g[gy][x]
                px[(tx + i) * 8 + x, ty * 8 + y] = fg if on else bg


def clear(im, x0, x1, y0, y1, bg):
    px = im.load()
    for y in range(y0, y1):
        for x in range(x0, x1):
            px[x, y] = bg


def main():
    g = load_bdf("口袋道具狀態編號開始鍵選項選擇搜尋")
    # Pack: "◀▶ POCKET" -> "◀▶ 口袋", "▼▲ ITEMS" -> "▼▲ 道具"
    p = "gfx/pack/pack_menu.png"
    im = original(p)
    put(im, g, 10, 2, "口袋  ", 255, 0)
    clear(im, 39, 64, 24, 32, 0)
    put(im, g, 5, 3, "道具", 255, 0)
    im.save(ROOT / p)
    # Trainer card "STATUS" -> "狀態" (black on white, row 0 is the frame line)
    p = "gfx/trainer_card/card_status.png"
    im = original(p)
    put(im, g, 0, 0, "狀態   ", 0, 255, rows=range(1, 8), dy=0)
    im.save(ROOT / p)
    # Trainer card "ID No." -> "編號"
    p = "gfx/trainer_card/trainer_card.png"
    im = original(p)
    put(im, g, 0, 2, "編號", 0, 255)
    im.save(ROOT / p)
    # Pokedex bottom bar: tiles $41-$4e
    p = "gfx/pokedex/pokedex.png"
    im = original(p)
    put(im, g, 0, 1, "開始鍵▶選項 選擇鍵▶搜尋 ", 255, 0)
    im.save(ROOT / p)
    # Stats screen / trade / Hall of Fame "<ID>№" -> "<ID><ID2>" = "編號":
    # $73 (ID) -> 編, the unused 『 tile $72 -> 號; № ($74, dex "No.") stays
    p = "gfx/font/font_battle_extra.png"
    im = original(p)
    put(im, g, 3, 1, "編", 0, 255)
    put(im, g, 2, 1, "號", 0, 255)
    im.save(ROOT / p)
    print("redrew 5 label graphics")


if __name__ == "__main__":
    main()
