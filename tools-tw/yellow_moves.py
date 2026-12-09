#!/usr/bin/env python3
"""Yellow trainer movesets: default level-up moves (Gen 1 rule: level-1 moves, then each
learnset move up to the level, oldest dropped) plus SpecialTrainerMoves overrides.
  yellow_moves.py GiovanniData 3 GIOVANNI 3   -> "; M M M M | ..." for era1_trainers.txt"""
import re, sys
from pathlib import Path
Y = Path("/workspace/pokeyellow-zh")
ROOT = Path(__file__).resolve().parents[1]


def species_file(sp):
    return Y / "data/pokemon/base_stats" / (sp.lower().replace("_", "").replace("mrmime", "mrmime") + ".asm")


def base_moves(sp):
    for f in (Y / "data/pokemon/base_stats").glob("*.asm"):
        t = f.read_text()
        m = re.search(r"db DEX_(\w+)", t)
        if m and m.group(1) == sp:
            mv = re.search(r"db (.*) ; level 1 learnset", t).group(1)
            return [x.strip() for x in mv.split(",") if x.strip() != "NO_MOVE"]
    raise KeyError(sp)


EVO = (Y / "data/pokemon/evos_moves.asm").read_text()
NAMES = {}
for m in re.finditer(r"^(\w+)EvosMoves:\n(.*?)\n\s*db 0\n(.*?)\n\s*db 0", EVO, re.M | re.S):
    NAMES[m.group(1).upper()] = re.findall(r"db (\d+), (\w+)", m.group(3))


def learnset(sp):
    key = {"MR_MIME": "MRMIME", "NIDORAN_M": "NIDORANM", "NIDORAN_F": "NIDORANF", "FARFETCHD": "FARFETCHD"}.get(sp, sp.replace("_", ""))
    return [(int(l), mv) for l, mv in NAMES[key]]


def moveset(sp, lv):
    mv = base_moves(sp)
    for l, m in learnset(sp):
        if l <= lv and m not in mv:
            mv.append(m)
            if len(mv) > 4:
                mv.pop(0)
    return mv


def party(cls, n):
    for line in (ROOT / "tools-tw/yellow_trainers.txt").read_text().splitlines():
        t = line.split()
        if len(t) > 2 and t[0] == cls and t[1] == str(n):
            return [(int(t[i]), t[i + 1]) for i in range(2, len(t), 2)]
    raise KeyError((cls, n))


def specials(sclass, sid):
    s = (Y / "data/trainers/special_moves.asm").read_text()
    m = re.search(rf"db {sclass}, {sid}\n(.*?)\tdb 0\n", s, re.S)
    return [] if not m else [(int(a), int(b), c) for a, b, c in re.findall(r"db (\d+), (\d+), (\w+)", m.group(1))]


def main():
    cls, n = sys.argv[1], int(sys.argv[2])
    sp = specials(sys.argv[3], sys.argv[4]) if len(sys.argv) > 4 else []
    out = []
    for i, (lv, s) in enumerate(party(cls, n), 1):
        mv = moveset(s, lv)
        mv += ["NO_MOVE"] * (4 - len(mv))
        for p, slot, m in sp:
            if p == i:
                mv[slot - 1] = m
        out.append(" ".join(x for x in mv))
    print("; " + " | ".join(out))


if __name__ == "__main__":
    main()
