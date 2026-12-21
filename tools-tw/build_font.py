#!/usr/bin/env python3
"""Build a packed 12x12 Traditional Chinese font and rgbds charmap.

Source: Fusion Pixel 12px monospaced zh_TW (SIL Open Font License 1.1).
Encoding: two-byte codes in unused Crystal first-byte ranges. Written from
scratch for this project; not copied from other Chinese ROM hacks.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BDF_PATH = ROOT / "tools-tw/fonts/fusion-pixel-12px-monospaced-zh_tw.bdf"
OUT_BIN = ROOT / "gfx/kanto_tw/font_12x12.bin"
OUT_BIN_A = ROOT / "gfx/kanto_tw/font_12x12_a.bin"
OUT_BIN_B = ROOT / "gfx/kanto_tw/font_12x12_b.bin"
OUT_BIN_C = ROOT / "gfx/kanto_tw/font_12x12_c.bin"
OUT_BIN_D = ROOT / "gfx/kanto_tw/font_12x12_d.bin"
GLYPHS_PER_BANK = 682  # 682 * 24 = 16368, fits one ROMX bank
ORDER_FILE = ROOT / "tools-tw/glyph_order.txt"
OUT_CHARMAP = ROOT / "data/kanto_tw/charmap_zh.asm"
OUT_INFO = ROOT / "data/kanto_tw/font_info.asm"

# First bytes that do not collide with Crystal PlaceString control codes
# or regular 8x8 characters ($60+).
HI_RANGES = [
    (0x01, 0x13),
    (0x17, 0x1E),
    (0x20, 0x21),
    (0x23, 0x23),
    (0x26, 0x37),
    (0x3A, 0x3E),
    (0x40, 0x48),
    (0x4D, 0x4D),
]
LO_SKIP = {0x00, 0x50}

SCAN_GLOBS = [
    # every source file, so a newly translated string can never fall back
    # to unmapped UTF-8 bytes
    "maps/**/*.asm",
    "data/**/*.asm",
    "engine/**/*.asm",
    "home/**/*.asm",
    "audio/**/*.asm",
    "*.asm",
]

# Always include punctuation / extras used in UI even if a scan misses them.
SEED = (
    "、。・！？：；「」『』（）【】—…ー～＊／－＋＝円☆"
    "０１２３４５６７８９"
    "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをん"
    "がぎぐげござじずぜぞだぢづでどばびぶべぼぱぴぷぺぽぁぃぅぇぉゃゅょっ"
    "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲン"
    "ガギグゲゴザジズゼゾダヂヅデドバビブベボパピプペポァィゥェォャュョッ"
    "図鑑手持ち道具設定記録終了男女子曜日時間戦闘逃げる使う渡す捨てる登録速遅開閉"
    "見捕高度体重技検索赤青緑黄光星花月風"
    "ＡＢＣＤＥＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴＵＶＷＸＹＺａｂｃｄｅｆｇｈｉｊｋｌｍｎｏｐｑｒｓｔｕｖｗｘｙｚ"
)

CJK_RE = re.compile(
    r"[\u2160-\u217F\u3300-\u33FF\u3400-\u9FFF\uF900-\uFAFF\u3000-\u30FF\uFF00-\uFFEF\u2014\u2018-\u201D\u2026\u00B7\u2605\u2606]"
)


# Glyphs drawn for this project where the font has none (12 rows of 12 px).
CUSTOM = {
    "㎏": [
        "............",
        ".#..........",
        ".#..........",
        ".#..#..####.",
        ".#.#..#...#.",
        ".##...#...#.",
        ".#.#..#...#.",
        ".#..#..####.",
        "..........#.",
        ".......###..",
        "............",
        "............",
    ],
}


def custom_glyph(rows: list[str]) -> bytes:
    out = bytearray()
    for r in rows:
        v = 0
        for x, c in enumerate(r[:12]):
            if c == "#":
                v |= 1 << (11 - x)
        out.append((v >> 4) & 0xFF)
        out.append((v & 0x0F) << 4)
    return bytes(out)


# 6x10 digits for the "big number" cells (PrintNumBig): two digits share one
# 16x12 glyph (2x2 tiles) at an 8 px pitch, rows 1-10 like the CJK glyphs.
DIGITS = {
    "0": [".####.", "#....#", "#....#", "#....#", "#....#", "#....#", "#....#", "#....#", "#....#", ".####."],
    "1": ["..##..", ".#.#..", "#..#..", "...#..", "...#..", "...#..", "...#..", "...#..", "...#..", "######"],
    "2": [".####.", "#....#", ".....#", ".....#", "....#.", "...#..", "..#...", ".#....", "#.....", "######"],
    "3": [".####.", "#....#", ".....#", ".....#", "..###.", ".....#", ".....#", ".....#", "#....#", ".####."],
    "4": ["....#.", "...##.", "..#.#.", ".#..#.", "#...#.", "######", "....#.", "....#.", "....#.", "....#."],
    "5": ["######", "#.....", "#.....", "#####.", ".....#", ".....#", ".....#", ".....#", "#....#", ".####."],
    "6": [".####.", "#....#", "#.....", "#.....", "#####.", "#....#", "#....#", "#....#", "#....#", ".####."],
    "7": ["######", ".....#", ".....#", "....#.", "...#..", "..#...", "..#...", "..#...", "..#...", "..#..."],
    "8": [".####.", "#....#", "#....#", "#....#", ".####.", "#....#", "#....#", "#....#", "#....#", ".####."],
    "9": [".####.", "#....#", "#....#", "#....#", ".#####", ".....#", ".....#", ".....#", "#....#", ".####."],
}


def digit_pair_glyph(a: int, b: int) -> bytes:
    """a, b = 0-9, 10 (blank) or 11 (decimal point). (d, blank) draws d centred."""
    rows = [0] * 12  # 16-bit rows
    def put(d, x0):
        for y, r in enumerate(DIGITS[str(d)]):
            for x, c in enumerate(r):
                if c == "#":
                    rows[1 + y] |= 1 << (15 - (x0 + x))
    def dot(x0):
        for y in (8, 9):
            for x in (x0, x0 + 1):
                rows[1 + y] |= 1 << (15 - x)
    if a == 11 and b < 10:
        dot(3); put(b, 9)
    elif b == 11 and a < 10:
        put(a, 1); dot(11)
    elif a < 10 and b < 10:
        put(a, 1); put(b, 9)
    elif a < 10:
        put(a, 5)
    elif b < 10:
        put(b, 9)
    out = bytearray()
    for r in rows:
        out += bytes([r >> 8, r & 0xFF])
    return bytes(out)


def hi_bytes() -> list[int]:
    out = []
    for a, b in HI_RANGES:
        out.extend(range(a, b + 1))
    return out


def lo_bytes() -> list[int]:
    return [i for i in range(0x100) if i not in LO_SKIP]


def codes_for(n: int) -> list[tuple[int, int]]:
    his, los = hi_bytes(), lo_bytes()
    codes = []
    for hi in his:
        for lo in los:
            codes.append((hi, lo))
            if len(codes) >= n:
                return codes
    raise SystemExit(f"need {n} codes, only {len(codes)} available")


def parse_bdf(path: Path) -> dict[int, bytes]:
    glyphs: dict[int, bytes] = {}
    enc = None
    bbx = (12, 12, 0, 0)
    font_bbx = (12, 12, 0, -2)
    rows: list[str] = []
    in_bitmap = False
    with path.open("r", encoding="latin1") as f:
        for line in f:
            line = line.strip()
            if line.startswith("FONTBOUNDINGBOX"):
                p = line.split()
                font_bbx = (int(p[1]), int(p[2]), int(p[3]), int(p[4]))
            elif line.startswith("ENCODING"):
                enc = int(line.split()[1])
            elif line.startswith("BBX"):
                p = line.split()
                bbx = (int(p[1]), int(p[2]), int(p[3]), int(p[4]))
            elif line == "BITMAP":
                in_bitmap = True
                rows = []
            elif line == "ENDCHAR":
                if enc is not None and enc >= 0:
                    glyphs[enc] = pack_glyph(rows, bbx, font_bbx)
                enc = None
                in_bitmap = False
                rows = []
            elif in_bitmap:
                rows.append(line)
    return glyphs


def pack_glyph(rows: list[str], bbx, font_bbx) -> bytes:
    """Pack into 12 rows * 2 bytes (12 bits, padded)."""
    gw, gh, gox, goy = bbx
    fw, fh, fox, foy = font_bbx
    # Destination: 12x12, row 0 is the top of the 12px cell.
    # BDF y origin is the baseline; FONTBOUNDINGBOX y-offset is typically -2
    # for 12px (rows occupy baseline+foy .. baseline+foy+fh-1).
    canvas = [0] * 12
    for i, hexrow in enumerate(rows):
        if not hexrow:
            continue
        val = int(hexrow, 16)
        bits = len(hexrow) * 4
        # x: place at gox - fox
        xoff = gox - fox
        # y: top of font bbox is at row 0. Glyph row i is at
        # (fh - 1 - (goy - foy) - (gh - 1) + i) = i + (foy + fh - goy - gh)
        y = i + (foy + fh - goy - gh)
        if y < 0 or y >= 12:
            continue
        if xoff >= 0:
            rowbits = (val << (12 - min(bits, 12))) >> xoff if False else val
            # shift so that bit 11 (left pixel) is the leftmost drawn pixel
            # val's MSB is the leftmost glyph pixel.
            shift = 16 - bits - xoff  # into a 16-bit row, we'll use top 12
            # We'll store 12 bits in the high 12 of 16, or just 12 in 16 with padding on the right.
            if shift >= 0:
                rowbits = val << shift
            else:
                rowbits = val >> (-shift)
        else:
            rowbits = val << (16 - bits + xoff)
        # Keep 16 bits, we only use the top 12 (bits 15-4).
        canvas[y] |= (rowbits >> 4) & 0xFFF if False else 0
        # Simpler: build 12-bit using xoff
        # leftmost pixel of val (bit bits-1) maps to x = xoff
        row12 = 0
        for px in range(bits):
            if val & (1 << (bits - 1 - px)):
                x = xoff + px
                if 0 <= x < 12:
                    row12 |= 1 << (11 - x)
        canvas[y] |= row12
    out = bytearray()
    for row12 in canvas:
        out.append((row12 >> 4) & 0xFF)  # bits 11-4
        out.append((row12 & 0x0F) << 4)  # bits 3-0 in high nibble
    return bytes(out)


def existing_charmap() -> set[str]:
    """Do not remap Crystal's existing 1-byte characters (used as ld a, "…")."""
    text = (ROOT / "constants/charmap.asm").read_text(encoding="utf-8")
    found: set[str] = set()
    for m in re.finditer(r'charmap\s+"((?:\\.|[^"\\])+)"', text):
        raw = m.group(1)
        try:
            ch = bytes(raw, "utf-8").decode("unicode_escape") if "\\" in raw else raw
        except Exception:
            ch = raw
        # only skip single-character tokens, not <PLAYER> etc.
        if not ch.startswith("<") and len(ch) == 1:
            found.add(ch)
        elif len(raw) == 1:
            found.add(raw)
    # also skip the raw one-char matches directly
    for m in re.finditer(r'charmap\s+"([^"]+)"', text):
        s = m.group(1)
        if len(s) == 1:
            found.add(s)
    return found


