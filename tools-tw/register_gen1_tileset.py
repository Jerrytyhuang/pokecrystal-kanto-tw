#!/usr/bin/env python3
"""Register a Gen 1 tileset (already listed in gen1_tileset.TILESETS) in the Crystal tables.
  register_gen1_tileset.py cavern house ...   (idempotent)
Touches constants/tileset_constants.asm, data/tilesets.asm, gfx/tilesets.asm (bank $79 section
"Gen1 Kanto Tilesets"; new ones go to a floating "Gen1 Kanto Tilesets 2" section),
gfx/tileset_palette_maps.asm and data/tileset_anims.asm (no animation)."""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]


def camel(n):
    return "".join(p.capitalize() for p in n.split("_"))


def edit(path, fn):
    p = ROOT / path
    s = p.read_text()
    t = fn(s)
    if t != s:
        p.write_text(t)


for name in sys.argv[1:]:
    C, U = camel(name), name.upper()
    lab = f"TilesetGen1{C}"
    if f"TILESET_GEN1_{U} " in (ROOT / "constants/tileset_constants.asm").read_text():
        print("already", name); continue
    edit("constants/tileset_constants.asm", lambda s: s.replace(
        "DEF NUM_TILESETS EQU", f"\tconst TILESET_GEN1_{U:<30} ; (Gen 1 Kanto, this hack)\nDEF NUM_TILESETS EQU"))
    edit("data/tilesets.asm", lambda s: s.replace(
        "\tassert_table_length NUM_TILESETS + 1", f"\ttileset {lab}\n\tassert_table_length NUM_TILESETS + 1"))

    def gfx(s):
        if 'SECTION "Gen1 Kanto Tilesets 2"' not in s:
            s = s.rstrip("\n") + '\n\n\nSECTION "Gen1 Kanto Tilesets 2", ROMX\n; more tilesets imported by tools-tw/gen1_tileset.py\n'
        return s.rstrip("\n") + (f"\n\n{lab}GFX::\nINCBIN \"gfx/tilesets/gen1_{name}.2bpp.lz\"\n\n{lab}Meta::\n"
                                 f"INCBIN \"data/tilesets/gen1_{name}_metatiles.bin\"\n\n{lab}Coll::\n"
                                 f"INCLUDE \"data/tilesets/gen1_{name}_collision.asm\"\n")
    edit("gfx/tilesets.asm", gfx)
    edit("gfx/tileset_palette_maps.asm", lambda s: s.replace(
        "TilesetGen1GymPalMap:\nINCLUDE \"gfx/tilesets/gen1_gym_palette_map.asm\"\n",
        f"TilesetGen1GymPalMap:\nINCLUDE \"gfx/tilesets/gen1_gym_palette_map.asm\"\n\n{lab}PalMap:\nINCLUDE \"gfx/tilesets/gen1_{name}_palette_map.asm\"\n"))
    edit("data/tileset_anims.asm", lambda s: s.replace("TilesetGen1GymAnim:\n", f"TilesetGen1GymAnim:\n{lab}Anim:\n"))
    print("registered", name)
