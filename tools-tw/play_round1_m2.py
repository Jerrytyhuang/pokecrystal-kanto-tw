#!/usr/bin/env python3
"""Round 1 (Yellow), milestone 2: Cinnabar -> Viridian Gym -> Route 22/23 -> Victory Road ->
Indigo Plateau -> Elite Four -> Champion -> Hall of Fame.  Joypad input only; builds on
play_round1.py (same helpers, same checkpoint dir).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg18_cinnabar_prep", "seg18_to_viridian", "seg19_grind_route23", "seg19_viridian_gym",
            "seg20_route22_rival", "seg20_route23", "seg21_victory_road", "seg22_indigo",
            "seg22_lorelei", "seg22_bruno", "seg22_agatha", "seg22_lance", "seg23_champion"]
if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "--list":
    print(" ".join(SEGMENTS)); sys.exit(0)

import math, os
import play_round1 as r1
import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, interact, enter_door, push_until_map,
                         where, key, mash_text, fight_battle, heal_at_center)
from play_round1 import (take_warp, go_edge, fight_trainer, gym_leader, trainers_now, surf_to, surf_off,
                         start_surf, follower_present, cur_label, ram_refresh, teach_hm, item_id, item_qty)
import m2_ai
import r1_mapinfo

M, A, W16 = s2.M, s2.A, s2._w16
PIKACHU, LAPRAS, SQUIRTLE = 25, 131, 7


# --- party ---------------------------------------------------------------------------

def pcount():
    return M(A("wPartyCount"))


def mon(i):
    b = A("wPartyMon1") + 0x30 * i
    return dict(species=M(b), moves=[M(b + 2 + k) for k in range(4)], pp=[M(b + 0x17 + k) & 0x3f for k in range(4)],
                level=M(b + 0x1f), status=M(b + 0x20), hp=W16(b + 0x22), mhp=W16(b + 0x24),
                atk=W16(b + 0x26), de=W16(b + 0x28), spe=W16(b + 0x2a), spa=W16(b + 0x2c), spd=W16(b + 0x2e))


def slot_of(species):
    return next((i for i in range(pcount()) if mon(i)["species"] == species), None)


def team_str():
    return " ".join(f"{mon(i)['species']}:L{mon(i)['level']} {mon(i)['hp']}/{mon(i)['mhp']}" for i in range(pcount()))


def swap_party(a, b, tag="swap"):
    """Start -> POKeMON -> slot a -> 交換 -> slot b."""
    sp = (mon(a)["species"], mon(b)["species"])
    p1.settle(20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.menu_select("寶可夢"), "start menu: party")
    p1.settle(40)
    need(s2.menu_cursor_to(a + 1), f"{tag}: cursor on slot {a + 1}")
    v.tap("a", 4, 30); p1.settle(20)
    need(p1.menu_select("交換"), f"{tag}: 交換")
    p1.settle(20)
    need(s2.menu_cursor_to(b + 1), f"{tag}: cursor on slot {b + 1}")
    v.tap("a", 4, 40); p1.settle(30)
    for _ in range(12):
        v.tap("b", 4, 16)
        if p1.script_idle() and "關閉" not in "".join(p1.screen_text()):
            break
    p1.settle(20)
    need((mon(a)["species"], mon(b)["species"]) == sp[::-1], f"{tag}: slots {a + 1}/{b + 1} swapped ({team_str()})")
    log(f"{tag}: party now {team_str()}")


ITEM = {n: m2_ai._consts("constants/item_constants.asm")[n] for n in
        ("FULL_RESTORE", "MAX_POTION", "HYPER_POTION", "SUPER_POTION", "POTION", "REVIVE", "MAX_REVIVE",
         "FULL_HEAL", "ULTRA_BALL", "ETHER", "MAX_ETHER", "ELIXER", "MAX_ELIXER", "RARE_CANDY")}


def bag_items():
    return dict(p1.bag_pocket(v.addr("wNumItems")))


def use_item_on(item, slot, tag="item"):
    """Start -> Pack -> Items pocket -> item -> USE -> party slot (outside battle)."""
    before = mon(slot)["hp"]
    p1.settle(20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.menu_select("背包"), "start menu: pack")
    p1.settle(30)
    s2._bag_cursor_to_item(item, f"item {item:#x}")
    v.tap("a", 4, 30); p1.settle(10)
    need(p1.menu_select("使用"), "bag: use")
    p1.settle(40)
    s2.menu_cursor_to(slot + 1)
    v.tap("a", 4, 60)
    for _ in range(30):
        v.tap("a", 3, 12)
        if mon(slot)["hp"] > before:
            break
    words = ("道具", "重要", "背包", "使用", "取消", "寶可夢", "圖鑑", "設定", "回復")
    clean = 0
    for k in range(40):
        v.tap("b", 4, 16)
        txt = "".join(p1.screen_text())
        clean = clean + 1 if (p1.script_idle() and not any(w in txt for w in words)) else 0
        if k >= 3 and clean >= 2:
            break
    p1.settle(20)
    log(f"{tag}: item {item:#x} on slot {slot + 1}: HP {before} -> {mon(slot)['hp']}/{mon(slot)['mhp']}")
    need(mon(slot)["hp"] > before, f"{tag}: item {item:#x} restored slot {slot + 1}")


def buy_many(clerk_xy, wants):
    """One BUY session: [(list index, qty, ITEM name)] -> checks the bag counts."""
    before = {n: bag_items().get(ITEM[n], 0) for _, _, n in wants}
    m0 = s2.money()
    x, y = clerk_xy
    for dx, dy, face in ((2, 0, "left"), (1, 0, "left"), (0, 1, "up")):
        if v.walk_to(x + dx, y + dy, timeout_repath=6) and where()[1:] == (x + dx, y + dy):
            v.hold(face, 3); v.tick(8)
            break
    v.tap("a", 4, 30)
    for _ in range(40):
        if "買" in "".join(p1.screen_text()) and p1.cursor_row()[0] is not None:
            break
        v.tap("a", 3, 12)
    need(p1.menu_select("買"), "mart: BUY")
    p1.settle(20)
    sel = lambda: M(A("wMenuCursorY")) + M(A("wMenuScrollPosition"))
    for idx, qty, name in wants:
        same = 0
        for _ in range(30):
            a = sel(); v.tap("up", 4, 14); p1.settle(4)
            same = same + 1 if sel() == a else 0
            if same >= 3:
                break
        top = sel()
        for _ in range(idx * 3 + 6):
            if sel() - top >= idx:
                break
            v.tap("down", 4, 14); p1.settle(4)
        need(sel() - top == idx, f"mart: cursor on {name}")
        v.tap("a", 4, 30); p1.settle(10)
        for _ in range(3 * qty + 10):
            if f"×{qty:02d}" in "".join(p1.screen_text()):
                break
            v.tap("up", 4, 14); p1.settle(3)
        need(f"×{qty:02d}" in "".join(p1.screen_text()), f"mart: quantity {qty} for {name}")
        v.tap("a", 4, 30)
        for _ in range(40):
            if v.yes_no_visible():
                v.tap("a", 4, 30); break
            v.tap("a", 3, 12)
        for _ in range(40):          # "thank you" text: back to the item list
            p1.settle(5)
            txt = "".join(p1.screen_text())
            if "▶" in txt and "要買幾個" not in txt and not v.yes_no_visible() and "謝謝" not in txt:
                break
            if "要買幾個" in txt:
                break
            v.tap("b", 3, 12)
        got = bag_items().get(ITEM[name], 0) - before[name]
        log(f"mart: bought {got} x {name}")
        need(got == qty, f"mart: {qty} x {name} in the bag (got {got})")
    for _ in range(16):
        v.tap("b", 4, 20)
        if p1.script_idle():
            break
    mash_text(tag="mart exit")
    log(f"mart: money {m0} -> {s2.money()}")


def heal_team(frac=0.6, slots=None, tag="heal"):
    """Revive fainted members and top up the ones under frac from the bag."""
    for i in (slots if slots is not None else range(pcount())):
        m = mon(i)
        if m["hp"] == 0:
            it = next((ITEM[n] for n in ("MAX_REVIVE", "REVIVE") if bag_items().get(ITEM[n])), None)
            if it is None:
                log(f"{tag}: no Revive for slot {i + 1}"); continue
            use_item_on(it, i, tag)
            m = mon(i)
        if m["hp"] < m["mhp"] * frac:
            missing = m["mhp"] - m["hp"]
            order = ("HYPER_POTION", "MAX_POTION", "FULL_RESTORE", "SUPER_POTION", "POTION") if missing <= 200 \
                else ("MAX_POTION", "FULL_RESTORE", "HYPER_POTION", "SUPER_POTION", "POTION")
            it = next((ITEM[n] for n in order if bag_items().get(ITEM[n])), None)
            if it is None:
                log(f"{tag}: no potion for slot {i + 1}"); continue
            use_item_on(it, i, tag)


# --- battle logic (installed into play_slice2.fight_battle) ----------------------------

def _enemy():
    return dict(species=M(A("wEnemyMonSpecies")), level=M(A("wEnemyMonLevel")), hp=W16(A("wEnemyMonHP")),
                mhp=W16(A("wEnemyMonMaxHP")), atk=W16(A("wEnemyMonAttack")), de=W16(A("wEnemyMonDefense")),
                spe=W16(A("wEnemyMonSpeed")), spa=W16(A("wEnemyMonSpclAtk")), spd=W16(A("wEnemyMonSpclDef")),
                types=(M(A("wEnemyMonType1")), M(A("wEnemyMonType2"))),
                moves=[M(A("wEnemyMonMoves") + i) for i in range(4)])


def _battler(i):
    """Stats of party slot i as it would fight (the active one from the battle copy)."""
    m = mon(i)
    m["types"] = m2_ai.SPECIES_TYPES.get(m["species"], (0, 0))
    if i == M(A("wCurBattleMon")):
        m.update(hp=W16(A("wBattleMonHP")), mhp=W16(A("wBattleMonMaxHP")), atk=W16(A("wBattleMonAttack")),
                 de=W16(A("wBattleMonDefense")), spe=W16(A("wBattleMonSpeed")), spa=W16(A("wBattleMonSpclAtk")),
                 spd=W16(A("wBattleMonSpclDef")),
                 moves=[M(A("wBattleMonMoves") + k) for k in range(4)],
                 pp=[M(A("wBattleMonPP") + k) & 0x3f for k in range(4)])
    elif m["species"] == PIKACHU:   # the own Pikachu fights with base-120 stats (battle copy only)
        for k in ("atk", "de", "spe", "spa", "spd"):
            m[k] = int(m[k] * 1.9)
    return m


def matchup(i, e, incoming):
    """(value, my dmg/turn): positive when slot i outlasts the enemy mon."""
    b = _battler(i)
    if b["hp"] == 0:
        return -99, 0
    _, mine = m2_ai.best_move(b["moves"], b["pp"], b["level"], b["atk"], b["spa"], b["types"],
                              e["types"], e["de"], e["spd"])
    _, theirs = m2_ai.best_move(e["moves"], [1] * 4, e["level"], e["atk"], e["spa"], e["types"],
                                b["types"], b["de"], b["spd"])
    hp = b["hp"] - (theirs if incoming else 0)
    if hp <= 0:
        return -50, mine
    tk = math.ceil(e["hp"] / mine) if mine > 0 else 99
    td = math.ceil(hp / theirs) if theirs > 0 else 99
    val = td - tk + (0.5 if b["spe"] > e["spe"] else 0)
    return val, mine


GRIND = {}   # {"trainee": slot, "fighter": slot}: wild battles switch to the fighter at once


def team_wanted(state):
    cur = M(A("wCurBattleMon"))
    if M(A("wBattleMode")) != 2:
        if GRIND and cur == GRIND["trainee"] and not state.get("grind_sw") and mon(GRIND["fighter"])["hp"] > 0:
            state["grind_sw"] = True
            return GRIND["fighter"]
        return None
    e = _enemy()
    k = (e["species"], e["level"], e["mhp"])
    if state.get("switched_for") == k or state.get("tries", 0) > 8:
        return None
    cv, _ = matchup(cur, e, False)
    best = max(((matchup(i, e, True)[0], i) for i in range(pcount()) if i != cur and mon(i)["hp"] > 0),
               default=(-99, None))
    if best[1] is not None and cv < 1 and best[0] > cv + 1.5:
        log(f"  switch: slot {cur + 1} (value {cv}) -> slot {best[1] + 1} (value {best[0]}) vs species {e['species']}")
        state["switched_for"] = k
        return best[1]
    return None


def team_choose_move(brock=False, state={}):
    b = _battler(M(A("wCurBattleMon")))
    e = _enemy()
    i, d = m2_ai.best_move(b["moves"], b["pp"], b["level"], b["atk"], b["spa"], b["types"],
                           e["types"], e["de"], e["spd"], disabled=M(A("wDisabledMove")))
    if i is None:
        i = next((k for k in range(4) if b["moves"][k] and b["pp"][k]), 0)
    return i


def faint_pick():
    e = _enemy()
    alive = [i for i in range(pcount()) if mon(i)["hp"] > 0]
    if not alive:
        return None
    if M(A("wBattleMode")) != 2 and GRIND and mon(GRIND["fighter"])["hp"] > 0:
        return GRIND["fighter"]
    return max(alive, key=lambda i: matchup(i, e, True)[0])


def team_mode(on=True):
    s2.TEAM_MODE[0] = on
    if on:
        s2.choose_move = team_choose_move
        s2.wanted_battler = team_wanted
        s2.FAINT_PICK[0] = faint_pick


team_mode(True)


# --- segment 18: Cinnabar shopping, HMs, Lapras leads; Route 21 -> Pallet -> Viridian ----

def leave_building(dest, xs=(2, 3, 4, 5, 16, 17)):
    _, x, y = where()
    for wx, wy, d, _n in r1_mapinfo.warps(cur_label()):
        if d == dest and v.walk_to(wx, wy - 1, timeout_repath=6) and where()[1:] == (wx, wy - 1):
            break
    need(push_until_map("down", dest, tries=4), f"leave to {dest}, at {where()}")
    v.tick(40)


def seg18_cinnabar_prep():
    load("s53_blaine")
    mash_text(tag="blaine after")
    leave_building("CINNABAR_ISLAND")
    enter_door(15, 11, "CINNABAR_MART_G1")
    buy_many((1, 3), [(2, 25, "HYPER_POTION"), (6, 15, "REVIVE"), (5, 5, "FULL_HEAL")])
    leave_building("CINNABAR_ISLAND")
    lap = slot_of(LAPRAS)
    need(lap is not None, f"Lapras in the party ({team_str()})")
    teach_hm("衝浪", 57, lap, "teach_surf_lapras")
    sq = slot_of(SQUIRTLE)
    need(sq is not None, f"Squirtle in the party ({team_str()})")
    teach_hm("怪力", 70, sq, "teach_strength")         # STRENGTH = $46
    if slot_of(PIKACHU) == 0:
        swap_party(0, lap, "lapras leads")
    enter_door(11, 11, "CINNABAR_POKECENTER_1F")
    heal_at_center("CINNABAR_POKECENTER_1F", "CINNABAR_ISLAND")
    v.shot("r1m2_cinnabar_prep")
    save("s54_cinnabar_prep")


def seg18_to_viridian():
    """Surf north from Cinnabar up Route 21 to Pallet, walk Route 1 to Viridian, heal."""
    load("s54_cinnabar_prep")
    leave_building("CINNABAR_ISLAND")
    start_surf((4, 4), "left", "surf_cinnabar")
    surf_off("N", 2, "ROUTE_21", tag="cinnabar north")
    surf_to(2, 14, tag="route21 west")
    surf_to(5, 13, tag="route21 channel")
    surf_off("N", 5, "PALLET_TOWN", tag="route21 north")
    k = where()[0]
    g = v.map_grid(k)
    for _ in range(12):
        _, x, y = where()
        if s2.M(v.addr("wPlayerState")) == 0:
            break
        v.step_dir(0, -1)
        mash_text(max_frames=200, tag="landing")
    need(s2.M(v.addr("wPlayerState")) == 0, f"walking again in Pallet, at {where()}")
    follower_present("pallet (after surfing)")
    go_edge("N", "ROUTE_1")
    go_edge("N", "VIRIDIAN_CITY")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
    v.shot("r1m2_viridian")
    save("s55_viridian")



# --- segment 19: Route 22 gate -> Route 23 (south of the Earth Badge row): Lapras trains ----

def viridian_to_route23():
    go_edge("W", "ROUTE_22")
    take_warp(13, 5, "ROUTE_22_GATE_G1")
    for x in (4, 5):
        if v.walk_to(x, 1, timeout_repath=8) and where()[1:] == (x, 1):
            break
    mash_text(tag="route22 gate")
    need(where()[2] <= 2, f"past the Boulder Badge check, at {where()}")
    need(push_until_map("up", "ROUTE_23_G1", tries=4), f"onto Route 23, at {where()}")
    v.tick(40)
    follower_present("route 23")


def route23_to_viridian():
    if where()[2] < 104:
        route23_upper_to_gate()
    walk_robust(7, 138, "route23 to gate")
    need(push_until_map("down", "ROUTE_22_GATE_G1", tries=4), f"into the gate, at {where()}")
    v.tick(30)
    for x in (4, 5):
        if v.walk_to(x, 6, timeout_repath=8) and where()[1:] == (x, 6):
            break
    need(push_until_map("down", "ROUTE_22", tries=4), f"onto Route 22, at {where()}")
    v.tick(30)
    go_edge("E", "VIRIDIAN_CITY")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")


def walk_robust(x, y, tag, tries=10):
    """walk_to that survives badge-check texts and battles on the way."""
    for _ in range(tries):
        if where()[1:] == (x, y):
            return True
        v.walk_to(x, y, timeout_repath=8)
        if v.in_battle():
            fight_battle()
        mash_text(max_frames=300, tag=tag)
    need(where()[1:] == (x, y), f"{tag}: reach {(x, y)}, at {where()}")
    return True


def land_from_water(dy, tag):
    for _ in range(6):
        if s2.M(v.addr("wPlayerState")) == 0:
            break
        v.step_dir(0, dy)
        mash_text(max_frames=200, tag=tag)
    need(s2.M(v.addr("wPlayerState")) == 0, f"{tag}: on land again, at {where()}")
    v.tick(20)
    follower_present(tag)


def route23_to_upper_land():
    """Gate -> walk up to the water (rows 136 / 119 / 105 checks) -> surf (rows 96 / 85) -> land at row 71."""
    walk_robust(12, 104, "route23 south")
    start_surf((12, 104), "up", "surf_route23")
    surf_to(12, 72, tag="route23 water")
    mash_text(max_frames=300, tag="route23 water")
    land_from_water(-1, "route23 north shore")


def route23_upper_to_gate():
    walk_robust(12, 71, "route23 shore")
    start_surf((12, 71), "down", "surf_route23_back")
    surf_to(12, 103, tag="route23 water back")
    land_from_water(1, "route23 south shore")
    for wx in (7, 8):
        if walk_robust(wx, 138, "route23 to gate"):
            break


def grass_spots():
    g = v.map_grid(where()[0])
    seen = r1.reachable_now()
    return sorted((x, y) for (x, y) in seen if g[y][x] == "TALL_GRASS")



def pika_attack_pp():
    p = slot_of(PIKACHU)
    m = mon(p)
    return sum(pp for mv, pp in zip(m["moves"], m["pp"]) if mv in (85, 87, 21, 84, 98))


def seg19_grind_route23():
    """Lapras leads in Route 23's grass (Nidorino / Nidorina / Mankey L36-44) and switches to
    Pikachu at once; both share the EXP.  Back to the Viridian Pokecenter when Pikachu runs low."""
    load("s55_viridian")
    target = int(os.environ.get("KTW_LAPRAS_LV", "42"))
    lap = slot_of(LAPRAS)
    GRIND.update(trainee=lap, fighter=slot_of(PIKACHU))
    viridian_to_route23()
    route23_to_upper_land()
    t0 = pb.frame_count
    trips = 0
    spots = [(14, 68), (19, 68), (19, 69), (14, 69)]
    i = 0
    while mon(lap)["level"] < target:
        need(pb.frame_count - t0 < 6_000_000, f"grind timeout, Lapras L{mon(lap)['level']}")
        pk = mon(slot_of(PIKACHU))
        if pika_attack_pp() < 8 or pk["hp"] == 0:
            trips += 1
            log(f"grind: back to Viridian (trip {trips}), {team_str()}")
            route23_to_viridian()
            viridian_to_route23()
            route23_to_upper_land()
            continue
        if pk["hp"] < pk["mhp"] * 0.5 or mon(lap)["hp"] == 0:
            heal_team(0.5, slots=[lap, slot_of(PIKACHU)], tag="grind heal")
        x, y = spots[i % len(spots)]
        i += 1
        v.walk_to(x, y, timeout_repath=4)
        if v.in_battle():
            fight_battle()
        mash_text(max_frames=200, tag="grind")
        if i % 20 == 0:
            log(f"grind: {team_str()} after {STATS['battles']} battles, frame {pb.frame_count - t0}")
    GRIND.clear()
    log(f"grind done: {team_str()} moves {mon(lap)['moves']}")
    route23_to_viridian()
    v.shot("r1m2_grind_done")
    save("s56_grind")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
