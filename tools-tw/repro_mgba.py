#!/usr/bin/env python3
"""Joypad-only repros for the two mGBA reports (run with KTW_EMU=mgba; set
KTW_ROM to test an older build).

  repro_intro        power-on -> player name menu; screenshots every new
                     clock/intro textbox and reports stray Latin tiles.
  repro_route1_left  from s2_pallet: walk up Pallet's LEFT exit column into
                     Route 1; logs Oak's and the player's tiles each step,
                     screenshots, and checks the scene reaches Oak's lab.
  repro_first_battle from s4_pallet_follower: walk into Route 1 grass with
                     Pikachu until the first wild battle; screenshots the
                     battle start and checks it ends normally.
"""
import os, sys
import play_slice1 as p1
v, pb = p1.v, p1.pb
M = lambda a: pb.memory[a]

def objects():
    base, step = v.addr("wPlayerStruct"), v.addr("wObject1Struct") - v.addr("wPlayerStruct")
    out = []
    for i in range(13):
        b = base + i * step
        if M(b):
            out.append((i, M(b), M(b + 0x10), M(b + 0x11)))  # idx, sprite, map x, map y
    return out

def repro_intro():
    seen, n = set(), 0
    def grab():
        nonlocal n
        if v.tile_at(0, 12) != 0x79:
            return
        key = tuple(pb.memory[v.addr("wTilemap") + 240 + i] for i in range(120))
        if key in seen:
            return
        seen.add(key)
        o = p1.orphans()
        v.shot(f"intro_{n:02d}")
        print(f"  intro_{n:02d}: stray Latin tiles={len(o)} text={[r.strip() for r in p1.screen_text()[-6:] if r.strip()]}", flush=True)
        n += 1
    for i in range(80):
        pb.button("start", 4); v.tick(8)
        pb.button("a", 4); v.tick(12); grab()
    for i in range(400):
        if v.name_menu_visible():
            break
        grab()
        pb.button("a", 4); v.tick(22)
    v.tick(60); v.shot(f"intro_{n:02d}_name_menu")
    print("  reached name menu:", v.name_menu_visible(), flush=True)
    if v.name_menu_visible():
        p1.save("s0_name_menu")

def repro_route1_left():
    p1.load("s2_pallet")
    if not v.walk_to(8, 0):
        v.fail("pallet north exit, left column")
    pb.button("up", 40); v.tick(40)
    print("  entered Route 1 at", v.loc(), flush=True)
    last, k = None, 0
    for i in range(int(os.environ.get("KTW_STEPS", "160"))):
        objs = objects()
        oak = [o for o in objs if o[1] == 5]  # SPRITE_OAK
        st = (oak[0][2:] if oak else None, objs[0][2:])
        if st != last or i % 20 == 0:
            print(f"  t={i:3d} player(map x,y)={objs[0][2:]} oak={oak[0][2:] if oak else '-'} loc={v.loc()}", flush=True)
            if k < 8:
                v.shot(f"route1_left_{k}"); k += 1
            last = st
        if v.loc()[:2] == (v.GROUP_PALLET, v.MAP_OAKS_LAB):
            print("  RESULT: scene finished, warped to Oak's lab", flush=True); v.shot("route1_left_lab"); return
        for b in os.environ.get("KTW_PRESS", "a").split("+"):
            if b != "none":
                pb.button(b, 3)
        v.tick(20)
    v.shot("route1_left_stuck")
    print("  RESULT: still on Route 1 after 160 A presses (hang)", v.loc(), "PC=%04x" % pb.register_file.PC, flush=True)

def repro_first_battle():
    p1.load("s4_pallet_follower")
    if not v.walk_off("N", prefer_x=int(os.environ.get("KTW_PREFER_X", "11"))):
        v.fail("route 1")
    for i in range(600):
        if v.in_battle():
            break
        pat = os.environ.get("KTW_PATTERN", "ud")
        d = {"u": "up", "d": "down", "l": "left", "r": "right"}[pat[(i // 3) % len(pat)]]
        pb.button(d, 16); v.tick(18)
    else:
        v.fail("no wild battle")
    print("  wild battle at", v.loc(), flush=True)
    for k, f in enumerate((10, 40, 80, 160, 260)):
        v.tick(f - (0 if k == 0 else (10, 40, 80, 160, 260)[k - 1])); v.shot(f"battle_start_{k}")
    import play_slice2 as p2
    p2.fight_battle()
    v.tick(120); v.shot("battle_after")
    print("  RESULT: battle over, back on", v.loc(), "objects", objects()[:3], flush=True)

if __name__ == "__main__":
    globals()[sys.argv[1]]()
