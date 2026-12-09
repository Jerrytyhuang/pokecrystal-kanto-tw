#!/usr/bin/env python3
"""Round-1 trainer battle pics: Yellow class -> pic, matching Gen 1.

Ported pics are taken from the pret pokeyellow source graphics (gfx/trainers/*.png, 4-shade
greyscale) and colourised with a hand-picked middle-colour pair, written as
gfx/trainers/<name>_g1.png (indexed, white/light/dark/black, like Crystal's own pics).

Outputs
  constants/era1_pic_constants.asm   TRAINERPIC_G1_* indexes (after NUM_TRAINER_CLASSES)
  data/trainers/era1_pics.asm        extra TrainerPicPointers / TrainerPalettes rows (INCLUDEd
                                     after each table's assert) + the (class, id) -> pic remap
  gfx/era1_pics.asm                  the INCBINs (SECTION "Era1 Trainer Pics")
`--check` = lint: every round-1 trainer's effective pic must be the expected Yellow pic."""
import re, sys
from pathlib import Path
from PIL import Image
ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh/gfx/trainers")

# name -> (Yellow png, light RGB, dark RGB)
PORTED = {
    "rival1":      ("rival1",      (255, 198, 66),  (99, 74, 156)),   # Crystal's Blue colours
    "rival2":      ("rival2",      (255, 198, 66),  (99, 74, 156)),
    "rival3":      ("rival3",      (255, 198, 66),  (99, 74, 156)),
    "jessiejames": ("jessiejames", (248, 168, 160), (168, 56, 128)),
    "giovanni":    ("giovanni",    (248, 176, 128), (160, 88, 48)),
    "lorelei":     ("lorelei",     (247, 148, 115), (173, 66, 57)),
    "agatha":      ("agatha",      (232, 176, 144), (112, 72, 152)),
    "channeler":   ("channeler",   (206, 140, 99),  (74, 74, 115)),
    "cueball":     ("cueball",     (165, 140, 74),  (33, 24, 82)),
    "engineer":    ("engineer",    (248, 184, 136), (176, 112, 40)),
    "gambler":     ("gambler",     (206, 132, 99),  (74, 74, 123)),
    "tamer":       ("tamer",       (239, 156, 107), (173, 66, 66)),
    "rocker":      ("rocker",      (255, 181, 156), (255, 66, 41)),
}
# Yellow trainer data label -> expected pic: "g1:<ported>" or a Crystal class whose pic is the same trainer type.
EXPECT = {
    "Rival1Data": "g1:rival1", "Rival2Data": "g1:rival2", "Rival3Data": "g1:rival3",
    "GiovanniData": "g1:giovanni", "LoreleiData": "g1:lorelei", "AgathaData": "g1:agatha",
    "ChannelerData": "g1:channeler", "CueBallData": "g1:cueball", "EngineerData": "g1:engineer",
    "GamblerData": "g1:gambler", "TamerData": "g1:tamer", "RockerData": "g1:rocker",
    "LanceData": "CHAMPION", "BrunoData": "BRUNO", "KogaData": "KOGA", "SabrinaData": "SABRINA",
    "BlaineData": "BLAINE", "BrockData": "BROCK", "MistyData": "MISTY", "LtSurgeData": "LT_SURGE",
    "ErikaData": "ERIKA",
    "BeautyData": "BEAUTY", "BikerData": "BIKER", "BirdKeeperData": "BIRD_KEEPER",
    "BlackbeltData": "BLACKBELT_T", "BugCatcherData": "BUG_CATCHER", "BurglarData": "BURGLAR",
    "CooltrainerFData": "COOLTRAINERF", "CooltrainerMData": "COOLTRAINERM", "FisherData": "FISHER",
    "GentlemanData": "GENTLEMAN", "HikerData": "HIKER", "JrTrainerFData": "PICNICKER",
    "JrTrainerMData": "CAMPER", "JugglerData": "JUGGLER", "LassData": "LASS",
    "PokemaniacData": "POKEMANIAC", "PsychicData": "PSYCHIC_T", "RocketData": "GRUNTM",
    "SailorData": "SAILOR", "ScientistData": "SCIENTIST", "SuperNerdData": "SUPER_NERD",
    "SwimmerData": "SWIMMERM", "YoungsterData": "YOUNGSTER",
}
# Hand-written round-1 trainers that are not in era1_trainers.txt: (class, const) -> Yellow data
EXTRA = {("RIVAL1", "RIVAL1_EEVEE"): "Rival1Data", ("BROCK", "BROCK_GEN1"): "BrockData",
         ("MISTY", "MISTY_GEN1"): "MistyData", ("LT_SURGE", "LT_SURGE_GEN1"): "LtSurgeData",
         ("ERIKA", "ERIKA_GEN1"): "ErikaData"}


def yellow_class(cls, const, ydata, n):
    if ydata == "RocketData" and const.startswith("JESSIE_JAMES"):
        return "g1:jessiejames"          # pokeyellow IsFightingJessieJames -> JessieJamesPic
    return EXPECT[ydata]


def trainers():
    out = []
    for l in (ROOT / "tools-tw/era1_trainers.txt").read_text().splitlines():
        t = l.split("#")[0].split(";")[0].split()
        if len(t) >= 4:
            out.append((t[0], t[1], t[2], int(t[3])))
    for (c, k), d in EXTRA.items():
        out.append((c, k, d, 1))
    return out


