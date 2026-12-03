#!/usr/bin/env python3
"""Draft a round-1 .src (zh-TW DSL) for a converted Gen 1 map from pret/pokeyellow data.

  gen1_draft_src.py YellowMap Label PREFIX MAPKEY [DEST=CONST,...]

Writes tools-tw/drafts/<Label>.src (never maps/gen1/src): TRAINER/NPC/SIGN lines carry the
English text (DSL form, '/' new line, '|' paragraph) to be translated by hand, itemballs with
Gen 1 TM numbers mapped to Crystal's TM of the same number, warps (Yellow order; LAST_MAP and
unmapped destinations marked TODO), and the object list. Also prints the era1_trainers.txt lines
and the event flags to add. MAPKEY names flags/consts (e.g. R12 -> EVENT_BEAT_R12_TRAINER_0_G1).
"""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh")

CLASS = {"YOUNGSTER": "YOUNGSTER", "BUG_CATCHER": "BUG_CATCHER", "LASS": "LASS", "SAILOR": "SAILOR",
         "JR_TRAINER_M": "CAMPER", "JR_TRAINER_F": "PICNICKER", "POKEMANIAC": "POKEMANIAC",
         "SUPER_NERD": "SUPER_NERD", "HIKER": "HIKER", "BIKER": "BIKER", "BURGLAR": "BURGLAR",
         "ENGINEER": "SUPER_NERD", "JUGGLER": "JUGGLER", "FISHER": "FISHER", "SWIMMER": "SWIMMERM",
         "CUE_BALL": "BIKER", "GAMBLER": "POKEFANM", "BEAUTY": "BEAUTY", "PSYCHIC": "PSYCHIC_T",
         "ROCKER": "GUITARIST", "TAMER": "POKEFANM", "BIRD_KEEPER": "BIRD_KEEPER",
         "BLACKBELT": "BLACKBELT_T", "SCIENTIST": "SCIENTIST", "ROCKET": "GRUNTM",
         "COOLTRAINER_M": "COOLTRAINERM", "COOLTRAINER_F": "COOLTRAINERF", "GENTLEMAN": "GENTLEMAN",
         "CHANNELER": "MEDIUM", "PSYCHIC_TR": "PSYCHIC_T"}
SPRITE = {"HIKER": "POKEFAN_M", "SWIMMER": "SWIMMER_GUY", "GAMBLER": "GENTLEMAN", "CHANNELER": "GRANNY",
          "SILPH_WORKER_M": "SCIENTIST", "SILPH_WORKER_F": "TEACHER", "SAFARI_ZONE_WORKER": "GYM_GUIDE",
          "GUARD": "OFFICER", "CHANSEY": "MONSTER", "CLIPBOARD": "PAPER", "BRUNETTE_GIRL": "LASS",
          "SILPH_PRESIDENT": "GENTLEMAN", "MIDDLE_AGED_WOMAN": "POKEFAN_F", "MIDDLE_AGED_MAN": "GENTLEMAN",
          "GIRL": "LASS", "WARDEN": "GRAMPS", "SEEL": "MONSTER", "LITTLE_GIRL": "TWIN", "LITTLE_BOY": "YOUNGSTER",
          "JESSIE": "ROCKET_GIRL", "JAMES": "ROCKET", "GIOVANNI": "GIOVANNI_G1", "FOSSIL": "ROCK", "COOK": "CLERK",
          "SNORLAX": "BIG_SNORLAX", "MR_FUJI": "GRAMPS", "BALDING_GUY": "POKEFAN_M", "WAITER": "CLERK",
          "MOM": "MOM", "OLD_AMBER": "ROCK", "BIKE_SHOP_CLERK": "CLERK", "SPIRIT": "GRANNY"}
PAL = {"BIKER": "PAL_NPC_RED", "ROCKET": "0", "COOLTRAINER_F": "PAL_NPC_RED", "BEAUTY": "PAL_NPC_RED",
       "LASS": "PAL_NPC_RED", "SWIMMER": "PAL_NPC_BLUE", "FISHER": "PAL_NPC_BLUE", "HIKER": "PAL_NPC_BROWN"}
MOVE = {("STAY", "DOWN"): "STANDING_DOWN", ("STAY", "UP"): "STANDING_UP", ("STAY", "LEFT"): "STANDING_LEFT",
        ("STAY", "RIGHT"): "STANDING_RIGHT", ("STAY", "NONE"): "STILL", ("WALK", "ANY_DIR"): "WANDER",
        ("WALK", "LEFT_RIGHT"): "WALK_LEFT_RIGHT", ("WALK", "UP_DOWN"): "WALK_UP_DOWN"}
