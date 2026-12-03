#!/usr/bin/env python3
"""Register round-1 maps listed in tools-tw/round1_maps.txt (re-runnable; generated blocks
sit between `; r1maps begin` / `; r1maps end` markers).

Line format (fields separated by whitespace; connections after `|`):
  KIND Label CONST BASE TILES ENV LANDMARK MUSIC PALETTE FISH BORDER [| dir Label CONST offset ...]
KIND  variant  BASE = vanilla map const; the map id keeps BASE's identity in round 1
      new      BASE = map group name (e.g. CERULEAN); a new map id appended to that group
TILES gen1:<tileset>              blocks maps/gen1/<Label>.blk, TILESET_GEN1_<TILESET>
      crystal:<MapLabel>:<TILESET> blocks alias <MapLabel>_Blocks (Crystal interior)
Width/height: gen1 from tools-tw/gen1_skeletons/<Label>.txt, crystal from the Crystal map const.
Scripts: maps/gen1/<Label>.asm, each in its own floating ROMX section.
"""
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
B, E = "; r1maps begin", "; r1maps end"


def read(p):
    return (ROOT / p).read_text(encoding="utf-8")


def write(p, s):
    (ROOT / p).write_text(s, encoding="utf-8")


def strip(s):
    return re.sub(rf"[ \t]*{re.escape(B)}[^\n]*\n.*?{re.escape(E)}[^\n]*\n", "", s, flags=re.S)


def entries():
    out = []
    for line in read("tools-tw/round1_maps.txt").splitlines():
        line = line.split("#")[0].strip()
        if not line:
            continue
        head, *conns = [p.strip() for p in line.split("|")]
        f = head.split()
        kind, label, const, base, tiles, env, lm, mus, pal, fish, border = f
        out.append(dict(kind=kind, label=label, const=const, base=base, tiles=tiles, env=env, lm=lm, mus=mus,
                        pal=pal, fish=fish, border=border, conns=[c.split() for c in conns]))
    return out


def crystal_dims(const, mc_text):
    m = re.search(rf"map_const {const},\s*(\d+),\s*(\d+)", mc_text)
    return int(m.group(1)), int(m.group(2))


def main():
    es = entries()
    mc = strip(read("constants/map_constants.asm"))
    maps = strip(read("data/maps/maps.asm"))
    var = strip(read("data/maps/kanto_era_variants.asm"))
    attrs = strip(read("data/maps/gen1_attributes.asm"))
    blocks = strip(read("data/maps/blocks.asm"))
    scripts = strip(read("data/maps/scripts.asm"))
    newconsts, newheaders, ev_consts, var_entries, var_headers, at, bl, sc = {}, {}, [], [], [], [], [], []
    for e in es:
        L, C = e["label"], e["const"]
        if e["tiles"].startswith("gen1:"):
            ts = "TILESET_GEN1_" + e["tiles"][5:].upper()
            w, h = map(int, re.search(r"(\d+)x(\d+) blocks", read(f"tools-tw/gen1_skeletons/{L}.txt")).groups())
            bl.append(f"{L}_Blocks:\n\tINCBIN \"maps/gen1/{L}.blk\"\n")
        else:
            _, src, ts = e["tiles"].split(":")
            w, h = None, None
            at.append(f'DEF {L}_Blocks EQUS "{src}_Blocks"')
            key = src.upper()
            dims = [(int(a), int(b)) for c, a, b in re.findall(r"map_const (\w+),\s*(\d+),\s*(\d+)", mc)
                    if c.replace("_", "") == key]
            assert len(dims) == 1, (src, dims)
            w, h = dims[0]
        hdr = f"\tmap {L}, {ts}, {e['env']}, {e['lm']}, {e['mus']}, {e['kind'] == 'variant' and e['env'] in ('CAVE', 'DUNGEON') and 'TRUE' or 'FALSE'}, {e['pal']}, {e['fish']}"
        if e["env"] in ("CAVE", "DUNGEON") or "GYM" in C:
            hdr = hdr.replace(", FALSE, PALETTE", ", TRUE, PALETTE")
        if e["kind"] == "variant":
            ev_consts.append(f"\tera_variant_const {C}, {e['base']}, {w}, {h}")
            var_entries.append(f"\tera_variant {e['base']}, {L}Header")
            var_headers.append(f"{L}Header:\n{hdr}")
        else:
            newconsts.setdefault(e["base"], []).append(f"\tmap_const {C}, {w}, {h} ; round 1 only")
            newheaders.setdefault(e["base"], []).append(hdr)
        a = [f"\tmap_attributes {L}, {C}, {e['border']}"]
        for d, cl, cc, off in e["conns"]:
            a.append(f"\tconnection {d}, {cl}, {cc}, {off}")
        at.append("\n".join(a))
        sc.append(f'SECTION "R1 Map {L}", ROMX\nINCLUDE "maps/gen1/{L}.asm"\n')
    # map constants: new ids before each group's endgroup
    for grp, lines in newconsts.items():
        m = re.search(rf"newgroup {grp}\b.*?\n(?=\tendgroup)", mc, re.S)
        assert m, grp
        mc = mc[:m.end()] + f"\t{B} {grp}\n" + "\n".join(lines) + f"\n\t{E}\n" + mc[m.end():]
        cap = grp.title().replace("_", "")
        m = re.search(rf"MapGroup_{cap}:.*?\n(?=\tassert_table_length)", maps, re.S)
        assert m, cap
        maps = maps[:m.end()] + f"\t{B}\n" + "\n".join(newheaders[grp]) + f"\n\t{E}\n" + maps[m.end():]
    mc = mc.rstrip("\n") + f"\n{B}\n" + "\n".join(ev_consts) + f"\n{E}\n"
    var = var.replace("\tdb 0 ; end", f"\t{B}\n" + "\n".join(var_entries) + f"\n\t{E}\n\tdb 0 ; end")
    var = var.rstrip("\n") + f"\n{B}\n" + "\n".join(var_headers) + f"\n{E}\n"
    attrs = attrs.rstrip("\n") + f"\n\n{B}\n" + "\n\n".join(at) + f"\n{E}\n"
    # several floating sections (one big section no longer fits any single bank)
    chunks, cur, size = [], [], 0
    for b in bl:
        f = ROOT / re.search(r'INCBIN "([^"]+)"', b).group(1)
        n = f.stat().st_size if f.exists() else 0
        if cur and size + n > 6000:
            chunks.append(cur); cur, size = [], 0
        cur.append(b); size += n
    if cur:
        chunks.append(cur)
    body = "".join(f"SECTION \"R1 Map Blocks {i + 1}\", ROMX\n" + "\n".join(c) + "\n" for i, c in enumerate(chunks))
    blocks = blocks.rstrip("\n") + f"\n\n{B}\n" + body + f"{E}\n"
    scripts = scripts.rstrip("\n") + f"\n\n{B}\n" + "\n".join(sc) + f"{E}\n"
    write("constants/map_constants.asm", mc)
    write("data/maps/maps.asm", maps)
    write("data/maps/kanto_era_variants.asm", var)
    write("data/maps/gen1_attributes.asm", attrs)
    write("data/maps/blocks.asm", blocks)
    write("data/maps/scripts.asm", scripts)
    print("round1_maps:", len(es), "maps")


if __name__ == "__main__":
    main()
