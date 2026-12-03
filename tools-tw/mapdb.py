#!/usr/bin/env python3
"""Parse map constants/headers/blocks/tilesets from source, era-aware.

MAPS[(group, num)] = {"name", "blk", "bw", "tileset"} for every map, with the
round-1 (Gen 1) KantoEraVariants header substituted when era != 3.
"""
from __future__ import annotations
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def _read(p):
    return (ROOT / p).read_text(encoding="utf-8")


def map_constants():
    """NAME -> (group, num, width, height)"""
    out, g, n = {}, 0, 0
    for line in _read("constants/map_constants.asm").splitlines():
        line = line.split(";")[0].strip()
        if line.startswith("newgroup"):
            g += 1; n = 0
        m = re.match(r"map_const\s+(\w+),\s*(\d+),\s*(\d+)", line)
        if m:
            n += 1
            out[m.group(1)] = (g, n, int(m.group(2)), int(m.group(3)))
        m = re.match(r"era_variant_const\s+(\w+),\s*\w+,\s*(\d+),\s*(\d+)", line)
        if m:
            out[m.group(1)] = (None, None, int(m.group(2)), int(m.group(3)))
    return out


def _headers(text):
    return re.findall(r"^\s*map\s+(\w+),\s*(TILESET_\w+)", text, re.M)


def tileset_files():
    """TILESET_X -> collision file stem (data/tilesets/<stem>_collision.asm)"""
    consts = []
    for line in _read("constants/tileset_constants.asm").splitlines():
        m = re.match(r"\s*const\s+(TILESET_\w+)", line)
        if m:
            consts.append(m.group(1))
    labels = re.findall(r"^\s*tileset\s+(\w+)", _read("data/tilesets.asm"), re.M)
    gfx = _read("gfx/tilesets.asm")
    # one collision file can carry several labels (TilesetCaveColl:: / TilesetDarkCaveColl::)
    coll = {}
    for m in re.finditer(r"((?:^\w+Coll::\s*\n)+)INCLUDE \"data/tilesets/(\w+)_collision.asm\"", gfx, re.M):
        for lab in re.findall(r"^(\w+)Coll::", m.group(1), re.M):
            coll[lab] = m.group(2)
    # consts start at TILESET_JOHTO = 1 (index 0 is TILESET_DEFAULT? keep order)
    out = {}
    for c, lab in zip(consts, labels[1:]):  # labels[0] is Tileset0
        out[c] = coll.get(lab)
    return out


def block_files():
    out, pending = {}, []
    for line in _read("data/maps/blocks.asm").splitlines():
        m = re.match(r"^(\w+)_Blocks:", line)
        if m:
            pending.append(m.group(1)); continue
        m = re.match(r'\s*INCBIN "(.+\.blk)"', line)
        if m:
            for p in pending:
                out[p] = m.group(1)
            pending = []
    for line in _read("data/maps/gen1_attributes.asm").splitlines():
        m = re.match(r'DEF (\w+)_Blocks EQUS "(\w+)_Blocks"', line)
        if m and m.group(2) in out:
            out[m.group(1)] = out[m.group(2)]
    return out


def build(era=1):
    mc = map_constants()
    ts = tileset_files()
    bf = block_files()
    maps_txt = _read("data/maps/maps.asm")
    # group order: MapGroup_X labels in file order, each followed by its maps
    groups = re.split(r"^MapGroup_\w+:", maps_txt, flags=re.M)[1:]
    byname = {}
    for k, (g, n, w, h) in mc.items():
        if g:
            byname[(g, n)] = k
    out = {}
    for gi, body in enumerate(groups, 1):
        for ni, (label, tset) in enumerate(_headers(body), 1):
            const = byname.get((gi, ni))
            w = mc[const][2] if const else None
            out[(gi, ni)] = {"name": label, "blk": bf.get(label), "bw": w, "tileset": ts.get(tset), "const": const}
    if era != 3:
        var_txt = _read("data/maps/kanto_era_variants.asm")
        hdr = {m.group(1): (m.group(2), m.group(3)) for m in re.finditer(r"^(\w+)Header:\s*\n\s*map\s+(\w+),\s*(TILESET_\w+)", var_txt, re.M)}
        for mconst, hlabel in re.findall(r"^\s*era_variant\s+(\w+),\s*(\w+)Header", var_txt, re.M):
            g, n, _, _ = mc[mconst]
            label, tset = hdr[hlabel]
            w = next((ww for k, (gg, nn, ww, hh) in mc.items() if gg is None and k.replace("_", "") == label.upper()), None)
            out[(g, n)] = dict(out[(g, n)], name=label, blk=bf.get(label), bw=w or out[(g, n)]["bw"], tileset=ts.get(tset))
    return out


if __name__ == "__main__":
    import sys
    db = build(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    for k, v in sorted(db.items()):
        if v["const"] and any(s in v["const"] for s in ("VIRIDIAN", "PEWTER", "ROUTE_1", "ROUTE_2", "PALLET", "ROUTE_22", "ROUTE_3")):
            print(k, v)
