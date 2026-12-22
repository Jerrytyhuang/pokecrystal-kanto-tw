#!/usr/bin/env python3
"""Import a Gen 1 (pret/pokeyellow) tileset into Crystal's tileset format.

Outputs (per tileset NAME):
  gfx/tilesets/gen1_NAME.png                (tiles, unchanged 2bpp art)
  data/tilesets/gen1_NAME_metatiles.bin     (16-byte blocks, + clones)
  data/tilesets/gen1_NAME_collision.asm     (4 quadrant collisions per block)
  gfx/tilesets/gen1_NAME_palette_map.asm    (per-tile CGB palettes)

Collision per 2x2 quadrant follows Gen 1's rule (the tile under the
player's feet is the quadrant's bottom-left tile): walkable list, grass,
water, ledges, doors, counters. Per-map warp quadrants that need a
different collision (warp carpets at map edges) are handled by cloning
the block (see gen1_map.py), so clones are appended after block $7F.

Palette maps come from pokered-gbc's color/tilesets/*.asm (see
ATTRIBUTION.md); same tile order as Yellow.
"""
import json, re, shutil, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh")
GBC = Path("/workspace/pokered-gbc")

TILESETS = {
    # name: (gen1 png/bst name, walkable, grass, water, doors, counters, warp tiles, palmap)
    "overworld": dict(png="overworld", coll=[0x00, 0x10, 0x1b, 0x20, 0x21, 0x23, 0x2c, 0x2d, 0x2e, 0x30, 0x31, 0x33, 0x39, 0x3c, 0x3e, 0x52, 0x54, 0x58, 0x5b],
                      grass=0x52, water=[0x14, 0x32], doors=[0x1b, 0x58], counters=[], warps=[0x1b, 0x58],
                      ledges={0x37: "HOP_DOWN", 0x36: "HOP_DOWN", 0x27: "HOP_LEFT", 0x0d: "HOP_RIGHT", 0x1d: "HOP_RIGHT"},
                      cut=[0x3d], pal="overworld"),
    "forest": dict(png="forest", coll=[0x1e, 0x20, 0x2e, 0x30, 0x34, 0x37, 0x39, 0x3a, 0x40, 0x51, 0x52, 0x5a, 0x5c, 0x5e, 0x5f],
                   grass=0x20, water=[0x14], doors=[0x3a], counters=[], warps=[0x5a, 0x5c, 0x3a], ledges={}, cut=[], pal="forest"),
    "gate": dict(png="gate", coll=[0x01, 0x12, 0x14, 0x1a, 0x1c, 0x37, 0x38, 0x3b, 0x3c, 0x5e],
                 grass=None, water=[], doors=[], counters=[0x17, 0x32], warps=[0x3b, 0x1a, 0x1c], ledges={}, cut=[], pal="gate"),
    "gym": dict(png="gym", coll=[0x11, 0x16, 0x19, 0x2b, 0x3c, 0x3d, 0x3f, 0x4a, 0x4c, 0x4d, 0x03],
                grass=None, water=[], doors=[], counters=[0x3a], warps=[0x4a], ledges={}, cut=[0x50], pal="gym"),
    "house": dict(png="house", coll=[0x01, 0x12, 0x14, 0x28, 0x32, 0x37, 0x44, 0x54, 0x5c],
                  grass=None, water=[], doors=[], counters=[], warps=[], ledges={}, cut=[], pal="house"),
    "cavern": dict(png="cavern", coll=[0x05, 0x15, 0x18, 0x1a, 0x20, 0x21, 0x22, 0x2a, 0x2d, 0x30],
                   grass=None, water=[0x14], doors=[], counters=[], warps=[], ledges={}, cut=[], pal="cavern",
                   pits=[0x22]),  # Seafoam/Victory Road holes (not used by Mt. Moon / Rock Tunnel blocks)
    "underground": dict(png="underground", coll=[0x0b, 0x0c, 0x13, 0x15, 0x18],
                        grass=None, water=[], doors=[], counters=[], warps=[0x13], ledges={}, cut=[], pal="underground"),
    "ship": dict(png="ship", coll=[0x04, 0x0d, 0x17, 0x1d, 0x1e, 0x23, 0x34, 0x37, 0x39, 0x4a],
                 grass=None, water=[0x14], doors=[0x1e], counters=[], warps=[0x37, 0x39, 0x1e, 0x4a], ledges={}, cut=[], pal="ship"),
    "ship_port": dict(png="ship_port", coll=[0x0a, 0x1a, 0x32, 0x3b],
                      grass=None, water=[0x14], doors=[], counters=[], warps=[], ledges={}, cut=[], pal="ship_port"),
    "interior": dict(png="interior", coll=[0x04, 0x0f, 0x15, 0x1f, 0x3b, 0x45, 0x47, 0x55, 0x56],
                     grass=None, water=[], doors=[0x04, 0x15], counters=[], warps=[0x15, 0x55, 0x04], ledges={}, cut=[], pal="interior"),
    "lobby": dict(png="lobby", coll=[0x14, 0x17, 0x1a, 0x1c, 0x20, 0x38, 0x45],
                  grass=None, water=[], doors=[0x1c, 0x38, 0x1a], counters=[0x15, 0x36], warps=[0x1a, 0x1c, 0x38], ledges={}, cut=[], pal="lobby"),
    "facility": dict(png="facility", coll=[0x01, 0x10, 0x11, 0x13, 0x1b, 0x20, 0x21, 0x22, 0x30, 0x31, 0x32, 0x42, 0x43, 0x48, 0x52, 0x55, 0x58, 0x5e],
                     grass=None, water=[], doors=[0x43, 0x58, 0x1b], counters=[0x12], warps=[0x43, 0x58, 0x20], ledges={}, cut=[], pal="facility"),
    "cemetery": dict(png="cemetery", coll=[0x01, 0x10, 0x13, 0x1b, 0x22, 0x42, 0x52],
                     grass=None, water=[], doors=[], counters=[], warps=[0x1b, 0x13], ledges={}, cut=[], pal="cemetery"),
    "mansion": dict(png="mansion", coll=[0x01, 0x05, 0x11, 0x12, 0x14, 0x1a, 0x1c, 0x2c, 0x53],
                    grass=None, water=[], doors=[0x1a, 0x1c, 0x53], counters=[], warps=[0x1a, 0x1c, 0x53], ledges={}, cut=[], pal="mansion"),
    "plateau": dict(png="plateau", coll=[0x1b, 0x23, 0x2c, 0x2d, 0x3b, 0x45],
                    grass=0x45, water=[0x14], doors=[0x3b, 0x1b], counters=[], warps=[0x3b, 0x1b], ledges={}, cut=[], pal="plateau"),
    "lab": dict(png="lab", coll=[0x0c, 0x26, 0x16, 0x1e, 0x34, 0x37],
                grass=None, water=[], doors=[0x34], counters=[], warps=[0x34], ledges={}, cut=[], pal="lab"),
}