NAMES = "阿明 小傑 阿勇 小華 阿豪 小龍 阿志 小剛 阿翔 小凱 阿成 小偉 阿哲 小賢 阿忠 小宏 阿德 小誠 阿彬 小斌 阿峰 小俊 阿輝 小達".split()
NAMES_F = "小美 小芳 小婷 小雅 小琪 小萍 小玲 小慧 小娟 小雯 小如 小真 小青 小蓉 小晴 小薇".split()
FEMALE = {"LASS", "PICNICKER", "BEAUTY", "COOLTRAINERF", "MEDIUM", "SWIMMERF"}


def tm_maps():
    y = re.findall(r"add_tm (\w+)", (Y / "constants/item_constants.asm").read_text())
    c = re.findall(r"add_tm (\w+)", (ROOT / "constants/item_constants.asm").read_text())
    return {f"TM_{m}": f"TM_{c[i]}" for i, m in enumerate(y) if i < len(c)}, {f"TM_{m}": i + 1 for i, m in enumerate(y)}


def texts(name):
    out = {}
    p = Y / "text" / f"{name}.asm"
    if not p.exists():
        return out
    for m in re.finditer(r"^(_\w+)::\n(.*?)(?=^_\w+::|\Z)", p.read_text(), re.M | re.S):
        out[m.group(1)] = dsl(m.group(2))
    return out


def dsl(body):
    res, cur = [], ""
    for line in body.splitlines():
        m = re.match(r'\s*(text|line|cont|para|next)\s+"(.*)"', line)
        if not m:
            continue
        kind, t = m.groups()
        t = t.replace("#MON", "POKéMON").replace("#", "POKé").rstrip("@")
        if kind == "text" and not res:
            res.append(t)
        elif kind == "para":
            res.append("|" + t)
        else:
            res.append("/" + t)
    return "".join(res)


