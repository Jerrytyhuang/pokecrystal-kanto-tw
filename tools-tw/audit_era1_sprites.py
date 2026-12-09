#!/usr/bin/env python3
"""Round-1 overworld sprite audit: every object of a Gen 1 map (tools-tw/gen1_map.py MAPS) is
compared with the pret pokeyellow object at the same tile.  EXPECT maps a Yellow sprite to the
sprite this hack must use (a ported Yellow sprite, or Crystal's own sprite of the same character).
  audit_era1_sprites.py          # lint: exit 1 on a mismatch
  audit_era1_sprites.py --report # every pairing with counts"""
import re, sys
from collections import Counter
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import gen1_map
ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh")

EXPECT = {
    # ported from pret pokeyellow gfx/sprites (gfx/sprites/*_g1.png)
    "GIOVANNI": "GIOVANNI_G1", "JESSIE": "JESSIE_G1", "JAMES": "JAMES_G1",
    # Crystal's own sprite for the same character / trainer type
    "HIKER": "POKEFAN_M", "SWIMMER": "SWIMMER_GUY", "CHANNELER": "GRANNY", "GUARD": "OFFICER",
    "GIRL": "LASS", "BRUNETTE_GIRL": "LASS", "LITTLE_GIRL": "TWIN", "LITTLE_BOY": "YOUNGSTER",
    "SILPH_WORKER_M": "SCIENTIST", "SILPH_WORKER_F": "TEACHER", "SAFARI_ZONE_WORKER": "GYM_GUIDE",
    "CLIPBOARD": "PAPER", "FOSSIL": "ROCK", "OLD_AMBER": "ROCK", "SNORLAX": "BIG_SNORLAX",
    "COOK": "CLERK", "WAITER": "CLERK", "BIKE_SHOP_CLERK": "CLERK", "CHANSEY": "MONSTER", "SEEL": "MONSTER",
    "MIDDLE_AGED_WOMAN": "POKEFAN_F", "MIDDLE_AGED_MAN": "GENTLEMAN", "BALDING_GUY": "POKEFAN_M",
    "GAMBLER": "GENTLEMAN", "SILPH_PRESIDENT": "GENTLEMAN", "WARDEN": "GRAMPS", "MR_FUJI": "GRAMPS",
    "SPIRIT": "GRANNY", "LINK_RECEPTIONIST": "LINK_RECEPTIONIST", "FISHING_GURU": "FISHING_GURU",
    "MONSTER": "MONSTER", "BIRD": "BIRD", "FAIRY": "FAIRY",
    "LORELEI": "LORELEI_G1", "AGATHA": "AGATHA_G1",
}
# Same character with Crystal's more specific sprite (Gen 1 reused a generic one): accepted.
ALLOW = {("SUPER_NERD", "BROCK"), ("BRUNETTE_GIRL", "MISTY"), ("ROCKER", "SURGE"), ("SILPH_WORKER_F", "ERIKA"),
         ("SILPH_WORKER_M", "KOGA"), ("COOLTRAINER_F", "SABRINA"), ("SILPH_PRESIDENT", "BLAINE"),
         ("YOUNGSTER", "BUG_CATCHER"),        # Bug Catcher trainers
         ("COOLTRAINER_F", "LASS"),           # Lass / Jr. Trainer F trainers (Crystal's lass)
         ("HIKER", "BLACK_BELT"),             # Blackbelt trainers
         ("SWIMMER", "SWIMMER_GIRL"),         # Beauty / Jr. Trainer F trainers in the sea
         ("MONSTER", "MACHOP"), ("MONSTER", "POLIWAG"), ("MONSTER", "SLOWPOKE"), ("SEEL", "MONSTER"),
         ("POKE_BALL", "VOLTORB"), ("FOSSIL", "POKE_BALL"), ("SNORLAX", "SNORLAX"),
         ("LINK_RECEPTIONIST", "RECEPTIONIST"), ("COOK", "PHARMACIST"), ("GAMBLER", "GRAMPS"),
         ("GAMBLER_ASLEEP", "GRAMPS"), ("MIDDLE_AGED_MAN", "FISHER"), ("MIDDLE_AGED_MAN", "POKEFAN_M"),
         ("OFFICER_JENNY", "OFFICER"),
         ("SEEL", "LAPRAS"),                  # Fuchsia's fenced Lapras (Gen 1 had no Lapras sprite)
         ("YOUNGSTER", "CLERK")}              # Route 1: the Poke Mart employee


def objs(text, pat):
    return [(int(m[1]), int(m[2]), m[3]) for m in re.finditer(pat, text, re.M)]


def main():
    report = "--report" in sys.argv
    pairs, bad = Counter(), []
    for yname, (label, ts, kind) in gen1_map.MAPS.items():
        yf = Y / "data/maps/objects" / f"{yname}.asm"
        cf = ROOT / "maps/gen1" / f"{label}.asm"
        if not yf.exists() or not cf.exists():
            continue
        ys = objs(yf.read_text(), r"^\s*object_event\s+(\d+),\s*(\d+),\s*SPRITE_(\w+)")
        cs = {(x, y): s for x, y, s in objs(cf.read_text(), r"^\s*object_event\s+(\d+),\s*(\d+),\s*SPRITE_(\w+)")}
        for x, y, s in ys:
            got = cs.get((x, y))
            if got is None:
                continue          # moved / scripted object: not compared
            want = EXPECT.get(s, s)
            pairs[(s, got)] += 1
            if got != want and (s, got) not in ALLOW:
                bad.append(f"{label} ({x},{y}): Yellow SPRITE_{s} -> SPRITE_{got}, want SPRITE_{want}")
    if report:
        for (s, g), n in sorted(pairs.items()):
            print(f"{n:4d}  {s:22s} -> {g}{'' if g == EXPECT.get(s, s) or (s, g) in ALLOW else '   MISMATCH'}")
    for b in bad:
        print("audit_era1_sprites:", b, file=sys.stderr)
    print(f"audit_era1_sprites: {sum(pairs.values())} objects compared, {len(bad)} mismatches")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
