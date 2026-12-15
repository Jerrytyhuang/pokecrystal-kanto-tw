#!/usr/bin/env python3
"""Round 1 (Yellow), milestone 2: Cinnabar -> Viridian Gym -> Route 22/23 -> Victory Road ->
Indigo Plateau -> Elite Four -> Champion -> Hall of Fame.  Joypad input only; builds on
play_round1.py (same helpers, same checkpoint dir).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg18_cinnabar_prep", "seg18_to_viridian", "seg19_grind_route23", "seg19_viridian_gym",
            "seg20_route22_rival", "seg20_route23", "seg21_victory_road", "seg22_indigo",
            "seg22_lorelei", "seg22_bruno", "seg22_agatha", "seg22_lance", "seg23_champion", "seg23_after_hof"]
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
    need(p1.pack_from_start(), "start menu: pack")
    p1.settle(30)
    s2._bag_cursor_to_item(item, f"item {item:#x}")
    ok = False
    for _ in range(3):
        # the A press on the item is sometimes lost while the list redraws (mGBA)
        v.tap("a", 4, 30); p1.settle(10)
        if p1.menu_select("使用", max_moves=4):
            ok = True
            break
    need(ok, "bag: use")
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
        v.tick(12)            # the start menu can redraw a moment after the bag closes (mGBA)
        txt = "".join(p1.screen_text())
        clean = clean + 1 if (p1.script_idle() and not any(w in txt for w in words)) else 0
        if k >= 3 and clean >= 4:
            break
    p1.settle(20)
    need(not any(w in "".join(p1.screen_text()) for w in ("圖鑑", "關閉")), f"{tag}: start menu closed")
    log(f"{tag}: item {item:#x} on slot {slot + 1}: HP {before} -> {mon(slot)['hp']}/{mon(slot)['mhp']}")
    need(mon(slot)["hp"] > before, f"{tag}: item {item:#x} restored slot {slot + 1}")


def buy_many(clerk_xy, wants):
    """One BUY session: [(list index, qty, ITEM name)] -> checks the bag counts."""
    before = {n: bag_items().get(ITEM[n], 0) for _, _, n in wants}
    m0 = s2.money()
    x, y = clerk_xy
    # (0, 2): across a counter (the Indigo lobby clerk)
    for dx, dy, face in ((2, 0, "left"), (1, 0, "left"), (0, 1, "up"), (0, 2, "up")):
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
        need(s2.open_quantity_box(name), f"mart: quantity box for {name}")
        need(sel() - top == idx, f"mart: cursor still on {name}")
        s2.set_quantity(qty)
        need(f"×{qty:02d}" in "".join(p1.screen_text()), f"mart: quantity {qty} for {name}")
        v.tap("a", 4, 30)
        for _ in range(40):
            if v.yes_no_visible():
                s2.confirm_yes(); break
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


CHEAP = ("SUPER_POTION", "POTION")


def heal_team(frac=0.6, slots=None, tag="heal", cheap=False):
    """Revive fainted members and top up the ones under frac from the bag.
    cheap: only (Super) Potions and no Revives, so the Hyper Potions / Revives bought on
    Cinnabar stay for Victory Road (grinding and the gym use the Pokecenter instead)."""
    for i in (slots if slots is not None else range(pcount())):
        if M(A("wPartySpecies") + i) == 0xFD:      # an EGG (round 2): nothing to heal
            continue
        m = mon(i)
        if m["hp"] == 0:
            if cheap:
                continue
            it = next((ITEM[n] for n in ("MAX_REVIVE", "REVIVE") if bag_items().get(ITEM[n])), None)
            if it is None:
                log(f"{tag}: no Revive for slot {i + 1}"); continue
            use_item_on(it, i, tag)
            m = mon(i)
        if m["hp"] < m["mhp"] * frac:
            missing = m["mhp"] - m["hp"]
            order = ("HYPER_POTION", "MAX_POTION", "FULL_RESTORE", "SUPER_POTION", "POTION") if missing <= 200 \
                else ("MAX_POTION", "FULL_RESTORE", "HYPER_POTION", "SUPER_POTION", "POTION")
            if cheap:
                order = CHEAP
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


def battle_item_wanted(state):
    """Trainer battles: a fighter (L40+) under 30% HP gets a Full Restore / Max / Hyper Potion
    from the battle PACK (at most 4 a battle) while the enemy mon still has a third of its HP."""
    if M(A("wBattleMode")) != 2 or state.get("item_fail") or state.get("items_used", 0) >= 4:
        return None
    hp, mhp = W16(A("wBattleMonHP")), W16(A("wBattleMonMaxHP"))
    if hp == 0 or hp * 100 >= mhp * 30 or M(A("wBattleMonLevel")) < 40:
        return None
    e = _enemy()
    if e["hp"] * 3 < e["mhp"]:
        return None
    bag = bag_items()
    return next((ITEM[n] for n in ("FULL_RESTORE", "MAX_POTION", "HYPER_POTION") if bag.get(ITEM[n])), None)


def team_mode(on=True):
    s2.TEAM_MODE[0] = on
    if on:
        s2.choose_move = team_choose_move
        s2.wanted_battler = team_wanted
        s2.FAINT_PICK[0] = faint_pick
        s2.BATTLE_ITEM[0] = battle_item_wanted


team_mode(True)
s2.UNWANTED_MOVES |= {195, 240, 219, 109}   # Lapras: PERISH_SONG, RAIN_DANCE, SAFEGUARD, CONFUSE_RAY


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
            if mon(lap)["hp"] == 0 or not any(bag_items().get(ITEM[n]) for n in CHEAP):
                trips += 1
                log(f"grind: heal at Viridian (trip {trips}), {team_str()}")
                route23_to_viridian()
                viridian_to_route23()
                route23_to_upper_land()
                continue
            heal_team(0.5, slots=[lap, slot_of(PIKACHU)], tag="grind heal", cheap=True)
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



# --- Viridian Gym: spinner floor, eight trainers, Giovanni -------------------------------

import spinner_path

SIDES = ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left"))


def spin_interact(tx, ty, tag="npc", depth=0):
    """interact() for a spinner floor: reach a free side of (tx, ty) riding spinners."""
    for attempt in range(4):
        spin = r1.spinner_setup()
        k, x, y = where()
        g = v.map_grid(k)
        ok = lambda a, b: (a, b) in spin or (0 <= b < len(g) and 0 <= a < len(g[0]) and g[b][a] in v.WALKABLE
                                             and not v.is_warpish(g[b][a]))
        for dx, dy, face in SIDES:
            nb = (tx + dx, ty + dy)
            if nb in spin or not ok(*nb):
                continue
            if nb != (x, y) and not spinner_path.solve(ok, spin, (x, y), nb):
                continue
            r1.spin_walk(*nb, tag)
            if where()[1:] != nb:
                break
            v.hold(face, 3); v.tick(8)
            v.tap("a", 4, 20)
            r = mash_text(tag=tag)
            if r == "yesno":
                s2.handle_yes_no(tag); mash_text(tag=tag)
            return True
        if v.in_battle():
            fight_battle()
        mash_text(max_frames=300, tag=tag)
    log(f"spin_interact {tx},{ty}: no side reachable (at {where()})")
    return False


def spin_exit(dest, xs=(16, 17)):
    for x in xs:
        try:
            r1.spin_walk(x, 16, f"to the exit {x}")
        except SystemExit:
            raise
        if where()[1:] == (x, 16):
            break
    need(push_until_map("down", dest, tries=4), f"leave to {dest}, at {where()}")
    v.tick(40)


def seg19_viridian_gym():
    load("s56_grind")
    enter_door(32, 7, "VIRIDIAN_GYM")
    v.shot("r1m2_viridian_gym")
    r1.spinner_setup()
    orig = r1.interact
    r1.interact = spin_interact
    try:
        ts = r1_mapinfo.trainers("ViridianGymGen1")
        r1.BYSTANDERS[:] = [(c, f) for _, _, c, f in ts]
        def team_ok(frac):
            fighters = [slot_of(LAPRAS), slot_of(PIKACHU)]
            return all(mon(i)["hp"] >= mon(i)["mhp"] * frac for i in fighters)

        def center_trip(tag):
            # out of potions: walk out over the spinners, heal at the Pokecenter, come back
            log(f"{tag}: team low ({team_str()}), healing at the Viridian Pokecenter")
            spin_exit("VIRIDIAN_CITY")
            enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
            heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
            enter_door(32, 7, "VIRIDIAN_GYM")
            r1.spinner_setup()

        for _ in range(3):
            for x, y, const, flag in ts:
                if p1.event_set(flag):
                    continue
                heal_team(0.6, tag="vgym heal", cheap=True)
                if not team_ok(0.5):
                    center_trip("vgym")
                fight_trainer(x, y, const, flag, f"viridian gym {const}")
            if all(p1.event_set(f) for *_, f in ts):
                break
        heal_team(0.95, tag="before giovanni", cheap=True)
        if not team_ok(0.9) or any(mon(i)["hp"] == 0 for i in range(pcount())):
            center_trip("before giovanni")
        gym_leader(2, 1, "GIOVANNI_GYM_G1", "EVENT_BEAT_GIOVANNI_GYM_G1", "giovanni")
    finally:
        r1.interact = orig
    mash_text(tag="giovanni tm")
    need(p1.event_set("EVENT_GOT_TM27_G1"), "TM27 from Giovanni")
    need(p1.event_set("EVENT_GYM_LEADER_JUST_BEATEN_G1"), "Giovanni just beaten")
    v.shot("r1m2_earth_badge")
    # same visit: his farewell (no rematch question), then he leaves the gym
    spin_interact(2, 1, tag="giovanni farewell")
    for _ in range(40):
        mash_text(max_frames=200, tag="giovanni farewell")
        if p1.event_set("EVENT_GIOVANNI_LEFT_GYM_G1"):
            break
    need(p1.event_set("EVENT_GIOVANNI_LEFT_GYM_G1"), "Giovanni left the gym after his farewell")
    v.shot("r1m2_giovanni_left")
    spin_exit("VIRIDIAN_CITY")
    # a later visit: he is back and offers the rematch (declined here)
    enter_door(32, 7, "VIRIDIAN_GYM")
    need(not p1.event_set("EVENT_GIOVANNI_LEFT_GYM_G1"), "Giovanni is back on the next visit")
    s2.FORCE_YESNO[0] = "no"
    asked = {}
    orig_yn = s2.handle_yes_no
    def yn(tag):
        asked["txt"] = "".join(p1.screen_text())
        orig_yn(tag)
    s2.handle_yes_no = yn
    try:
        spin_interact(2, 1, tag="giovanni rematch ask")
    finally:
        s2.handle_yes_no = orig_yn
        s2.FORCE_YESNO[0] = None
    mash_text(tag="giovanni rematch no")
    need("txt" in asked, "Giovanni offers a rematch on a later visit")
    log(f"rematch offered on the later visit: {asked['txt'][-30:]}")
    STATS["giovanni_rematch_offered"] = True
    spin_exit("VIRIDIAN_CITY")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
    save("s57_giovanni")



# --- segment 20: Route 22 rival (2nd), Route 23 badge checks -----------------------------

def rival_variant():
    if not p1.event_set("EVENT_RIVAL_LAB_WON_G1"):
        return "V"
    return "J" if p1.event_set("EVENT_ROUTE22_RIVAL1_WON_G1") else "F"


def seg20_route22_rival():
    load("s57_giovanni")
    go_edge("W", "ROUTE_22")
    heal_team(0.95, tag="before rival")
    const = "RIVAL1_ROUTE22B_G1" + rival_variant()
    def trigger():
        walk_robust(31, 5, "route22 east of the rival")
        v.step_dir(-1, 0)
        v.step_dir(-1, 0)
    r1.scripted_battle(trigger, "EVENT_BEAT_ROUTE22_RIVAL2_G1", const, tag=f"route22 rival 2 ({const})")
    mash_text(tag="rival after")
    v.shot("r1m2_route22_rival")
    STATS["rival_variant"] = rival_variant()
    go_edge("E", "VIRIDIAN_CITY")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
    save("s58_route22_rival")


BADGE_ROWS = [(136, "CASCADE"), (119, "THUNDER"), (105, "RAINBOW"), (96, "SOUL"), (85, "MARSH"), (56, "VOLCANO"),
              (35, "EARTH")]


def seg20_route23():
    """Through the gate and every badge check up Route 23 to Victory Road."""
    load("s58_route22_rival")
    viridian_to_route23()
    route23_to_upper_land()
    walk_robust(4, 32, "route23 to victory road")
    for _, b in BADGE_ROWS:
        need(p1.event_set(f"EVENT_PASSED_{b}BADGE_CHECK_G1"), f"passed the {b.title()} Badge check")
    v.shot("r1m2_route23_top")
    take_warp(4, 31, "VICTORY_ROAD_1F_G1", approach=((0, 1, "up"),))
    v.shot("r1m2_vr1f")
    save("s59_vr1f")


# --- segment 21: Victory Road (Strength boulders onto floor switches) -----------------------

SPRITE_BOULDER = 0x5a
VR_TARGETS = {"VictoryRoad1FGen1": [(17, 13)], "VictoryRoad2FGen1": [(1, 16), (9, 16)],
              "VictoryRoad3FGen1": [(3, 5), (23, 15)]}
D4 = {"up": (0, -1), "down": (0, 1), "left": (-1, 0), "right": (1, 0)}


def boulders():
    out = []
    base = A("wObjectStructs")
    for i in range(1, 13):
        o = base + i * 0x28
        if M(o) == SPRITE_BOULDER:
            out.append((M(o + 0x10) - 4, M(o + 0x11) - 4))
    # boulders outside the loaded window have no object struct: read the map objects
    mo = A("wMapObjects")
    for i in range(1, 16):
        o = mo + i * 16
        if M(o + 1) != SPRITE_BOULDER or M(o) != 0xFF:
            continue
        flag = M(o + 0x0C) | M(o + 0x0D) << 8
        if flag != 0xFFFF and flag < 0x800 and (M(0xDA72 + flag // 8) >> (flag % 8)) & 1:
            continue   # hidden by its event flag
        xy = (M(o + 3) - 4, M(o + 2) - 4)
        if xy not in out:
            out.append(xy)
    return out


def _terrain():
    k = where()[0]
    g = s2._orig_grid(k)
    walk = lambda x, y: 0 <= y < len(g) and 0 <= x < len(g[0]) and g[y][x] in v.WALKABLE and not v.is_warpish(g[y][x])
    others = s2.live_npcs() - set(boulders())
    return walk, others


def plan_push(b, target, all_b):
    """BFS over (player, boulder): fewest moves to put boulder b on target."""
    from collections import deque
    walk, others = _terrain()
    fixed = set(all_b) - {b} | others
    free = lambda x, y: walk(x, y) and (x, y) not in fixed
    start = (where()[1], where()[2], b[0], b[1])
    prev = {start: None}
    q = deque([start])
    while q:
        st = q.popleft()
        px, py, bx, by = st
        if (bx, by) == target:
            out = []
            while prev[st] is not None:
                st, act = prev[st]
                out.append(act)
            return out[::-1]
        for d, (dx, dy) in D4.items():
            nx, ny = px + dx, py + dy
            if (nx, ny) == (bx, by):
                tx, ty = bx + dx, by + dy
                if (tx, ty) == target or free(tx, ty):
                    ns = (px, py, tx, ty)     # Crystal: the boulder moves, the player stays
                    if ns not in prev:
                        prev[ns] = (st, ("push", d, (px, py)))
                        q.append(ns)
            elif free(nx, ny):
                ns = (nx, ny, bx, by)
                if ns not in prev:
                    prev[ns] = (st, ("step", d, (nx, ny)))
                    q.append(ns)
    return None


def strength_on(b, tag):
    """Talk to the boulder: YES to Strength."""
    for dx, dy, face in SIDES:
        nb = (b[0] + dx, b[1] + dy)
        if where()[1:] == nb or (v.walk_to(*nb, timeout_repath=6) and where()[1:] == nb):
            v.hold(face, 3); v.tick(8)
            v.tap("a", 4, 20)
            r = mash_text(tag=tag)
            if r == "yesno":
                s2.handle_yes_no(tag); mash_text(tag=tag)
            return True
    return False


def push_boulder_to(b, target, tag):
    for attempt in range(40):
        bs = boulders()
        if target in bs and b not in bs or b == target:
            return True
        if b not in bs:
            log(f"{tag}: boulder {b} gone (dropped?) boulders {bs}")
            return True
        acts = plan_push(b, target, bs)
        need(acts is not None, f"{tag}: no push plan {b} -> {target} from {where()}")
        # walk to the first push position, then push once and re-plan
        i = next(k for k, a in enumerate(acts) if a[0] == "push")
        pre = acts[i][2]
        if where()[1:] != pre:
            v.walk_to(*pre, timeout_repath=8)
            if v.in_battle():
                fight_battle()
            mash_text(max_frames=200, tag=tag)
            heal_team(0.5, tag=f"{tag} heal")
            if where()[1:] != pre:
                continue
        if not STRENGTH.get(where()[0]):
            strength_on(b, tag)
            STRENGTH[where()[0]] = True
            if where()[1:] != pre:
                continue
        d = acts[i][1]
        v.hold(d, 20); v.tick(24)
        mash_text(max_frames=200, tag=tag)
        nb = (b[0] + D4[d][0], b[1] + D4[d][1])
        bs2 = boulders()
        if nb in bs2 and b not in bs2:
            b = nb
        elif b in bs2:
            log(f"  {tag}: push {d} from {pre} did not move the boulder {b}; Strength again")
            STRENGTH.pop(where()[0], None)
        else:
            b = nb
    v.fail(f"{tag}: boulder not on {target}")


STRENGTH = {}


VR_TARGET_EVENTS = {(17, 13, "VictoryRoad1FGen1"): "EVENT_VR1F_BOULDER_ON_SWITCH_G1",
                    (1, 16, "VictoryRoad2FGen1"): "EVENT_VR2F_BOULDER_ON_SWITCH_1_G1",
                    (9, 16, "VictoryRoad2FGen1"): "EVENT_VR2F_BOULDER_ON_SWITCH_2_G1",
                    (3, 5, "VictoryRoad3FGen1"): "EVENT_VR3F_BOULDER_ON_SWITCH_1_G1",
                    (23, 15, "VictoryRoad3FGen1"): "EVENT_VR3F_BOULDER_DROPPED_G1"}


def vr_target_done(t, label):
    e = VR_TARGET_EVENTS.get((t[0], t[1], label))
    return e is not None and p1.event_set(e)


def vr_reach(goal, label, dest, tag, need_events=()):
    """Fight the trainers in reach, push boulders onto switches / into holes until the goal warp
    is reachable and every event in need_events is set (Yellow's order: 3F hole -> 2F switch 2)."""
    for rnd in range(8):
        ram_refresh()
        heal_team(0.6, tag=f"{tag} heal")
        trainers_now(label)
        ram_refresh()
        heal_team(0.6, tag=f"{tag} heal")
        log(f"{tag}: team {team_str()}")
        k, x, y = where()
        g = v.map_grid(k)
        path = None
        for dx, dy, face in SIDES:
            nb = (goal[0] + dx, goal[1] + dy)
            if 0 <= nb[1] < len(g) and 0 <= nb[0] < len(g[0]) and v.astar(g, (x, y), nb):
                path = (dx, dy, face)
                break
        if path and all(p1.event_set(e) for e in need_events):
            take_warp(goal[0], goal[1], dest, approach=(path,))
            STRENGTH.clear()
            return
        bs = boulders()
        best = None
        for t in VR_TARGETS.get(label, []):
            if t in bs or vr_target_done(t, label):
                continue
            for b in bs:
                if b in VR_TARGETS[label]:
                    continue
                acts = plan_push(b, t, bs)
                if acts is not None and (best is None or len(acts) < len(best[2])):
                    best = (b, t, acts)
        need(best, f"{tag}: goal {goal} unreachable and no boulder can reach a switch (boulders {bs})")
        log(f"{tag}: boulder {best[0]} -> switch {best[1]} ({len(best[2])} moves)")
        push_boulder_to(best[0], best[1], tag)
        v.shot(f"r1m2_{label}_switch_{rnd}")
    v.fail(f"{tag}: {goal} still unreachable")



def seg21_victory_road():
    load("s59_vr1f")
    STRENGTH.clear()
    sq = slot_of(SQUIRTLE)
    need(sq is not None and 70 in mon(sq)["moves"], "Squirtle knows Strength")
    vr_reach((1, 1), "VictoryRoad1FGen1", "VICTORY_ROAD_2F_G1", "vr1f")
    v.shot("r1m2_vr2f")
    save("s60a_vr2f")
    vr_reach((23, 7), "VictoryRoad2FGen1", "VICTORY_ROAD_3F_G1", "vr2f")
    v.shot("r1m2_vr3f")
    save("s60b_vr3f")
    # 3F: boulder on the switch (3,5) and one into the hole (23,15) (it drops to 2F (23,16)),
    # back down to 2F, push that boulder onto switch 2 (9,16), which opens the way to (25,14);
    # up to 3F's east room (27,15) -> (26,8) -> 2F (27,7) -> exit (29,7)
    vr_reach((23, 7), "VictoryRoad3FGen1", "VICTORY_ROAD_2F_G1", "vr3f",
             need_events=("EVENT_VR3F_BOULDER_ON_SWITCH_1_G1", "EVENT_VR3F_BOULDER_DROPPED_G1"))
    save("s60c_vr2f_back")
    vr_reach((25, 14), "VictoryRoad2FGen1", "VICTORY_ROAD_3F_G1", "vr2f east",
             need_events=("EVENT_VR2F_BOULDER_ON_SWITCH_2_G1",))
    vr_reach((26, 8), "VictoryRoad3FGen1", "VICTORY_ROAD_2F_G1", "vr3f east")
    # the exit (29,7) is an edge warp: stand on it and walk right
    ram_refresh()
    trainers_now("VictoryRoad2FGen1")
    walk_robust(29, 7, "vr2f exit")
    need(push_until_map("right", "ROUTE_23_G1", tries=4), f"vr2f exit onto Route 23, at {where()}")
    v.tick(40)
    v.shot("r1m2_vr_exit")
    go_edge("N", "INDIGO_PLATEAU_G1")
    v.shot("r1m2_indigo_plateau")
    save("s60_vr_done")


# --- segment 22: Indigo Plateau lobby, the Elite Four ------------------------------------

def lobby_heal():
    s2.FORCE_YESNO[0] = "yes"
    try:
        interact(3, 7, tag="indigo nurse")
        for _ in range(10):
            r = mash_text(max_frames=600, tag="indigo nurse")
            if r == "yesno":
                s2.FORCE_YESNO[0] = "yes"
                s2.handle_yes_no("indigo nurse")
            else:
                break
    finally:
        s2.FORCE_YESNO[0] = None
    need(all(mon(i)["hp"] == mon(i)["mhp"] for i in range(pcount())), f"healed in the lobby ({team_str()})")


def seg22_indigo():
    load("s60_vr_done")
    enter_door(9, 5, "INDIGO_PLATEAU_LOBBY_G1")
    v.shot("r1m2_indigo_lobby")
    lobby_heal()
    buy_many((11, 7), [(2, 10, "FULL_RESTORE"), (3, 10, "MAX_POTION"), (5, 5, "REVIVE")])
    lobby_heal()
    save("s61_indigo")


E4 = [("LORELEIS_ROOM_G1", "LORELEI_G1", "EVENT_BEAT_LORELEI_G1", "lorelei"),
      ("BRUNOS_ROOM_G1", "BRUNO_G1", "EVENT_BEAT_BRUNO_G1", "bruno"),
      ("AGATHAS_ROOM_G1", "AGATHA_G1", "EVENT_BEAT_AGATHA_G1", "agatha")]


def e4_room(i):
    room, const, flag, tag = E4[i]
    if i == 0:
        take_warp(14, 3, room, approach=((0, 1, "up"), (-1, 0, "right")))
    else:
        for x in (4, 5):
            if v.walk_to(x, 1, timeout_repath=8) and where()[1:] == (x, 1):
                break
        need(push_until_map("up", room, tries=4), f"into {room}, at {where()}")
        v.tick(40)
    v.shot(f"r1m2_{tag}_room")
    v.step_dir(0, -1)            # the entrance coord event walks the player in
    mash_text(tag=f"{tag} entrance")
    v.tick(60)
    heal_team(0.8, tag=f"before {tag}")
    r1.scripted_battle(lambda: interact(5, 2, tag=tag), flag, const, tag=tag)
    mash_text(tag=f"{tag} after")
    need(p1.event_set(flag), f"{tag} beaten")
    v.shot(f"r1m2_{tag}_beaten")
    log(f"{tag}: team {team_str()}")


def seg22_lorelei():
    load("s61_indigo")
    e4_room(0)
    save("s62_lorelei")


def seg22_bruno():
    load("s62_lorelei")
    e4_room(1)
    save("s63_bruno")


def seg22_agatha():
    load("s63_bruno")
    e4_room(2)
    save("s64_agatha")


def seg22_lance():
    load("s64_agatha")
    for x in (4, 5):
        if v.walk_to(x, 1, timeout_repath=8) and where()[1:] == (x, 1):
            break
    need(push_until_map("up", "LANCES_ROOM_G1", tries=4), f"into Lance's room, at {where()}")
    v.tick(40)
    v.shot("r1m2_lance_room")
    heal_team(0.8, tag="before lance")
    ram_refresh()      # the entrance door blocks are set by the map callback
    walk_robust(5, 2, "lance room")
    need(p1.event_set("EVENT_LANCE_DOOR_G1"), "the door locked behind the player")
    def trigger():
        v.step_dir(0, -1)
    r1.scripted_battle(trigger, "EVENT_BEAT_LANCE_G1", "LANCE_G1", tag="lance")
    mash_text(tag="lance after")
    v.shot("r1m2_lance_beaten")
    log(f"lance: team {team_str()}")
    save("s65_lance")


def seg23_champion():
    load("s65_lance")
    heal_team(0.9, tag="before the champion")
    take_warp(5, 0, "CHAMPIONS_ROOM_G1", approach=((0, 1, "up"),))
    v.shot("r1m2_champion_room")
    const = "RIVAL1_CHAMPION_G1" + rival_variant()
    r1.scripted_battle(lambda: v.step_dir(0, -1), "EVENT_BEAT_CHAMPION_G1", const, tag=f"champion ({const})")
    v.shot("r1m2_champion_beaten")
    for _ in range(60):
        if where()[0] == key("HALL_OF_FAME_G1"):
            break
        mash_text(max_frames=400, tag="champion oak")
    need(where()[0] == key("HALL_OF_FAME_G1"), f"warped to the Hall of Fame, at {where()}")
    v.tick(40)
    v.shot("r1m2_hall_of_fame_room")
    v.step_dir(0, -1)
    for _ in range(400):
        # text only while the flag is unset: once Oak's box closes the game fades out and resets
        # (credits), and a frame sampled mid-fade shows stale box tiles that are not on screen
        if p1.event_set("EVENT_KANTO_HALL_OF_FAME_G1"):
            break
        p1.note_dialogue("hall of fame")
        v.tap("a", 3, 12)
    need(p1.event_set("EVENT_KANTO_HALL_OF_FAME_G1"), "Kanto Hall of Fame flag")
    # the Hall of Fame record and the credits run, then the game resets to the title
    shots = 0
    for i in range(400):
        v.tick(120)
        if i % 25 == 0 and shots < 8:
            v.shot(f"r1m2_hof_credits_{shots}"); shots += 1
        if s2.screen_has("繼續") or (v.loc()[0] == 0 and i > 30):
            break
        v.tap("a", 4, 8)
    log(f"after the credits: loc {v.loc()}")
    save("s66_hof")



def seg23_after_hof():
    """Title after the credits -> Continue (the Hall of Fame saved the game) -> Pallet; trainer card."""
    load("s66_hof")
    for i in range(80):
        if s2.screen_has("繼續"):
            break
        pb.button("start", 4); v.tick(30)
    need(s2.screen_has("繼續"), "title -> continue menu after the credits")
    v.tap("a", 4, 60)
    for i in range(300):
        if v.loc()[0] and not s2.textbox_up() and p1.script_idle() and pcount():
            break
        v.tap("a", 4, 20)
    v.tick(120)
    mash_text(tag="continue after hof")
    log(f"continued after the Hall of Fame at {where()}")
    need(where()[0] in (key("PALLET_TOWN"), key("REDS_HOUSE_1F"), key("REDS_HOUSE_2F")),
         f"continue after the Hall of Fame spawns in Pallet Town, at {where()}")
    need(p1.event_set("EVENT_KANTO_HALL_OF_FAME_G1") and not p1.event_set("EVENT_BEAT_ELITE_FOUR"),
         "Kanto Hall of Fame set, Johto's Elite Four flag untouched")
    follower_present("pallet after the hall of fame")
    v.shot("r1m2_pallet_after_hof")
    # trainer card: eight Kanto badges
    v.tap("start", 6, 30); p1.settle(20)
    rows = p1.screen_text()
    bi = next(i for i, r in enumerate(rows) if "背包" in r)
    label = rows[bi + 2].replace("▶", "").strip()     # the player's name: the trainer card
    need(label and p1.menu_select(label), f"start menu: trainer card ({label!r})")
    p1.settle(60)
    v.shot("r1m2_trainer_card")
    v.tap("a", 4, 60); p1.settle(30)
    v.shot("r1m2_trainer_card_badges")
    for _ in range(10):
        v.tap("b", 4, 20)
        if p1.script_idle() and "關閉" not in "".join(p1.screen_text()):
            break
    p1.settle(30)
    badges = bin(M(A("wKantoBadges"))).count("1")
    need(badges == 8, f"eight Kanto badges ({badges})")
    save("s67_pallet_after_hof")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