def main():
    ymap, label, pre, key = sys.argv[1:5]
    dest = dict(a.split("=") for a in sys.argv[5:])
    obj = (Y / "data/maps/objects" / f"{ymap}.asm").read_text()
    scr = (Y / "scripts" / f"{ymap}.asm").read_text() if (Y / "scripts" / f"{ymap}.asm").exists() else ""
    tx = texts(ymap)
    tmc, tmn = tm_maps()
    ptr = dict((c, l) for l, c in re.findall(r"dw_const (\w+),\s*(TEXT_\w+)", scr))
    headers = {h: (int(r), b, e, a) for h, r, b, e, a in re.findall(
        r"(\w+TrainerHeader\d+):\n\s*trainer EVENT_\w+,\s*(\d+),\s*(\w+),\s*(\w+),\s*(\w+)", scr)}

    def far(lbl):
        if not lbl or not re.match(r"\w+$", lbl):
            return "", []
        m = re.search(rf"^{lbl}:\n((?:.*\n)*?)(?=^\w+:|\Z)", scr, re.M)
        body = m.group(1) if m else ""
        fs = re.findall(r"text_far (_\w+)", body)
        return body, [tx.get(f, f) for f in fs]

    lines, objs, flags, era1, consts = [], [], [], [], []
    ti = ii = 0
    used_names = set(re.findall(r"^\w+ \w+ \w+ \d+ (\S+)", (ROOT / "tools-tw/era1_trainers.txt").read_text(), re.M))
    pool = [n for n in NAMES if n not in used_names] + NAMES
    pool_f = [n for n in NAMES_F if n not in used_names] + NAMES_F
    for m in re.finditer(r"^\s*object_event\s+(.*)", obj, re.M):
        a = [x.strip() for x in m.group(1).split(";")[0].split(",")]
        x, y, spr, mv, d, tconst = a[:6]
        ysp = spr.replace("SPRITE_", "")
        csp = "SPRITE_" + SPRITE.get(ysp, ysp)
        mvd = "SPRITEMOVEDATA_" + MOVE.get((mv, d), "STANDING_DOWN")
        pal = PAL.get(ysp, "0")
        tl = ptr.get(tconst, "?")
        if len(a) >= 8 and a[6].startswith("OPP_"):
            ycls = a[6][4:]
            cls = CLASS.get(ycls, ycls)
            data = "".join(p.capitalize() for p in ycls.split("_")) + "Data"
            if ycls == "JR_TRAINER_M": data = "JrTrainerMData"
            if ycls == "JR_TRAINER_F": data = "JrTrainerFData"
            if ycls == "COOLTRAINER_M": data = "CooltrainerMData"
            if ycls == "COOLTRAINER_F": data = "CooltrainerFData"
            body, _ = far(tl)
            h = re.search(r"ld hl, (\w+TrainerHeader\d+)", body)
            rng, b, e, af = headers.get(h.group(1), (3, None, None, None)) if h else (3, None, None, None)
            seen = far(b)[1][0] if b else "?"
            beat = far(e)[1][0] if e else "?"
            after = far(af)[1][0] if af else "?"
            const = f"{cls}_{key}_G1{chr(65 + ti)}"
            flag = f"EVENT_BEAT_{key}_TRAINER_{ti}_G1"
            nm = (pool_f if cls in FEMALE else pool).pop(0)
            era1.append(f"{cls} {const} {data} {a[7]} {nm}")
            flags.append(flag)
            tlab = f"Trainer{pre}{chr(65 + ti)}"
            lines.append(f"TRAINER {tlab} {cls} {const} {flag}: {seen} || {beat} || {after}")
            objs.append(f"\tobject_event {x:>2}, {y:>2}, {csp}, {mvd}, 0, 0, -1, -1, {pal}, OBJECTTYPE_TRAINER, {rng}, {tlab}, -1")
            ti += 1
        elif len(a) == 7:
            item = a[6]
            ci = tmc.get(item, item)
            cm = f" ; Gen 1 TM{tmn[item]:02d} ({item[3:]}) -> Crystal TM{tmn[item]:02d}" if item in tmc else ""
            lab = f"{pre}Item{ii + 1}"
            flag = f"EVENT_{key}_ITEM{ii + 1}_G1"
            flags.append(flag)
            lines.append(f"{lab}:\n\titemball {ci}{cm}\n")
            objs.append(f"\tobject_event {x:>2}, {y:>2}, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, {lab}, {flag}")
            ii += 1
        else:
            body, ts = far(tl)
            nm = pre + re.sub(r"^" + re.escape(ymap), "", tl).replace("Text", "")
            simple = body.strip().startswith("text_far") and len(ts) == 1
            if simple:
                lines.append(f"NPC {nm}Script: {ts[0]}")
            else:
                lines.append(f"; TODO scripted {tl}: " + " ## ".join(ts))
                lines.append(f"NPC {nm}Script: " + (ts[0] if ts else "?"))
            objs.append(f"\tobject_event {x:>2}, {y:>2}, {csp}, {mvd}, 0, 0, -1, -1, {pal}, OBJECTTYPE_SCRIPT, 0, {nm}Script, -1")
    bgs = []
    for m in re.finditer(r"bg_event\s+(.*)", obj):
        x, y, tconst = [v.strip() for v in m.group(1).split(",")][:3]
        tl = ptr.get(tconst, "?")
        body, ts = far(tl)
        nm = pre + re.sub(r"^" + re.escape(ymap), "", tl).replace("Text", "")
        if body.strip().startswith("text_far") and len(ts) == 1:
            lines.append(f"SIGN {nm}: {ts[0]}")
        else:
            lines.append(f"; TODO scripted sign {tl}: " + " ## ".join(ts))
            lines.append(f"SIGN {nm}: " + (ts[0] if ts else "?"))
        bgs.append(f"\tbg_event {x:>2}, {y:>2}, BGEVENT_READ, {nm}")
    warps = []
    for m in re.finditer(r"warp_event\s+(.*)", obj):
        x, y, dc, n = [v.strip() for v in m.group(1).split(",")]
        c = dest.get(dc)
        todo = "" if c else " ; TODO dest"
        warps.append(f"\twarp_event {x:>2}, {y:>2}, {c or dc}, {n}{todo}")
    # leftover texts (scripted / unreferenced)
    used = set()
    out = [f"; {ymap} -> {label}, Gen 1 layout (round 1). DRAFT from gen1_draft_src.py", "\tobject_const_def", "",
           f"{label}_MapScripts:", "\tdef_scene_scripts", "", "\tdef_callbacks", ""]
    out += lines
    out += ["", ";;TEXTS", f"{label}_MapEvents:", "\tdb 0, 0 ; filler", "", "\tdef_warp_events"] + warps
    out += ["", "\tdef_coord_events", "", "\tdef_bg_events"] + bgs + ["", "\tdef_object_events"] + objs
    out.append("\tobject_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU")
    allt = " ".join(out)
    extra = [k for k in tx if k[1:] not in allt and tx[k] not in allt]
    if extra:
        out.insert(1, "; other Yellow texts: " + " ## ".join(f"{k}={tx[k]}" for k in extra))
    (ROOT / "tools-tw/drafts" / f"{label}.src").write_text("\n".join(out) + "\n")
    (ROOT / "tools-tw/drafts" / f"{label}.meta").write_text("FLAGS " + " ".join(flags) + "\n" + "\n".join(era1) + "\n")
    print(label, len(flags), "flags", len(era1), "trainers")


if __name__ == "__main__":
    main()