def class_ids():
    """class -> {const: id} and the class order."""
    ids, order, cur = {}, [], None
    for l in (ROOT / "constants/trainer_constants.asm").read_text().splitlines():
        m = re.match(r"\s*trainerclass (\w+)", l)
        if m:
            cur = m[1]; order.append(cur); ids[cur] = {}; n = 1; continue
        m = re.match(r"\s*const (\w+)", l)
        if m and cur:
            ids[cur][m[1]] = n; n += 1
    return ids, order


def class_pics(order):
    """class -> Crystal pic label from TrainerPicPointers."""
    pics = re.findall(r"^\s*dba_pic (\w+)", (ROOT / "data/trainers/pic_pointers.asm").read_text(), re.M)
    return dict(zip(order, pics[:len(order)]))


def colourise(name):
    src, light, dark = PORTED[name]
    g = Image.open(Y / f"{src}.png").convert("L")
    assert g.size == (56, 56), (name, g.size)
    lut = {255: 0, 170: 1, 85: 2, 0: 3}
    im = Image.new("P", g.size)
    im.putpalette([255, 255, 255, *light, *dark, 0, 0, 0] + [0] * (256 * 3 - 12))
    im.putdata([lut[v] for v in g.getdata()])
    dst = ROOT / f"gfx/trainers/{name}_g1.png"
    old = dst.read_bytes() if dst.exists() else None
    import io
    buf = io.BytesIO(); im.save(buf, "PNG", optimize=True)
    if buf.getvalue() != old:
        dst.write_bytes(buf.getvalue())


def remap():
    ids, order = class_ids()
    rows, problems = [], []
    for cls, const, ydata, n in trainers():
        want = yellow_class(cls, const, ydata, n)
        if const not in ids.get(cls, {}):
            problems.append(f"{cls} {const}: no such trainer const"); continue
        if want.startswith("g1:"):
            rows.append((cls, const, f"TRAINERPIC_G1_{want[3:].upper()}"))
        elif want != cls:
            rows.append((cls, const, want))       # another Crystal class's pic
    return rows, problems


def lint(rows):
    """Recompute each trainer's effective pic from the generated tables and compare with EXPECT."""
    ids, order = class_ids()
    cp = class_pics(order)
    txt = (ROOT / "data/trainers/era1_pics.asm").read_text()
    table = {(m[1], m[2]): m[3] for m in re.finditer(r"^\s*db (\w+), (\w+), (\w+)\s*$", txt, re.M)}
    bad = []
    for cls, const, ydata, n in trainers():
        want = yellow_class(cls, const, ydata, n)
        want_pic = f"{want[3:].capitalize()}G1Pic" if want.startswith("g1:") else cp[want]
        eff = table.get((cls, const), cls)
        got_pic = f"{eff[len('TRAINERPIC_G1_'):].capitalize()}G1Pic" if eff.startswith("TRAINERPIC_G1_") else cp.get(eff)
        if got_pic != want_pic:
            bad.append(f"{cls} {const} ({ydata}): pic {got_pic}, want {want_pic}")
    return bad


def main():
    rows, problems = remap()
    if "--check" not in sys.argv:
        for n in PORTED:
            colourise(n)
        names = list(PORTED)
        c = ["; Generated by tools-tw/gen_era1_pics.py: round-1 (Yellow) trainer pics.\n"]
        for i, n in enumerate(names):
            c.append(f"DEF TRAINERPIC_G1_{n.upper()} EQU NUM_TRAINER_CLASSES + {i + 1}\n")
        c.append(f"DEF NUM_TRAINER_PICS EQU NUM_TRAINER_CLASSES + {len(names)}\n")
        (ROOT / "constants/era1_pic_constants.asm").write_text("".join(c))
        d = ["; Generated by tools-tw/gen_era1_pics.py.\n\nMACRO era1_pic_pointers\n"]
        d += [f"\tdba {n.capitalize()}G1Pic\n" for n in names]
        d.append("ENDM\n\nMACRO era1_pic_palettes\n")
        d += [f'INCBIN "gfx/trainers/{n}_g1.gbcpal", middle_colors\n' for n in names]
        d.append("ENDM\n\nMACRO era1_pic_remap\n; db class, trainer id, pic (class or TRAINERPIC_G1_*)\n")
        d += [f"\tdb {c_}, {k}, {p}\n" for c_, k, p in rows]
        d.append("\tdb -1\nENDM\n")
        (ROOT / "data/trainers/era1_pics.asm").write_text("".join(d))
        g = ['; Generated by tools-tw/gen_era1_pics.py: pret pokeyellow trainer pics, colourised.\n\nSECTION "Era1 Trainer Pics", ROMX\n\n']
        g.append("Era1TrainerPicPointers::\n\ttable_width 3\n\tera1_pic_pointers\n\tassert_table_length NUM_TRAINER_PICS - NUM_TRAINER_CLASSES\n\n")
        g += [f'{n.capitalize()}G1Pic: INCBIN "gfx/trainers/{n}_g1.2bpp.lz"\n' for n in names]
        (ROOT / "gfx/era1_pics.asm").write_text("".join(g))
    bad = problems + lint(rows)
    for b in bad:
        print("gen_era1_pics:", b, file=sys.stderr)
    print(f"gen_era1_pics: {len(trainers())} round-1 trainers, {len(rows)} remapped, {len(bad)} pic mismatches")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