def collect_chars() -> list[str]:
    skip = existing_charmap()
    found: set[str] = set(ch for ch in SEED if ch not in skip)
    for glob in SCAN_GLOBS:
        for path in ROOT.glob(glob):
            if path.name in {"charmap_zh.asm", "font_info.asm"}:
                continue
            try:
                text = path.read_text(encoding="utf-8")
            except UnicodeDecodeError:
                continue
            found.update(ch for ch in CJK_RE.findall(text) if ch not in skip)
    # Stable order: punctuation first (seed order), then rest by codepoint
    seed_list = []
    seen = set()
    for ch in SEED:
        if ch in found and ch not in seen:
            seed_list.append(ch)
            seen.add(ch)
    rest = sorted((ch for ch in found if ch not in seen), key=lambda c: ord(c))
    fresh = seed_list + rest
    # Stable codes: saves store glyph codes, so characters keep the slot they
    # had in earlier builds (tools-tw/glyph_order.txt); new ones are appended.
    order = ORDER_FILE.read_text(encoding="utf-8").strip("\n") if ORDER_FILE.exists() else ""
    kept = [c for c in order if c not in skip]
    seen_o = set(kept)
    return kept + [c for c in fresh if c not in seen_o]


def main() -> int:
    print("Parsing", BDF_PATH.name, "...")
    glyphs = parse_bdf(BDF_PATH)
    for ch, rows in CUSTOM.items():
        glyphs[ord(ch)] = custom_glyph(rows)
    print(f"  {len(glyphs)} BDF glyphs")
    chars = collect_chars()
    print(f"  {len(chars)} unique characters in scan+seed")
    missing = [ch for ch in chars if ord(ch) not in glyphs]
    if missing:
        print("  missing from font (using empty box):", "".join(missing))
    empty = pack_glyph(["0"] * 0, (0, 0, 0, 0), (12, 12, 0, -2))
    # boxed tofu
    tofu_rows = []
    for y in range(12):
        if y in (0, 11):
            bits = 0xFFF
        else:
            bits = 0x801
        tofu_rows_val = bits
        # unused, we'll set directly
    tofu = bytearray()
    for y in range(12):
        bits = 0xFFF if y in (0, 11) else 0x801
        tofu.append((bits >> 4) & 0xFF)
        tofu.append((bits & 0x0F) << 4)
    tofu = bytes(tofu)

    ORDER_FILE.write_text("".join(chars) + "\n", encoding="utf-8")
    codes = codes_for(len(chars))
    blob = bytearray()
    for ch in chars:
        blob.extend(glyphs.get(ord(ch), tofu))

    digit_base = len(chars)
    for a in range(12):
        for b in range(12):
            blob.extend(digit_pair_glyph(a, b))
    nglyphs = len(blob) // 24

    OUT_BIN.parent.mkdir(parents=True, exist_ok=True)
    OUT_CHARMAP.parent.mkdir(parents=True, exist_ok=True)
    OUT_BIN.write_bytes(blob)
    chunk_glyphs = 128
    chunk_bytes = chunk_glyphs * 24
    nchunks = (len(blob) + chunk_bytes - 1) // chunk_bytes
    for old in OUT_BIN.parent.glob("font_12x12_[0-9][0-9].bin"):
        idx = int(old.stem.rsplit("_", 1)[1])
        if idx >= nchunks:
            old.unlink()
    for i in range(nchunks):
        chunk = blob[i * chunk_bytes:(i + 1) * chunk_bytes]
        (OUT_BIN.parent / f"font_12x12_{i:02d}.bin").write_bytes(chunk)
    # Generate data/kanto_tw/font_table.asm (for Kanto TW DFS bank)
    table_lines = [
        "; Generated by tools-tw/build_font.py — do not edit.",
        "TWFontChunks::",
    ]
    for i in range(nchunks):
        table_lines.append(f"\tdb BANK(TWFont{i:02d})")
        table_lines.append(f"\tdw TWFont{i:02d}")
    (ROOT / "data/kanto_tw/font_table.asm").write_text("\n".join(table_lines) + "\n", encoding="utf-8")
    # Generate data/kanto_tw/font_data.asm (floating ROMX sections)
    data_lines = [
        "; Generated by tools-tw/build_font.py — do not edit.",
    ]
    for i in range(nchunks):
        data_lines.append(f'SECTION "Kanto TW Font {i:02d}", ROMX')
        data_lines.append(f"TWFont{i:02d}::")
        data_lines.append(f'\tINCBIN "gfx/kanto_tw/font_12x12_{i:02d}.bin"')
        data_lines.append("")
    (ROOT / "data/kanto_tw/font_data.asm").write_text("\n".join(data_lines), encoding="utf-8")

    def esc(ch: str) -> str:
        if ch == "\\":
            return r"\\"
        if ch == '"':
            return r"\""
        return ch

    lines = [
        "; Generated by tools-tw/build_font.py — do not edit.",
        "; Fusion Pixel 12px monospaced zh_TW, SIL OFL 1.1.",
        "",
    ]
    for ch, (hi, lo) in zip(chars, codes):
        lines.append(f'\tcharmap "{esc(ch)}", ${hi:02x}, ${lo:02x}')
    OUT_CHARMAP.write_text("\n".join(lines) + "\n", encoding="utf-8")

    OUT_INFO.write_text(
        "; Generated by tools-tw/build_font.py — do not edit.\n"
        f"DEF NUM_TW_GLYPHS EQU {nglyphs}\n"
        f"DEF TW_DIGIT_BASE EQU {digit_base}\n"
        f"DEF TW_GLYPH_SIZE EQU 24\n"
        f"DEF TW_FONT_CHUNK_GLYPHS EQU {chunk_glyphs}\n"
        f"DEF TW_NUM_FONT_CHUNKS EQU {nchunks}\n",
        encoding="utf-8",
    )
    print(f"Wrote {OUT_BIN} ({len(blob)} bytes, {len(chars)} glyphs, {nchunks} chunks of {chunk_glyphs})")
    print(f"Wrote {OUT_CHARMAP}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