def classify(ts, t):
    if t in ts.get("pits", ()):
        return "PIT"
    if t in ts.get("cut", ()):
        return "CUT_TREE"
    if t in ts["ledges"]:
        return ts["ledges"][t]
    if ts["grass"] is not None and t == ts["grass"]:
        return "TALL_GRASS"
    if t in ts["water"]:
        return "WATER"
    if t in ts["doors"]:
        return "DOOR"
    if t in ts["counters"]:
        return "COUNTER"
    if t in ts["coll"]:
        return "FLOOR"
    return "WALL"


def block_collision(ts, blk):
    # quadrants: TL, TR, BL, BR; foot tile = bottom-left tile of each 2x2
    out = []
    for qy in (0, 1):
        for qx in (0, 1):
            out.append(classify(ts, blk[(qy * 2 + 1) * 4 + qx * 2]))
    return out


def palette_map(name):
    src = (GBC / "color/tilesets" / f"{TILESETS[name]['pal']}.asm").read_text()
    pals = []
    for line in src.splitlines():
        m = re.match(r"\s*tilepal\s+0\s*,\s*(.*)", line)
        if m:
            pals += [p.strip() for p in m.group(1).split(",")]
    pals = (pals + ["GRAY"] * 96)[:96]
    lines = []
    for bank in (0, 1):
        for i in range(0, 96, 8):
            lines.append(f"\ttilepal {bank}, " + ", ".join(pals[i:i + 8]))
        if bank == 0:
            lines += ["", "rept 16", "\tdb $ff", "endr", ""]
    return "\n".join(lines) + "\n"


def build(name, clones=()):
    """clones: list of (base_block, [4 collision overrides or None])"""
    ts = TILESETS[name]
    shutil.copy(Y / "gfx/tilesets" / f"{ts['png']}.png", ROOT / "gfx/tilesets" / f"gen1_{name}.png")
    bst = (Y / "gfx/blocksets" / f"{ts['png']}.bst").read_bytes()
    blocks = [bst[i:i + 16] for i in range(0, len(bst), 16)]
    colls = [block_collision(ts, b) for b in blocks]
    while len(blocks) < 128:  # pad so clones start at $80
        blocks.append(bytes(16)); colls.append(["WALL"] * 4)
    for base, ov in clones:
        blocks.append(blocks[base])
        colls.append([o or c for o, c in zip(ov, colls[base])])
    assert len(blocks) <= 256
    (ROOT / "data/tilesets" / f"gen1_{name}_metatiles.bin").write_bytes(b"".join(blocks))
    with open(ROOT / "data/tilesets" / f"gen1_{name}_collision.asm", "w") as f:
        f.write(f"; generated by tools-tw/gen1_tileset.py from pokeyellow {ts['png']}\n")
        for i, c in enumerate(colls):
            f.write(f"\ttilecoll {', '.join(c)} ; {i:02x}\n")
    (ROOT / "gfx/tilesets" / f"gen1_{name}_palette_map.asm").write_text(
        "; generated by tools-tw/gen1_tileset.py (palettes: pokered-gbc)\n" + palette_map(name))
    return blocks, colls


if __name__ == "__main__":
    for n in (sys.argv[1:] or TILESETS):
        build(n)
        print("tileset", n)
