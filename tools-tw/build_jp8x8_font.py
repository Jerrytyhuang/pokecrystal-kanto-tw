#!/usr/bin/env python3
"""Build native 8x8 Japanese kana font (gfx/font/font.png, font_inversed.png, font_extra.png)
from Misaki Gothic 2nd BDF (ISO10646-1) matching official Pokémon Crystal JP tile indices ($80-$FF).
"""
import re
from pathlib import Path
from PIL import Image, ImageOps

ROOT = Path(__file__).resolve().parent.parent
BDF_PATH = Path("/tmp/misaki/misaki_gothic_2nd.bdf")


def parse_bdf_unicode(bdf_path: Path):
    """Parse ISO10646-1 BDF into {unicode_char: 8x8 list of 8 ints}."""
    glyphs = {}
    encoding = None
    bbx = (0, 0, 0, 0)
    in_bitmap = False
    raw_rows = []
    ascent = 7
    with open(bdf_path, "r", encoding="ascii", errors="ignore") as f:
        for line in f:
            line = line.strip()
            if line.startswith("FONT_ASCENT "):
                ascent = int(line.split()[1])
            elif line.startswith("ENCODING "):
                encoding = int(line.split()[1])
            elif line.startswith("BBX "):
                parts = line.split()
                bbx = tuple(int(p) for p in parts[1:5])
            elif line == "BITMAP":
                in_bitmap = True
                raw_rows = []
            elif line == "ENDCHAR":
                if encoding is not None and encoding >= 0:
                    w, h, xoff, yoff = bbx
                    canvas = [0] * 8
                    y_top = ascent - (h + yoff)
                    for r_idx, hex_row in enumerate(raw_rows):
                        y = y_top + r_idx
                        if 0 <= y < 8:
                            bits = int(hex_row, 16)
                            # BDF pads hex rows to full byte(s) on the right
                            byte_bits = len(hex_row) * 4
                            # Shift so bit 7 is column 0
                            if byte_bits > 8:
                                bits >>= (byte_bits - 8)
                            if xoff >= 0:
                                bits >>= xoff
                            else:
                                bits = (bits << (-xoff)) & 0xFF
                            canvas[y] |= (bits & 0xFF)
                    glyphs[chr(encoding)] = canvas
                in_bitmap = False
                encoding = None
            elif in_bitmap and line:
                raw_rows.append(line)
    return glyphs


# Handcrafted crisp 8x8 Game Boy diacritics (bottom-aligned so they sit right above the kana tile below)
HANDAKUTEN_TILE = [
    0b00000000,
    0b00000000,
    0b00000000,
    0b00000000,
    0b00011000,
    0b00100100,
    0b00100100,
    0b00011000,
]

DAKUTEN_TILE = [
    0b00000000,
    0b00000000,
    0b00000000,
    0b00000000,
    0b01001000,
    0b01101100,
    0b00100100,
    0b00000000,
]

# Crisp 8x8 Japanese corner brackets for font_extra.png ($70-$73)
EXTRA_TILES = {
    0x70: [  # 「
        0b00000000,
        0b01111100,
        0b01111100,
        0b01100000,
        0b01100000,
        0b01100000,
        0b01100000,
        0b00000000,
    ],
    0x71: [  # 」
        0b00000000,
        0b00000110,
        0b00000110,
        0b00000110,
        0b00000110,
        0b00111110,
        0b00111110,
        0b00000000,
    ],
    0x72: [  # 『
        0b00000000,
        0b01111110,
        0b01000010,
        0b01011110,
        0b01010000,
        0b01010000,
        0b01110000,
        0b00000000,
    ],
    0x73: [  # 』
        0b00000000,
        0b00001110,
        0b00001010,
        0b00001010,
        0b01111010,
        0b01000010,
        0b01111110,
        0b00000000,
    ],
}


def draw_tile(img: Image.Image, tile_idx: int, rows: list[int]):
    tx = (tile_idx % 16) * 8
    ty = (tile_idx // 16) * 8
    for y in range(8):
        bits = rows[y]
        for x in range(8):
            val = 0 if (bits & (0x80 >> x)) else 255
            img.putpixel((tx + x, ty + y), val)


def main():
    glyphs = parse_bdf_unicode(BDF_PATH)
    print(f"Loaded {len(glyphs)} Unicode glyphs from {BDF_PATH.name}")

    charmap_text = (ROOT / "constants/charmap.asm").read_text(encoding="utf-8")
    tile_to_char = {}
    for m in re.finditer(r'charmap\s+"([^"]+)",\s+\$([0-9a-fA-F]{2})', charmap_text):
        ch, hex_code = m.group(1), int(m.group(2), 16)
        if 0x80 <= hex_code <= 0xFF and len(ch) == 1 and (ord(ch) >= 0x3000 or ch in ('ﾟ', 'ﾞ')):
            # First Japanese charmap wins (don't let fullwidth digits overwrite stock)
            if hex_code not in tile_to_char:
                tile_to_char[hex_code] = ch

    font_path = ROOT / "gfx/font/font.png"
    img = Image.open(font_path).convert("L")

    # Keep stock crisp arrows/gender/math/digits: $EC-$EF, $F1-$F3, $F5-$FF
    keep_stock = {0xEC, 0xED, 0xEE, 0xEF, 0xF1, 0xF2, 0xF3, 0xF5} | set(range(0xF6, 0x100))

    missing = []
    for code, ch in sorted(tile_to_char.items()):
        if code in keep_stock:
            continue
        idx = code - 0x80
        if code == 0xE4:
            draw_tile(img, idx, HANDAKUTEN_TILE)
        elif code == 0xE5:
            draw_tile(img, idx, DAKUTEN_TILE)
        elif ch in glyphs:
            draw_tile(img, idx, glyphs[ch])
        else:
            missing.append((hex(code), ch))

    if missing:
        print("MISSING glyphs:", missing)
    else:
        print(f"All {len(tile_to_char) - len(keep_stock & set(tile_to_char))} Japanese $80-$FF glyphs rendered cleanly!")

    img.save(font_path)
    inv = ImageOps.invert(img)
    inv.save(ROOT / "gfx/font/font_inversed.png")

    extra_path = ROOT / "gfx/font/font_extra.png"
    extra_img = Image.open(extra_path).convert("L")
    for code, rows in EXTRA_TILES.items():
        draw_tile(extra_img, code - 0x60, rows)
    extra_img.save(extra_path)
    print("Saved font.png, font_inversed.png, and font_extra.png")


if __name__ == "__main__":
    main()
