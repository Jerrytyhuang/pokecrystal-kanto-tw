#!/usr/bin/env python3
"""Generate round-1 (Yellow) trainer constants + parties from tools-tw/era1_trainers.txt.

Spec lines:  CLASS CONST YellowClassData n 名字 [; mon moves | mon moves ...]
  e.g.  HIKER HIKER_MTMOON HikerData 1 大山
        MISTY MISTY_GEN1 MistyData 1 小霞 ; TACKLE WITHDRAW | TACKLE WATER_GUN BUBBLEBEAM
A `;` part makes a TRAINERTYPE_MOVES party (one `|`-separated move list per mon).

Writes the consts at the end of each `trainerclass` block in constants/trainer_constants.asm
and the parties at the end of each <Class>Group in data/trainers/parties.asm, between
`; era1-gen begin` / `; era1-gen end` markers (re-runnable). Levels/species come from
tools-tw/yellow_trainers.txt so check_era1_trainers.py passes by construction.
"""
import re
from collections import OrderedDict
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
SPECIES_FIX = {"MR_MIME": "MR__MIME", "FARFETCHD": "FARFETCH_D", "NIDORAN_M": "NIDORAN_M", "NIDORAN_F": "NIDORAN_F"}
B, E = "; era1-gen begin", "; era1-gen end"


def yellow():
    ref = {}
    for line in (ROOT / "tools-tw/yellow_trainers.txt").read_text().splitlines():
        if line.startswith("#") or not line.strip():
            continue
        t = line.split()
        ref[(t[0], int(t[1]))] = [(int(t[i]), SPECIES_FIX.get(t[i + 1], t[i + 1])) for i in range(2, len(t), 2)]
    return ref


def spec():
    per = OrderedDict()
    for line in (ROOT / "tools-tw/era1_trainers.txt").read_text(encoding="utf-8").splitlines():
        line = line.split("#")[0].strip()
        if not line:
            continue
        head, _, moves = line.partition(";")
        cls, const, ycls, n, name = head.split()
        mv = [m.split() for m in moves.split("|")] if moves.strip() else None
        per.setdefault(cls, []).append((const, ycls, int(n), name, mv))
    return per


def strip(text):
    return re.sub(rf"\n?[ \t]*{re.escape(B)}.*?{re.escape(E)}\n", "\n", text, flags=re.S)


def main():
    ref = yellow()
    per = spec()
    tc = strip((ROOT / "constants/trainer_constants.asm").read_text())
    pa = strip((ROOT / "data/trainers/parties.asm").read_text(encoding="utf-8"))
    order = re.findall(r"^\s*trainerclass (\w+)", tc, re.M)
    groups = re.findall(r"^\s*dw (\w+Group)", (ROOT / "data/trainers/party_pointers.asm").read_text(), re.M)
    for cls, items in per.items():
        # constants: before the next trainerclass / end marker after this class
        m = re.search(rf"^\s*trainerclass {cls}\b.*\n((?:(?!\s*trainerclass|\s*DEF NUM_TRAINER_CLASSES|\s*end_).*\n)*)", tc, re.M)
        assert m, cls
        body = m.group(1).rstrip("\n") + "\n"
        add = f"\t{B}\n" + "".join(f"\tconst {c}\n" for c, *_ in items) + f"\t{E}\n"
        tc = tc[:m.start(1)] + body + add + ("\n" if m.group(1).endswith("\n\n") else "") + tc[m.end(1):]
        grp = groups[order.index(cls) - 1]
        out = [f"\t{B}"]
        for const, ycls, n, name, mv in items:
            mons = ref[(ycls, n)]
            out.append(f"\t; {const} (round 1)")
            out.append(f"\t; yellow {ycls} {n}")
            out.append(f'\tdb "{name}@", ' + ("TRAINERTYPE_MOVES" if mv else "TRAINERTYPE_NORMAL"))
            for i, (lv, sp) in enumerate(mons):
                if mv:
                    ms = (mv[i] + ["NO_MOVE"] * 4)[:4]
                    out.append(f"\tdb {lv}, {sp}, " + ", ".join(ms))
                else:
                    out.append(f"\tdb {lv}, {sp}")
            out.append("\tdb -1 ; end")
            out.append("")
        out.append(f"\t{E}")
        gm = re.search(rf"^{grp}:\n((?:(?![A-Za-z_]\w*Group:).*\n)*)", pa, re.M)
        assert gm, grp
        gb = gm.group(1).rstrip("\n") + "\n\n"
        pa = pa[:gm.start(1)] + gb + "\n".join(out) + "\n\n" + pa[gm.end(1):]
    (ROOT / "constants/trainer_constants.asm").write_text(tc)
    (ROOT / "data/trainers/parties.asm").write_text(pa, encoding="utf-8")
    print("gen_era1_parties:", sum(len(v) for v in per.values()), "parties in", len(per), "classes")


if __name__ == "__main__":
    main()
