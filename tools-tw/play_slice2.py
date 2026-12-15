#!/usr/bin/env python3
"""Slice 2 joypad-only playthrough: Route 2 -> Viridian Forest -> Pewter ->
Brock (+ rematch).  Save states are checkpoints only; no RAM writes.

Usage: play_slice2.py <segment>
"""
from __future__ import annotations
import os, re, sys
sys.argv = [sys.argv[0]] + sys.argv[1:]
import play_slice1 as p1
v = p1.v
pb = p1.pb
save, load, need, settle = p1.save, p1.load, p1.need, p1.settle
screen_text, screen_has, wait_text = p1.screen_text, p1.screen_has, p1.wait_text
note_dialogue, DIALOGUE, ORPHANS = p1.note_dialogue, p1.DIALOGUE, p1.ORPHANS

M = lambda a: v.rd(a)  # WRAMX in bank 1 regardless of the mapped rWBK
A = lambda n: v.addr(n)
# move ids
THUNDERSHOCK, GROWL, TAIL_WHIP, THUNDER_WAVE, QUICK_ATTACK, DOUBLE_TEAM, SLAM, THUNDERBOLT = 84, 45, 39, 86, 98, 104, 21, 85
AGILITY, LIGHT_SCREEN = 97, 113
UNWANTED_MOVES = {AGILITY, LIGHT_SCREEN}
FORGET_ORDER = [GROWL, TAIL_WHIP, THUNDER_WAVE, THUNDERSHOCK, QUICK_ATTACK, DOUBLE_TEAM, SLAM]
FORGET_ORDER += [54, 47, 110, 33, 109]   # 
FORGET_ORDER += [85, 97, 87, 113]   # L10-Surf test: THUNDERBOLT, AGILITY, THUNDER, LIGHT_SCREEN (never forget SURF)   # milestone 2 (Lapras / Squirtle): MIST, SING, WITHDRAW, TACKLE, CONFUSE_RAY
TEAM_MODE = [False]   # milestone 2: whole-party battles; play_round1_m2 sets the hooks below
FAINT_PICK = [None]   # () -> party slot to send in after our battler fainted (None: none left)
GROUND, ROCK, FLYING, GHOST = 4, 5, 2, 8
GRASS, ELECTRIC, DRAGON = 22, 23, 26
STATS = {"battles": 0, "trainer_battles": 0, "learned": [], "levels": []}
LOG = []


def log(msg):
    print("  " + msg, flush=True)
    LOG.append(msg)


def party():
    lv = M(0xdcfe)
    hp = M(0xdd01) * 256 + M(0xdd02)
    mhp = M(0xdd03) * 256 + M(0xdd04)
    moves = [M(0xdce1 + i) for i in range(4)]
    pp = [M(0xdcf6 + i) & 0x3f for i in range(4)]
    return lv, hp, mhp, moves, pp


def money():
    b = [M(0xd84e + i) for i in range(3)]
    return b[0] * 65536 + b[1] * 256 + b[2]


def textbox_up():
    return v.tile_at(0, 12) == 0x79


def move_menu_visible():
    return v.tile_at(4, 8) == 0x79 and v.tile_at(19, 17) == 0x7e


def choose_move(brock=False, state={}):
    moves = [M(A("wBattleMonMoves") + i) for i in range(4)]
    pp = [M(A("wBattleMonPP") + i) & 0x3f for i in range(4)]
    t1, t2 = M(A("wEnemyMonType1")), M(A("wEnemyMonType2"))
    types = {t1, t2}
    disabled = M(A("wDisabledMove"))  # Jigglypuff's Disable: picking it again just prints "被封住了"
    have = {m: i for i, m in enumerate(moves) if m and pp[i] > 0 and m != disabled}
    eva = M(A("wPlayerEvaLevel"))  # 7 = neutral
    if M(A("wEnemySubStatus3")) & 1:  # SUBSTATUS_BIDE: don't feed it damage
        for m in (DOUBLE_TEAM, TAIL_WHIP, GROWL, THUNDER_WAVE):
            if m in have:
                return have[m]
    if (GROUND in types or ROCK in types):
        for m in HELPER_MOVES:
            if m in have:
                return have[m]
        # well over-levelled (Silph rival's Sandslash): just hit; evasion setup only lets
        # Earthquake/Dig land first
        if M(A("wBattleMonLevel")) >= M(A("wEnemyMonLevel")) + 15:
            for m in (SLAM, QUICK_ATTACK):
                if m in have:
                    return have[m]
        if DOUBLE_TEAM in have and eva < 7 + 3:
            return have[DOUBLE_TEAM]
        for m in (SLAM, QUICK_ATTACK):
            if m in have:
                return have[m]
    elif types & {GRASS, ELECTRIC, DRAGON}:      # Electric resisted: Normal moves first
        for m in (SLAM, QUICK_ATTACK, THUNDERBOLT, THUNDERSHOCK):
            if m in have:
                return have[m]
    else:
        # Electric first: Slam / Quick Attack PP is kept for Ground and Rock foes (a long
        # route of trainers used to drain it, leaving only Thunderbolt against Diglett)
        order = (THUNDERBOLT, THUNDERSHOCK, SLAM, QUICK_ATTACK)
        if brock or not (THUNDERBOLT in have or THUNDERSHOCK in have) or FLYING in types or GHOST in types:
            order = (THUNDERBOLT, THUNDERSHOCK, SLAM, QUICK_ATTACK) if (FLYING in types or GHOST in types) else (SLAM, THUNDERSHOCK, QUICK_ATTACK)
        for m in order:
            if m in have:
                return have[m]
    for m in moves:
        if m in have and m not in (GROWL, TAIL_WHIP, THUNDER_WAVE, DOUBLE_TEAM):
            return have[m]
    return next(iter(have.values()), 0)


def menu_cursor_to(idx, max_moves=8):
    """1-based wMenuCursorY -> idx (1-based)."""
    for _ in range(max_moves):
        cy = M(A("wMenuCursorY"))
        if cy == idx:
            return True
        v.tap("down" if cy < idx else "up", 3, 10)
    return M(A("wMenuCursorY")) == idx


FORCE_YESNO = [None]  # "yes"/"no": answer the next question this way (quiz machines)


def handle_yes_no(tag):
    v.tick(16)  # let the YES/NO menu start taking input
    txt = "".join(screen_text())
    if FORCE_YESNO[0]:
        ans = FORCE_YESNO[0]
        FORCE_YESNO[0] = None
        log(f"forced answer {ans} ({tag}): {txt[-40:]}")
        if ans == "yes":
            v.tap("a", 4, 30)
        else:
            v.tap("b", 4, 30)
        return
    if "忘記舊招式" in txt or "最多只能記住" in txt or "要忘記" in txt and "學習" in txt:
        new_move = M(A("wPutativeTMHMMove"))
        if new_move in UNWANTED_MOVES:  # e.g. Agility would push out Quick Attack (Ground foes)
            log(f"learn-move prompt: no, skip move {new_move} ({tag})")
            v.tap("b", 4, 30)  # NO -> "放棄學習…？" -> YES (the 放棄學習 branch below)
            return
        log(f"learn-move prompt: yes ({tag})")
        glyph_screen_check(f"s2_learn_ask_{len(STATS['learned'])}", shot=len(STATS["learned"]) < 4)
        v.tap("a", 4, 30)  # YES is the default
        # "要忘記哪個招式？" then a move list
        for _ in range(60):
            if "哪個招式" in "".join(screen_text()):
                break
            v.tap("a", 3, 10)
        settle(30)
        slot = M(A("wCurPartyMon")) if TEAM_MODE[0] else 0   # the mon that is learning
        moves = [M(A("wPartyMon1") + 0x30 * slot + 2 + i) for i in range(4)]
        victim = next(m for m in FORGET_ORDER if m in moves)
        idx = moves.index(victim) + 1
        menu_cursor_to(idx)
        glyph_screen_check(f"s2_forget_{len(STATS['learned'])}", ("招式",), cut_ok=True)
        v.tap("a", 4, 40)
        for _ in range(20):         # "1、2…噗！" -> the old move is gone, the new one learned
            if not v.yes_no_visible() and "哪個招式" not in "".join(screen_text()):
                break
            v.tick(6)
        v.tick(20)
        glyph_screen_check(f"s2_learned_{len(STATS['learned'])}", shot=len(STATS["learned"]) < 4)
        STATS["learned"].append((party()[0], victim))
        log(f"  forgot move {victim} (slot {idx})")
        return
    if "派出下一隻" in txt:
        log(f"use next mon: yes ({tag})")
        v.tap("a", 4, 30)
        return
    if "使用居合斬" in txt or "要收下" in txt or "要衝浪" in txt or "使用怪力" in txt:
        log(f"field move / gift prompt: yes ({tag})")
        v.tap("a", 4, 30)
        return
    if "放棄學習" in txt:
        v.tap("a", 4, 30)
        return
    if "要換" in txt:
        log("switch prompt: no")
        v.tap("b", 4, 30)
        return
    v.shot("s2_unknown_yesno")
    log(f"unknown yes/no: {txt[-60:]}")
    v.tap("b", 4, 30)


class Fainted(Exception):
    pass

ALLOW_LOSS = False


EXP_SEEN = {"n": 0}


def exp_text_check():
    """The post-battle EXP lines must not 'float': the number line starts flush left
    (not half a cell in, as when an odd digit count was padded on the left), every
    cell of the text box keeps palette 7, and the settled box text does not change
    between frames (jitter / half-drawn glyphs)."""
    rows = p1.screen_text()
    r = next((r for r in rows[-6:] if "經驗值" in r), None)
    if r is None:
        return
    EXP_SEEN["n"] += 1
    if len(r) > 1 and r[1] == " " and r.strip().startswith(("□", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9")):
        v.shot("fail_exp_indent")
        v.fail(f"EXP number line is not flush left (floating text): {r!r}")
    ab = v.addr("wAttrmap")
    pals = {pb.memory[ab + i] & 7 for i in range(12 * 20, 18 * 20)}
    if pals != {7}:
        v.shot("fail_exp_pal")
        v.fail(f"text box palettes during EXP text: {pals}")
    t0, m0 = p1.screen_text()[-6:], p1.alt_mode()
    v.tick(3)
    t1, m1 = p1.screen_text()[-6:], p1.alt_mode()
    if m0 != m1:   # the alt ring was switched on/off in between: bank-1 cells decode differently
        v.tick(3)
        t1 = p1.screen_text()[-6:]
        if p1.alt_mode() != m0:
            return
    norm = lambda t: [x.replace("▼", " ") for x in t]
    if norm(t0) != norm(t1) and "經驗值！" in "".join(t0) and "經驗值！" in "".join(t1):
        # a one-off blink (cells briefly decoded as bank-1 tiles) that settles back is logged
        # as a known gap; text that stays changed or keeps changing fails
        t2 = None
        v.tick(6)
        t2 = p1.screen_text()[-6:]
        if "經驗值！" not in "".join(t2):
            # the box was being cleared for the next message (e.g. the EXP Share line for the
            # second mon prints right after): a text advance, not jitter
            log(f"  exp text advanced to the next message: {t2}")
            return
        if norm(t2) == norm(t0):
            STATS["exp_blinks"] = STATS.get("exp_blinks", 0) + 1
            log(f"  KNOWN GAP exp text blink (settled again): {t1}")
            if STATS["exp_blinks"] <= 3:
                v.shot(f"gap_exp_blink_{STATS['exp_blinks']}")
            return
        v.shot("fail_exp_jitter")
        v.fail(f"EXP text changed between settled frames: {t0} vs {t1} (alt ring {m0}->{m1})")
    # only the text box (rows 12-17): the status box at mid-screen uses HUD tiles
    # the orphan detector does not treat as glyphs (e.g. the HP bar next to 皮皮).
    box_orphans = [o for o in p1.orphans() if o[1] >= 12]
    box_clipped = [c for c in p1.clipped() if c[1] >= 12]
    if box_orphans or box_clipped:
        v.shot("fail_exp_stray")
        v.fail(f"stray/clipped tiles during EXP text: {box_orphans[:4]} {box_clipped[:4]}")


def _w16(a):
    return M(a) * 256 + M(a + 1)


def pika_stat(base, dv, sexp, lv, hp=False):
    r = 0
    while r < 255 and r * r < sexp:
        r += 1
    v_ = ((base + dv) * 2 + r // 4) * lv // 100
    return v_ + (lv + 10 if hp else 5)


def pika_power_check():
    """In battle: the player's own Pikachu fights with base 120 stats (battle copy only),
    while its party struct keeps standard Pikachu stats.  Checked once per battle."""
    if STATS.get("pika_checked") == STATS["battles"]:
        return
    STATS["pika_checked"] = STATS["battles"]
    if M(A("wBattleMonSpecies")) != 0x19 or M(A("wCurBattleMon")) != 0:
        return
    pm = A("wPartyMon1")
    d0, d1 = M(pm + 21), M(pm + 22)
    atk, de, spd, spc = d0 >> 4, d0 & 15, d1 >> 4, d1 & 15
    hpdv = ((atk & 1) << 3) | ((de & 1) << 2) | ((spd & 1) << 1) | (spc & 1)
    sx = [_w16(pm + 11 + 2 * k) for k in range(5)]
    lv = M(A("wBattleMonLevel"))
    want = [pika_stat(120, hpdv, sx[0], lv, True), pika_stat(120, atk, sx[1], lv), pika_stat(120, de, sx[2], lv),
            pika_stat(120, spd, sx[3], lv), pika_stat(120, spc, sx[4], lv), pika_stat(120, spc, sx[4], lv)]
    bm = A("wBattleMonMaxHP")
    got = [_w16(bm + 2 * k) for k in range(6)]
    party_max = _w16(pm + 0x24)
    # Crystal only recomputes party stats on level-up (or box/PC), so the stored max HP may
    # lag the current stat exp: it must lie in the standard base-35 range for this level.
    std_lo = pika_stat(35, hpdv, 0, M(pm + 31), True)
    std_max = pika_stat(35, hpdv, sx[0], M(pm + 31), True)
    bhp, php = _w16(A("wBattleMonHP")), _w16(pm + 0x22)
    st = M(A("wBattleMonStatus"))
    if st & (1 << 6):  # paralysis quarters Speed (Crystal ApplyPrzEffectOnSpeed)
        want[3] = max(1, want[3] // 4)
    if st & (1 << 4):  # burn halves Attack
        want[1] = max(1, want[1] // 2)
    if got != want:
        v.fail(f"own Pikachu battle stats {got} != base-120 stats {want}")
    if not std_lo <= party_max <= std_max:
        v.fail(f"own Pikachu party max HP {party_max} is not a standard value ({std_lo}..{std_max})")
    if php and not (bhp >= 1 and abs(bhp * party_max - php * got[0]) <= got[0] + party_max):
        v.fail(f"own Pikachu HP not scaled: battle {bhp}/{got[0]} party {php}/{party_max}")
    STATS["pika_power_checks"] = STATS.get("pika_power_checks", 0) + 1
    log(f"  pikachu power: battle stats {got} (party max HP {party_max}, HP {php} -> {bhp})")


# --- type helper: a party member with a Water/Grass move takes Rock/Ground foes in trainer battles
TYPE_HELPER = [False]           # set by the segments that need it (Route 9, Rock Tunnel, Route 10)
HELPER_MOVES = (22, 75, 145, 55, 61)   # VINE_WHIP, RAZOR_LEAF, BUBBLE, WATER_GUN, BUBBLEBEAM


def _slot_hp(i):
    b = A("wPartyMon1") + 0x30 * i
    return _w16(b + 0x22), _w16(b + 0x24)


def helper_slot():
    n = M(A("wPartyCount"))
    best = None
    for i in range(1, n):
        b = A("wPartyMon1") + 0x30 * i
        mv = [M(b + 2 + k) for k in range(4)]
        pp = [M(b + 0x17 + k) & 0x3f for k in range(4)]
        if not any(m in HELPER_MOVES and pp[k] > 0 for k, m in enumerate(mv)):
            continue
        hp, mhp = _slot_hp(i)
        if mhp and hp * 100 >= mhp * 35 and (best is None or M(b + 0x1f) > best[1]):
            best = (i, M(b + 0x1f))
    return None if best is None else best[0]


def wanted_battler(state):
    """Party slot that should be fighting now, or None to keep the current one."""
    if not TYPE_HELPER[0] or M(A("wBattleMode")) != 2:
        return None
    t = {M(A("wEnemyMonType1")), M(A("wEnemyMonType2"))}
    cur = M(A("wCurBattleMon"))
    key = (M(A("wEnemyMonSpecies")), M(A("wEnemyMonLevel")), state.get("enemy_n", 0))
    if state.get("gave_up") == key:
        return None
    if t & {GROUND, ROCK}:
        h = helper_slot()
        want = h if h is not None else 0
    else:
        want = 0
    if want == cur or _slot_hp(want)[0] == 0:
        return None
    return want


BATTLE_ITEM = [None]   # hook: state -> item id to use on the active mon from the battle PACK, or None


def battle_use_item(item, state):
    """Battle menu -> PACK -> items pocket -> item -> USE -> the active mon."""
    state["items_used"] = state.get("items_used", 0) + 1
    cur = M(A("wCurBattleMon"))
    hp0 = _w16(A("wBattleMonHP"))
    ok = False
    opened = False
    # the menu can be drawn before its cursor variables are live (e.g. just after a switch),
    # and a dropped A leaves the menu up: open the PACK until the battle menu is gone
    for attempt in range(4):
        for _ in range(30):
            if p1.battle_menu_visible():
                break
            v.tap("b", 3, 16)
        v.tick(20)
        for _ in range(8):
            cy, cx = M(A("wMenuCursorY")), M(A("wMenuCursorX"))
            if (cy, cx) == (2, 1):
                break
            if cy != 2:
                v.tap("down", 4, 12)
            else:
                v.tap("left", 4, 12)
        v.tap("a", 4, 30)
        p1.settle(40)
        v.tick(20)
        if not p1.battle_menu_visible() and M(A("wCurPocket")) <= 4:
            opened = True
            break
        log(f"  battle item: PACK did not open (attempt {attempt + 1})")
    if opened:
        try:
            _bag_cursor_to_item(item, f"item {item:#x}", fatal=False)
            for _ in range(3):
                v.tap("a", 4, 30); p1.settle(10)
                if p1.menu_select("使用", max_moves=4):
                    ok = True
                    break
        except SystemExit:
            raise
        except _BagMiss as e:
            log(f"  battle item: {e}")
    if ok:
        p1.settle(40)
        menu_cursor_to(cur + 1)
        v.tap("a", 4, 40)
        for _ in range(40):
            if _w16(A("wBattleMonHP")) > hp0 or not v.in_battle():
                break
            v.tap("a", 3, 12)
    healed = _w16(A("wBattleMonHP"))
    log(f"  battle item {item:#x} on slot {cur + 1}: HP {hp0} -> {healed} ({'ok' if healed > hp0 else 'FAILED'})")
    if healed <= hp0:
        state["item_fail"] = True
        for _ in range(10):
            if p1.battle_menu_visible() or not v.in_battle():
                break
            v.tap("b", 3, 16)
    else:
        STATS["battle_items"] = STATS.get("battle_items", 0) + 1


def switch_to(slot, state):
    """Battle menu -> PKMN -> party slot -> SWITCH."""
    key = (M(A("wEnemyMonSpecies")), M(A("wEnemyMonLevel")), state.get("enemy_n", 0))
    state["tries"] = state.get("tries", 0) + 1
    if state["tries"] > 8:
        state["gave_up"] = key
        return
    cur0 = M(A("wCurBattleMon"))
    for _ in range(6):
        cy, cx = M(A("wMenuCursorY")), M(A("wMenuCursorX"))
        if (cy, cx) == (1, 2):
            break
        if cy != 1:
            v.tap("up", 3, 8)
        else:
            v.tap("left" if cx > 2 else "right", 3, 8)
    v.tap("a", 3, 30)
    for _ in range(40):
        if screen_has("哪一隻") or screen_has("哪隻"):
            break
        v.tick(4)
    v.tick(20)
    menu_cursor_to(slot + 1)
    v.tap("a", 3, 30)
    v.tick(20)
    v.tap("a", 3, 30)                      # SWITCH (first entry of the submenu)
    for _ in range(200):
        if M(A("wCurBattleMon")) == slot or p1.battle_menu_visible() or move_menu_visible():
            break
        v.tick(4)
    if M(A("wCurBattleMon")) == slot:
        log(f"  switched to party slot {slot + 1} vs enemy {key[0]}")
    else:
        log(f"  switch to slot {slot + 1} failed (still slot {cur0 + 1}); fighting on")
        state["gave_up"] = key
        for _ in range(8):
            if p1.battle_menu_visible():
                break
            v.tap("b", 3, 12)


def low_attack_pp(limit=30):
    """Cave segments (TYPE_HELPER on): Pikachu's attack PP is for the trainers; run from wild battles
    once Thunderbolt/Slam/Quick Attack have fewer than `limit` PP left in total (no Ether in round 1)."""
    if not TYPE_HELPER[0]:
        return False
    mv = [M(A("wBattleMonMoves") + i) for i in range(4)]
    pp = [M(A("wBattleMonPP") + i) & 0x3f for i in range(4)]
    return sum(p for m, p in zip(mv, pp) if m in (THUNDERBOLT, THUNDERSHOCK, SLAM, QUICK_ATTACK)) < limit


def fight_battle(timeout=40000, allow_loss=False):
    if not v.in_battle():
        return False
    STATS["battles"] += 1
    start = pb.frame_count
    trainer = M(A("wBattleMode")) == 2
    if trainer:
        STATS["trainer_battles"] += 1
    lv0 = party()[0]
    enemy = M(A("wEnemyMonSpecies"))
    if trainer:
        STATS.setdefault("trainer_log", []).append(
            (M(A("wTrainerClass")), M(A("wOTPartyCount")), M(A("wOTPartySpecies")), M(A("wOTPartyMon1Level"))))
    shots = 0
    sw_state = {}
    while pb.frame_count - start < timeout:
        if not v.in_battle():
            v.tick(60)
            lv, hp, mhp, _, _ = party()
            if lv != lv0:
                STATS["levels"].append((STATS["battles"], lv))
            log(f"battle #{STATS['battles']} {'trainer' if trainer else 'wild'} done in {pb.frame_count-start}f: L{lv} HP {hp}/{mhp}")
            if TEAM_MODE[0]:
                n = M(A("wPartyCount"))
                hp = max(_w16(A("wPartyMon1") + 0x30 * i + 0x22) for i in range(n))
            if hp == 0:
                v.shot("fail_fainted")
                if allow_loss or ALLOW_LOSS:
                    raise Fainted()
                v.fail("our Pokemon fainted")
            return True
        if TEAM_MODE[0] and (screen_has("哪一隻") or screen_has("哪隻")) \
                and _w16(A("wPartyMon1") + 0x30 * M(A("wCurBattleMon")) + 0x22) == 0:
            pick = FAINT_PICK[0]()
            if pick is None:
                if ALLOW_LOSS or allow_loss:
                    v.shot("fail_fainted"); raise Fainted()
                v.fail("whole party fainted")
            log(f"  battler fainted: sending in party slot {pick + 1}")
            v.tick(20)
            menu_cursor_to(pick + 1)
            v.tap("a", 3, 30)
            v.tap("a", 3, 30)
            continue
        if screen_has("哪一隻") and _w16(A("wPartyMon1") + 0x30 * M(A("wCurBattleMon")) + 0x22) == 0 \
                and M(A("wCurBattleMon")) != 0 and _w16(A("wPartyMon1") + 0x22) > 0:
            log(f"  helper slot {M(A('wCurBattleMon')) + 1} fainted: Pikachu back in")
            v.tick(20)
            menu_cursor_to(1)
            v.tap("a", 3, 30)
            v.tap("a", 3, 30)
            continue
        if screen_has("哪一隻") and _w16(A("wPartyMon1") + 0x22) == 0:
            # the lead fainted with others in the party: a rewindable fight retries, else send in
            # the first healthy one
            if ALLOW_LOSS:
                v.shot("fail_fainted")
                raise Fainted()
            n = M(A("wPartyCount"))
            alive = [i for i in range(n) if _w16(A("wPartyMon1") + 0x30 * i + 0x22) > 0]
            if not alive:
                v.fail("whole party fainted")
            log(f"  lead fainted: sending in party slot {alive[0] + 1}")
            menu_cursor_to(alive[0] + 1)
            v.tap("a", 3, 30)
            v.tap("a", 3, 30)
            continue
        if p1.battle_menu_visible():
            pika_power_check()
            if STATS["battles"] == 1 and shots == 0:
                v.shot("s2_battle_menu"); p1.check_colour("gym battle pics", (0, 0, 160, 100), 200); p1.check_battle_pics("gym battle"); shots += 1
            elif STATS.get("after_move_colour") != STATS["battles"]:
                STATS["after_move_colour"] = STATS["battles"]
                v.tick(20)
                v.shot(f"s2_after_move_{STATS['battles']}")
                p1.check_battle_pics(f"battle {STATS['battles']} after move")
            ws = wanted_battler(sw_state)
            if ws is not None:
                switch_to(ws, sw_state)
                continue
            it = BATTLE_ITEM[0](sw_state) if BATTLE_ITEM[0] else None
            if it is not None:
                battle_use_item(it, sw_state)
                continue
            _, hp, mhp, _, _ = party()
            if TEAM_MODE[0]:      # the mon that is fighting, not party slot 1
                hp, mhp = _w16(A("wBattleMonHP")), _w16(A("wBattleMonMaxHP"))
            want = (1, 1)
            ghost = GHOST in (M(A("wEnemyMonType1")), M(A("wEnemyMonType2")))
            # wild ghosts (Tower): run at once, before Mean Look, and keep Thunderbolt PP for
            # the channelers (Normal moves do nothing to them)
            if not trainer and (hp * 100 < mhp * 40 or ghost or low_attack_pp()) and not sw_state.get("no_run"):
                want = (2, 2)               # RUN
                STATS.setdefault("runs", 0)
                STATS["runs"] += 1
            for _ in range(6):
                cy, cx = M(A("wMenuCursorY")), M(A("wMenuCursorX"))
                if (cy, cx) == want:
                    break
                if cy != want[0]:
                    v.tap("up" if cy > want[0] else "down", 3, 8)
                else:
                    v.tap("left" if cx > want[1] else "right", 3, 8)
            if want == (2, 2) and STATS["runs"] <= 2:
                v.shot(f"s2_run_{STATS['runs']}")
            v.tap("a", 3, 20)
            for _ in range(30):
                if move_menu_visible():
                    break
                v.tick(4)
            continue
        if move_menu_visible():
            idx = choose_move() + 1
            menu_cursor_to(idx)
            if trainer and os.environ.get("KTW_TRACE"):
                log(f"  turn: enemy {M(A('wEnemyMonSpecies'))} HP {M(A('wEnemyMonHP')+1)} "
                    f"our HP {M(A('wBattleMonHP')+1)} move#{idx} id={M(A('wBattleMonMoves')+idx-1)} "
                    f"cursor={M(A('wMenuCursorY'))} eva={M(A('wPlayerEvaLevel'))} esub3={M(A('wEnemySubStatus3')):02x} emove={M(A('wCurEnemyMove'))}")
            if trainer and shots < 3:
                v.shot(f"s2_moves_{STATS['trainer_battles']}_{shots}"); shots += 1
            v.tap("a", 3, 20)
            continue
        if screen_has("逃不掉") and not sw_state.get("no_run"):   # Mean Look / trapped: fight on
            sw_state["no_run"] = True
            log("  can't run (trapped): fighting instead")
        if statbox_visible():
            levelup_statbox_check()
            continue
        if v.yes_no_visible():
            handle_yes_no(f"battle {STATS['battles']}")
            continue
        if screen_has("眼前"):
            if TEAM_MODE[0] and (ALLOW_LOSS or allow_loss):
                v.shot("fail_whiteout"); raise Fainted()
            v.shot("fail_whiteout")
            v.fail("whited out")
        exp_text_check()
        note_dialogue("battle")
        v.tap("b", 3, 8)
    v.shot("fail_battle_timeout")
    v.fail("battle timeout")



# --- glyph screen checks (menu text corruption: level-up stat box, move learning, save) ----
import glyph_check as gc


def glyph_screen_check(tag, need_text=(), shot=True, fatal=True, cut_ok=False):
    """The screen as displayed (glyphs read back from VRAM pixels) must have no unreadable /
    half-overwritten glyph cell, no cell whose VRAM tiles are not the glyph its slot owns, and
    must show every string of `need_text` (spaces ignored).  Screenshot `tag`.
    cut_ok: a cell right against a box's left border may be the first cell of a squeezed
    (packed) long name whose rest the box covers, e.g. party names under the forget-move box."""
    rows, bad = gc.displayed_text()
    if cut_ok and bad:
        tm = [M(A("wTilemap") + i) for i in range(360)]
        frame = range(0x79, 0x7f)
        bad = [(x, y) for (x, y) in bad
               if not (x + 2 < 20 and (tm[y * 20 + x + 2] in frame or (y < 17 and tm[(y + 1) * 20 + x + 2] in frame)))]
    g = gc.garbled()
    if shot:
        v.shot(tag)
    flat = "\n".join(r.replace(" ", "") for r in rows)
    missing = [t for t in need_text if t.replace(" ", "") not in flat]
    ok = not bad and not g and not missing
    STATS.setdefault("glyph_checks", []).append((tag, ok))
    log(f"glyph check {tag}: {'ok' if ok else 'FAIL'}" + ("" if ok else f" unreadable={bad} garbled={g} missing={missing}"))
    if not ok:
        for r in rows:
            if r.strip():
                log("   |" + r)
        if fatal:
            v.fail(f"{tag}: stray/garbled glyphs on screen")
    return rows


def statbox_visible():
    t = "".join(p1.screen_text())
    return all(k in t for k in ("攻擊", "防禦", "速度"))


def levelup_statbox_check():
    """Level-up stat box (PrintTempMonStats): labels + the mon's new stats, no garbled glyph;
    then, once it closes, the restored battle screen (HUD name) must be intact too."""
    n = len(STATS.setdefault("statbox", [])) + 1
    v.tick(50)                      # DelayFrames 30 + the glyph blits
    slot = M(A("wCurPartyMon"))
    mon = A("wPartyMon1") + 0x30 * slot
    vals = [_w16(mon + o) for o in (0x26, 0x28, 0x2c, 0x2e, 0x2a)]   # atk def spatk spdef spd
    rows = glyph_screen_check(f"s2_levelup_{n}", ("攻擊", "防禦", "特攻", "特防", "速度"), shot=n <= 6)
    for lab, val in zip(("攻擊", "防禦", "特攻", "特防", "速度"), vals):
        row = next((r.replace(" ", "") for r in rows if lab in r.replace(" ", "")), "")
        if str(val) not in row.split(lab, 1)[-1]:
            v.fail(f"level-up stat box: {lab} should read {val}, row {row!r}")
    STATS["statbox"].append(vals)
    v.tap("a", 3, 10)
    for _ in range(30):
        if not statbox_visible():
            break
        v.tick(4)
    v.tick(30)
    glyph_screen_check(f"s2_levelup_{n}_closed", shot=n <= 6)

v.handle_battle = fight_battle
p1.handle_battle = fight_battle

# --- NPC-aware grids ---------------------------------------------------------
_orig_grid = v.map_grid


PIKACHU_SPRITE = 0x8e


def live_npcs():
    """Blocking objects: loaded object structs (live positions) plus not-yet-loaded
    map objects whose event flag is clear (static positions). The follower Pikachu
    is skipped: walking into it swaps places."""
    out = set()
    base = A("wObjectStructs")
    loaded = set()
    for i in range(1, 13):
        o = base + i * 0x28
        if M(o) == 0:
            continue
        loaded.add(i)
        if M(o) == PIKACHU_SPRITE:
            continue
        out.add((M(o + 0x10) - 4, M(o + 0x11) - 4))
    mo = A("wMapObjects")
    for k in range(1, 16):
        o = mo + k * 16
        spr = M(o + 1)
        if spr == 0 or spr == PIKACHU_SPRITE or M(o) != 0xff:
            continue
        flag = M(o + 0xc) | M(o + 0xd) << 8
        if flag != 0xffff and pb.memory[1, 0xDA72 + flag // 8] >> (flag % 8) & 1:
            continue
        out.add((M(o + 3) - 4, M(o + 2) - 4))
    return out


def npc_grid(key):
    base = _orig_grid(key)
    g = type(base)(row[:] for row in base)  # keep the Grid type (ledge model flag)
    g.crystal_ledges = getattr(base, "crystal_ledges", False)
    try:
        for x, y in live_npcs():
            if 0 <= y < len(g) and 0 <= x < len(g[0]):
                g[y][x] = "WALL"
    except Exception:
        pass
    return g


v.map_grid = npc_grid

_orig_step = v.step_dir


def step_dir(dx, dy, timeout=10):
    for _ in range(40):
        if v.in_battle():
            fight_battle()
        elif v.yes_no_visible():
            handle_yes_no("overworld")
        elif textbox_up() and M(A("wScriptRunning")):
            note_dialogue("walk")
            v.tap("b", 3, 10)
        else:
            break
    r = _orig_step(dx, dy, timeout)
    p1.sprite_audit("walk")
    return r


v.step_dir = step_dir
p1.step_dir = step_dir


def mash_text(max_frames=3000, tag="t"):
    i = 0
    while i < max_frames:
        if v.in_battle():
            fight_battle(); i = 0; continue
        if v.yes_no_visible():
            return "yesno"
        if p1.script_idle() and i > 60:
            v.tick(30)
            if p1.script_idle():
                return "idle"
        note_dialogue(tag)
        v.tap("a", 3, 12)
        i += 15
    return "timeout"


def follower_check(tag):
    """After every NPC talk (and before it): all objects' VRAM tiles are their own sprites'."""
    p1.sprite_audit(tag, force=True)
    STATS["follower_checks"] = STATS.get("follower_checks", 0) + 1


def interact(tx, ty, tag="npc", depth=0):
    """Walk next to (tx, ty), face it and press A; fights/handles any text."""
    follower_check("before " + tag)
    for _ in range(3):
        for dx, dy, face in ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left")):
            nb = (tx + dx, ty + dy)
            v.walk_to(*nb, timeout_repath=6)
            if v.in_battle():
                fight_battle()
            mash_text(tag=tag)
            if where()[1:] != nb:
                continue
            v.hold(face, 3); v.tick(8)
            v.tap("a", 4, 20)
            r = mash_text(tag=tag)
            if r == "yesno":
                handle_yes_no(tag); mash_text(tag=tag)
            follower_check(tag)
            return True
    # across a counter (Crystal talks over COUNTER tiles): stand two tiles away
    g = v.map_grid(where()[0])
    for dx, dy, face in ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left")):
        mx, my, nb = tx + dx, ty + dy, (tx + 2 * dx, ty + 2 * dy)
        if not (0 <= my < len(g) and 0 <= mx < len(g[0])) or g[my][mx] != "COUNTER":
            continue
        v.walk_to(*nb, timeout_repath=6)
        if v.in_battle():
            fight_battle()
        mash_text(tag=tag)
        if where()[1:] != nb:
            continue
        v.hold(face, 3); v.tick(8)
        v.tap("a", 4, 20)
        r = mash_text(tag=tag)
        if r == "yesno":
            handle_yes_no(tag); mash_text(tag=tag)
        follower_check(tag)
        return True
    log(f"interact {tx},{ty}: no reachable side (at {where()})")
    return False


def where():
    g, n, x, y, _ = v.loc()
    return (g, n), x, y


def key(const):
    g, n, _, _ = v.CONSTS[const]
    return (g, n)


def enter_door(x, y, dest_const, below=True, timeout=600):
    """Walk to the tile in front of a door and step into it."""
    tx, ty = (x, y + 1) if below else (x, y - 1)
    for t in range(6):
        if v.walk_to(tx, ty, timeout_repath=10):
            break
        v.tick(30)
    else:
        v.fail(f"door approach {x},{y}")
    step_dir(0, -1 if below else 1)
    if not v.wait_map(*key(dest_const), timeout=timeout):
        v.hold("up" if below else "down", 16)
        if not v.wait_map(*key(dest_const), timeout=timeout):
            v.fail(f"enter {dest_const}, at {v.loc()}")
    v.tick(40)


def push_until_map(d, dest_const, tries=4):
    """Edge warps are carpets: step onto the mat, then push again."""
    for _ in range(tries):
        v.hold(d, 20)
        if v.wait_map(*key(dest_const), timeout=120):
            return True
    return False


def exit_bottom(dest_const, xs=(3, 2, 4)):
    for x in xs:
        if v.walk_to(x, 7, timeout_repath=6):
            break
    if not push_until_map("down", dest_const):
        v.fail(f"exit to {dest_const}, at {v.loc()}")
    v.tick(40)


def heal_at_center(center_const, city_const):
    """Inside a Pokecenter 1F: talk to the nurse and accept healing."""
    need(v.loc()[0:2] == key(center_const), f"in {center_const}")
    if not v.walk_to(3, 3):
        v.fail("nurse counter")
    v.hold("up", 4); v.tick(8)
    v.tap("a", 4, 20)
    r = mash_text(tag="nurse")
    need(r == "yesno", f"nurse yes/no ({r})")
    v.shot("s2_nurse_ask")
    for _ in range(4):           # the yes/no box may still be drawing its glyphs: retry the A
        v.tap("a", 4, 30)
        if not (screen_has("▶是") and screen_has("恢復")):
            break
        v.tick(20)
    r = mash_text(max_frames=4000, tag="nurse")
    lv, hp, mhp, _, pp = party()
    need(hp == mhp, f"healed {hp}/{mhp}")
    log(f"healed at {center_const}: HP {hp}/{mhp} PP {pp}")
    exit_bottom(city_const)


# --- segments ------------------------------------------------------------------

def need_heal(frac=0.5):
    lv, hp, mhp, moves, pp = party()
    attack_pp = sum(p for m, p in zip(moves, pp) if m in (THUNDERSHOCK, QUICK_ATTACK, SLAM))
    return hp < mhp * frac or attack_pp < 6


def route2_to_viridian_center():
    need(v.loc()[0:2] == key("ROUTE_2"), "on route 2")
    if not p1.walk_off_robust("S", prefer_x=8, tries=8):
        v.fail("route 2 -> viridian")
    need(v.loc()[0:2] == key("VIRIDIAN_CITY"), f"viridian, got {v.loc()}")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
    if not p1.walk_off_robust("N", prefer_x=19, tries=10):
        v.fail("viridian -> route 2")
    need(v.loc()[0:2] == key("ROUTE_2"), f"route 2, got {v.loc()}")


def grind(target_level, spots, heal):
    """Pace in tall grass until target_level; heal via heal() when low."""
    t0 = pb.frame_count
    i = 0
    while party()[0] < target_level:
        if pb.frame_count - t0 > 4000000:
            v.fail(f"grind timeout at L{party()[0]}")
        if need_heal():
            heal()
            continue
        x, y = spots[i % len(spots)]
        i += 1
        v.walk_to(x, y, timeout_repath=4)
        if i % 40 == 0:
            log(f"grind: L{party()[0]} after {STATS['battles']} battles, frame {pb.frame_count}")
    log(f"grind done: L{party()[0]} moves {party()[3]}")


def seg2_options():
    """Text speed fast + battle scene off through the real options menu."""
    load("s12_route2")
    v.tap("start", 6, 30)
    need(wait_text("關閉"), "start menu")
    settle(30)
    need(p1.menu_select("設定"), "options")
    settle(60)
    v.shot("s2_options_before"); p1.dump_screen("options before")
    v.tap("left", 4, 20)            # text speed: mid -> fast
    v.tap("down", 4, 20)
    v.tap("right", 4, 20)           # battle scene -> off
    settle(20)
    v.shot("s2_options_after"); p1.dump_screen("options after")
    v.tap("b", 4, 30)
    need(wait_text("關閉", 600), "back to start menu")
    for _ in range(5):
        v.tap("b", 4, 30)
        settle(20)
        if not screen_has("關閉"):
            break
    need(not screen_has("關閉"), "close menu")
    opt = M(A("wOptions"))
    log(f"wOptions = {opt:08b}")
    save("s12b_options")


def seg2_grind_route2():
    load(os.environ.get("KTW_GRIND_FROM", "s12b_options"))
    log(f"start: party {party()} money {money()}")
    # Gen 1 Route 2: grass patch just south of the forest gate
    spots = [(4, 48), (9, 48), (9, 51), (4, 51)]
    grind(int(os.environ.get("KTW_GRIND_LV", "20")), spots, route2_to_viridian_center)
    if need_heal(0.9):
        route2_to_viridian_center()
    v.shot("s2_grind_done")
    save("s13_route2_grind")


def seg2_forest():
    load("s13_route2_grind")
    enter_door(3, 43, "VIRIDIAN_FOREST_SOUTH_GATE")
    v.shot("s2_south_gate")
    # talk to the gate girl (TW text check)
    if v.walk_to(7, 4):
        v.hold("right", 4); v.tap("a", 4, 20); mash_text(tag="south_gate")
    if not v.walk_to(4, 1) and not v.walk_to(5, 1):
        v.fail("south gate top")
    v.hold("up", 20)
    need(v.wait_map(*key("VIRIDIAN_FOREST"), timeout=500), "enter forest")
    v.tick(40)
    v.shot("s2_forest_entry")
    save("s14_forest_entry")
    # walk the Gen 1 forest: engage every trainer, pick up every item, exit north
    plan = [
        ("talk", 27, 40, None),                     # youngster near entrance
        ("talk", 30, 33, "EVENT_BEAT_VF_BUG_CATCHER_1"),
        ("item", 25, 11, "EVENT_VF_POTION_1"),
        ("talk", 30, 19, "EVENT_BEAT_VF_BUG_CATCHER_2"),
        ("talk", 13, 17, "EVENT_BEAT_VF_BUG_CATCHER_4"),
        ("item", 12, 29, "EVENT_VF_POTION_2"),
        ("talk", 2, 41, "EVENT_BEAT_VF_LASS"),
        ("item", 1, 31, "EVENT_VF_POKE_BALL"),
        ("talk", 2, 18, "EVENT_BEAT_VF_BUG_CATCHER_3"),
    ]
    for kind, tx, ty, ev in plan:
        if ev and p1.event_set(ev):
            log(f"  {ev} already set"); continue
        ok = interact(tx, ty, tag=f"forest {kind} {tx},{ty}")
        log(f"forest {kind} {(tx, ty)} ok={ok} ev={ev and p1.event_set(ev)} L{party()[0]} HP {party()[1]}/{party()[2]}")
    for (x, y) in [(2, 6), (2, 1)]:
        ok = v.walk_to(x, y, timeout_repath=10)
        log(f"forest waypoint {(x, y)} ok={ok} at {v.loc()}")
    beaten = [p1.event_set(f"EVENT_BEAT_VF_{n}") for n in ("BUG_CATCHER_1", "BUG_CATCHER_2", "BUG_CATCHER_3", "BUG_CATCHER_4", "LASS")]
    log(f"forest trainers beaten: {beaten}")
    v.shot("s2_forest_exit")
    v.hold("up", 20)
    need(v.wait_map(*key("VIRIDIAN_FOREST_NORTH_GATE"), timeout=500), f"north gate, at {v.loc()}")
    v.tick(40)
    save("s15_north_gate")



def tm_count(n):
    return M(A("wTMsHMs") + n - 1)


def talk_and_capture(tx, ty, tag, shot=None):
    """interact(), but take a screenshot of the first textbox."""
    for dx, dy, face in ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left")):
        nb = (tx + dx, ty + dy)
        v.walk_to(*nb, timeout_repath=6)
        if v.in_battle():
            fight_battle()
        mash_text(tag=tag)
        if where()[1:] != nb:
            continue
        v.hold(face, 3); v.tick(8)
        v.tap("a", 4, 60)
        if shot:
            v.tick(60); v.shot(shot); p1.dump_screen(shot)
        r = mash_text(tag=tag)
        return r
    return None


def seg2_to_pewter():
    load("s15_north_gate")
    talk_and_capture(3, 2, "north_gate", "s2_north_gate_nerd")
    for x in (4, 5):
        if v.walk_to(x, 1, timeout_repath=6):
            break
    v.hold("up", 20)
    need(v.wait_map(*key("ROUTE_2"), timeout=500), f"route 2 north, at {v.loc()}")
    v.tick(40)
    v.shot("s2_route2_north")
    need(p1.walk_off_robust("N"), "route 2 -> pewter")
    need(v.loc()[0:2] == key("PEWTER_CITY"), f"in Pewter, at {v.loc()}")
    v.tick(60)
    v.shot("s2_pewter_arrive")
    save("s16_pewter")


def seg2_pewter_town():
    load("s16_pewter")
    # Pokecenter heal
    enter_door(13, 25, "PEWTER_POKECENTER_1F")
    heal_at_center("PEWTER_POKECENTER_1F", "PEWTER_CITY")
    # east exit guard: blocked without the Boulder Badge
    v.walk_to(34, 17)
    v.hold("right", 6)
    ok = wait_text("訓練家", 600) or wait_text("徽章", 60)
    v.shot("s2_pewter_guard"); p1.dump_screen("guard")
    mash_text(tag="guard")
    v.tick(60)
    x = where()[1]
    log(f"east guard: text={ok} x after={x}")
    need(ok and x < 35, "east guard blocks without badge")
    # museum ticket
    m0 = money()
    enter_door(14, 7, "PEWTER_MUSEUM_1F")
    v.shot("s2_museum_1f")
    v.walk_to(10, 5)
    v.hold("up", 6)
    need(wait_text("門票", 600) or wait_text("元", 300), "museum ticket text")
    for _ in range(40):
        if v.yes_no_visible():
            break
        v.tap("a", 3, 10)
    v.shot("s2_museum_ticket"); p1.dump_screen("ticket")
    need(v.yes_no_visible(), "ticket yes/no")
    # the yes/no box is drawn a few frames before it takes input (seen in
    # mGBA): settle, then press A until the box closes
    v.tick(20)
    for _ in range(10):
        v.tap("a", 4, 30)
        if not v.yes_no_visible():
            break
    mash_text(tag="museum")
    need(p1.event_set("EVENT_PEWTER_MUSEUM_PAID") and money() == m0 - 50, f"paid 50 ({m0} -> {money()})")
    log(f"museum paid: {m0} -> {money()}")
    save("s16b_museum")
    talk_and_capture(15, 2, "museum", "s2_museum_scientist")
    # look at a fossil display (bg events) and the 2F
    v.walk_to(7, 6)
    if push_until_map("down", "PEWTER_MUSEUM_2F"):
        v.tick(40); v.shot("s2_museum_2f")
        talk_and_capture(7, 5, "museum2f", "s2_museum_2f_talk")
        v.walk_to(7, 6)
        need(push_until_map("down", "PEWTER_MUSEUM_1F"), "back to 1F")
        v.tick(40)
    for x in (10, 11):
        if v.walk_to(x, 6, timeout_repath=6):
            break
    need(push_until_map("down", "PEWTER_CITY"), "museum exit")
    v.tick(40)
    save("s17_pewter_town")


def gym_heal():
    """Walk out of the gym, heal at the Pokecenter, come back in."""
    # the follower can be standing on the mat; side-step and use the other half
    for x in (4, 5, 4):
        v.walk_to(x, 12)
        if push_until_map("down", "PEWTER_CITY", tries=2):
            break
    need(v.wait_map(*key("PEWTER_CITY"), timeout=10), "gym exit")
    v.tick(40)
    enter_door(13, 25, "PEWTER_POKECENTER_1F")
    heal_at_center("PEWTER_POKECENTER_1F", "PEWTER_CITY")
    enter_door(16, 17, "PEWTER_GYM")


def seg2_gym():
    # A grind-built ~L21 Pikachu can faint to the gym camper or to Brock
    # (Onix is Ground-type). A loss is a game-balance fact, not a hack bug.
    for attempt in range(4):
        try:
            return _gym_once(attempt)
        except Fainted:
            log(f"gym attempt {attempt + 1}: lost, retrying")
    v.fail("gym lost 4 times")


def _gym_once(attempt=0):
    load("s17_pewter_town")
    v.tick(attempt * 37)       # shift the RNG between attempts
    m0 = money()
    def _fight_loss(*a, **k):
        k.setdefault("allow_loss", True)
        return fight_battle(*a, **k)
    v.handle_battle = p1.handle_battle = _fight_loss
    enter_door(16, 17, "PEWTER_GYM")
    v.tick(30); v.shot("s2_gym_entry")
    talk_and_capture(7, 10, "gym_guide", "s2_gym_guide")
    # camper (sight 5) then Brock
    interact(3, 6, tag="camper")
    log(f"camper beaten: {p1.event_set('EVENT_BEAT_PEWTER_GYM_JR_TRAINER')}")
    m1 = money()
    if need_heal(0.9):
        gym_heal()
        log(f"healed before Brock: {party()[1]}/{party()[2]}")
    save("s17b_before_brock")
    v.walk_to(4, 2)
    v.hold("up", 3); v.tick(8)
    v.tap("a", 4, 60); v.tick(60)
    v.shot("s2_brock_intro"); p1.dump_screen("brock intro")
    r = mash_text(max_frames=20000, tag="brock")
    for _ in range(3):
        # the script can look idle during the battle transition
        for _ in range(60):
            if v.in_battle():
                break
            v.tick(10)
        if not v.in_battle():
            break
        fight_battle(allow_loss=True)
        r = mash_text(max_frames=20000, tag="brock")
    v.tick(60)
    lv, hp, mhp, _, _ = party()
    badges = M(A("wKantoBadges"))
    log(f"after Brock: r={r} badges={badges:08b} TM34={tm_count(34)} money {m0}->{m1}->{money()} L{lv} HP {hp}/{mhp}")
    need(p1.event_set("EVENT_BEAT_BROCK_GEN1"), "beat Brock")
    need(badges & 1, "Boulder Badge")
    need(tm_count(34) == 1 and p1.event_set("EVENT_GOT_TM34_PEWTER"), "TM34 in bag")
    v.shot("s2_brock_after")
    save("s18_brock")


def seg2_rematch():
    # Brock's rematch (Full Restore, L22 Onix) is a coin flip for a grind-built L22 Pikachu:
    # a loss is a game-balance fact, not a hack bug, so retry a few times from the checkpoint.
    for attempt in range(4):
        try:
            return _rematch_once(attempt)
        except Fainted:
            log(f"rematch attempt {attempt + 1}: lost, retrying")
    v.fail("rematch lost 4 times")


def _rematch_once(attempt=0):
    load("s18_brock")
    v.tick(attempt * 37)       # shift the RNG between attempts
    m0, tm0, b0 = money(), tm_count(34), M(A("wKantoBadges"))
    # heal first so the rematch is a fair test
    gym_heal()
    m0 = money()
    v.walk_to(4, 2)
    v.hold("up", 3); v.tick(8)
    v.tap("a", 4, 30)
    for _ in range(80):
        if v.yes_no_visible():
            break
        note_dialogue("rematch")
        v.tap("a", 3, 12)
    v.shot("s2_rematch_ask"); p1.dump_screen("rematch ask")
    need(v.yes_no_visible(), "rematch yes/no")
    v.tap("a", 4, 30)
    enemy_lv = []
    for _ in range(400):
        if v.in_battle():
            v.tick(200)
            enemy_lv.append((M(A("wEnemyMonSpecies")), M(A("wEnemyMonLevel"))))
            break
        v.tap("a", 3, 12)
    fight_battle(allow_loss=True)
    mash_text(max_frames=6000, tag="rematch")
    log(f"rematch: enemy lead {enemy_lv}; money {m0} -> {money()}; TM34 {tm0}->{tm_count(34)}; badges {b0:08b}->{M(A('wKantoBadges')):08b}")
    need(money() > m0 and tm_count(34) == tm0 and M(A("wKantoBadges")) == b0, "rematch: prize money only")
    v.shot("s2_rematch_done")
    save("s19_rematch")


def name_bytes(addr, n=11):
    return bytes(M(addr + i) for i in range(n))


def names_snapshot():
    out = {"player": name_bytes(A("wPlayerName")).hex(), "rival": name_bytes(A("wRivalName")).hex()}
    for i in range(M(A("wPartyCount"))):
        out[f"nick{i}"] = name_bytes(A("wPartyMonNicknames") + 11 * i).hex()
        out[f"ot{i}"] = name_bytes(A("wPartyMonOTs") + 11 * i).hex()
    return out


def seg2_save():
    """Save through the start menu; the harness then hands the .sav to PKHeX."""
    load(os.environ.get("KTW_SAVE_FROM", "s19_rematch"))
    before = names_snapshot()
    log(f"names before save: {before}")
    v.tap("start", 6, 30)
    need(wait_text("紀錄"), "start menu")
    settle(20)
    need(p1.menu_select("紀錄"), "save item")
    for _ in range(300):
        if v.yes_no_visible():
            break
        v.tick(10)
    p1.dump_screen("save ask")
    player = v.decode_name("wPlayerName")
    info = ("主角", "徽章", "圖鑑", "時間", player, "要紀錄進度嗎")
    glyph_screen_check("s2_save_ask", info)
    # refuse once: the start menu under the info box must come back intact (the reported bug:
    # the start menu re-appeared with characters of the info box in it)
    for _ in range(20):
        v.tick(16)
        v.tap("b", 4, 10)
        if not v.yes_no_visible() and not screen_has("要紀錄"):
            break
    v.tick(40)
    glyph_screen_check("s2_save_refused", ("紀錄", "背包"))
    need(p1.menu_select("紀錄"), "save item again")
    for _ in range(300):
        if v.yes_no_visible():
            break
        v.tick(10)
    glyph_screen_check("s2_save_ask2", info, shot=False)
    v.tap("a", 4, 40)
    for _ in range(200):
        if v.yes_no_visible():      # overwrite?
            v.tap("a", 4, 40)
        if screen_has("紀錄了"):
            break
        v.tick(10)
    p1.dump_screen("saved")
    need(screen_has("紀錄了"), "saved text")
    glyph_screen_check("s2_saved", ("紀錄了",))
    mash_text(tag="save")
    v.tick(60)
    glyph_screen_check("s2_saved_closed")
    after = names_snapshot()
    log(f"names after save (RAM, should be Chinese again): {after}")
    need(after == before, "RAM names restored after save")
    out = os.environ.get("KTW_SAV_OUT", "/tmp/ktw_test.sav")
    with open(out, "wb") as f:
        pb.stop(ram_file=f)
    print(f"  wrote {out}", flush=True)
    import json
    json.dump(before, open(out + ".names.json", "w"))
    sys.exit(0)


def seg2_continue():
    """Boot with KTW_RAM=<sav>, choose 繼續, check the Chinese names came back."""
    import json
    want = json.load(open(os.environ["KTW_RAM"] + ".names.json"))
    for i in range(60):
        pb.button("start", 4); v.tick(10)
        if screen_has("繼續"):
            break
        v.tick(20)
    for i in range(200):
        if screen_has("繼續"):
            break
        pb.button("start", 4); v.tick(20)
    v.shot("s2_continue_menu"); p1.dump_screen("continue menu")
    need(screen_has("繼續"), "continue option")
    v.tap("a", 4, 60)
    for i in range(300):
        if v.loc()[0] and not textbox_up() and M(A("wPartyCount")):
            break
        v.tap("a", 4, 20)
    v.tick(120)
    got = names_snapshot()
    log(f"names after continue: {got}")
    v.shot("s2_continue_overworld")
    need(all(got.get(k) == want[k] for k in want), "Chinese names restored on load")
    log("continue: names restored")


def species_id(name):
    t = open(os.path.join(os.path.dirname(__file__), "..", "constants/pokemon_constants.asm")).read()
    n = 0
    for line in t.splitlines():
        m = re.match(r"\s*const (\w+)", line)
        if m:
            n += 1
            if m.group(1) == name:
                return n
    raise KeyError(name)


# Yellow's Route 3 / Route 4 trainers as placed in maps/gen1/Route3Era1.asm / Route4Era1.asm:
# (x, y, beaten flag, party size, first mon, level)
ROUTE3_PLAN = [
    (6, 7, "EVENT_BEAT_R3_TRAINER_0", 3, "CATERPIE", 10),
    (13, 2, "EVENT_BEAT_R3_TRAINER_1", 2, "RATTATA", 11),
    (19, 2, "EVENT_BEAT_R3_TRAINER_2", 2, "PIDGEY", 9),
    (22, 7, "EVENT_BEAT_R3_TRAINER_3", 4, "WEEDLE", 9),
    (27, 11, "EVENT_BEAT_R3_TRAINER_4", 1, "SPEAROW", 14),
    (35, 6, "EVENT_BEAT_R3_TRAINER_5", 2, "RATTATA", 10),
    (37, 12, "EVENT_BEAT_R3_TRAINER_6", 2, "CATERPIE", 11),
    (51, 6, "EVENT_BEAT_R3_TRAINER_7", 1, "JIGGLYPUFF", 14),
]


ITEM_ZH = {0x11: "好傷藥", 0x12: "傷藥", 0x10: "厲害傷藥"}


def _row_with_item(name):
    import re as _re
    for y, r in enumerate(p1.screen_text()):
        if _re.search(rf"(^|[ ▶　]){name}", r):
            return y
    return None


def _cursor_to_row(ty, tries=24):
    for _ in range(tries):
        cy, _r = p1.cursor_row()
        if cy is None:
            v.tick(10); continue
        if cy == ty:
            return True
        v.tap("down" if ty > cy else "up", 4, 14)
        v.tick(8)
    return False


def confirm_yes():
    """A on a yes/no box until it closes (the first tap can land while the box still draws)."""
    m0 = money()
    for _ in range(5):
        p1.settle(6)
        v.tap("a", 4, 30)
        if not v.yes_no_visible() or money() != m0:
            return True
    return False


def open_quantity_box(name):
    """Press A on the highlighted mart item until the quantity box ("要買幾個？" ×01) is up; the
    list can drop a 4-frame tap while it redraws the description glyphs."""
    for _try in range(4):
        v.tap("a", 4, 30)
        for _ in range(50):
            txt = "".join(screen_text())
            if "要買幾個" in txt or "×01" in txt:
                for _ in range(30):          # let the ×01 line draw
                    if "×01" in "".join(screen_text()):
                        break
                    v.tick(4)
                return True
            v.tick(4)
        log(f"mart: no quantity box for {name}, pressing A again: {screen_text()}")
    return False


def set_quantity(qty):
    """Step the mart quantity box (×NN) to qty with up/down; the box redraws its glyphs each
    step, so a short tap can fall between two joypad polls: vary the hold, correct overshoot."""
    def _qty():
        m = re.search(r"×(\d\d)", "".join(screen_text()))
        return int(m.group(1)) if m else None
    holds = (3, 5, 8, 12)
    for k in range(6 * qty + 20):
        q = _qty()
        if q == qty:
            return True
        v.tap("up" if q is None or q < qty else "down", holds[k % len(holds)], 10); p1.settle(3)
    return _qty() == qty


def buy_items(clerk_xy, name, qty, index=None):
    """Talk to a mart clerk, BUY `qty` of item `name` (zh), leave the menu."""
    m0 = money()
    x, y = clerk_xy
    for dx, dy, face in ((2, 0, "left"), (1, 0, "left"), (0, 1, "up")):  # across the counter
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
    if index is not None:       # names the screen decoder can't read (4-glyph narrow names)
        def _menu_index():
            return M(A("wMenuScrollPosition")) + M(A("wMenuCursorY")) - 1
        for _ in range(4 * index + 10):   # a tap can be dropped while the list draws
            if _menu_index() == index:
                break
            v.tap("down" if _menu_index() < index else "up", 4, 14); p1.settle(4)
        need(_menu_index() == index, f"mart: cursor on {name} (index {index}, at {_menu_index()})")
        p1.settle(10)
    else:
        for _ in range(30):
            ty = _row_with_item(name)
            if ty is not None:
                break
            v.tap("down", 4, 14)
        need(ty is not None, f"mart: {name} listed")
        need(_cursor_to_row(ty), f"mart: cursor on {name}")
    need(open_quantity_box(name), f"mart: quantity box for {name}")
    set_quantity(qty)
    need(f"×{qty:02d}" in "".join(screen_text()), f"mart: quantity {qty}")
    v.tap("a", 4, 30)
    for _ in range(40):
        if v.yes_no_visible():
            confirm_yes(); break
        v.tap("a", 3, 12)
    for _ in range(12):
        v.tap("b", 4, 20)
        if p1.script_idle():
            break
    mash_text(tag="mart exit")
    log(f"bought {qty} x {name}: money {m0} -> {money()}")
    need(money() < m0, "mart: money spent")


def _bneed(fatal, cond, msg):
    if fatal:
        need(cond, msg)
    elif not cond:
        dump_screen(msg)
        raise _BagMiss(msg)


class _BagMiss(Exception):
    pass


def _bag_cursor_to_item(item_id, name, fatal=True):
    """Items pocket, cursor on item_id by its list index (the screen decoder can't read every
    4-glyph name, e.g. 厲害傷藥)."""
    for _ in range(6):
        if M(A("wCurPocket")) == 0:
            break
        v.tap("right", 4, 30); p1.settle(10)
    _bneed(fatal, M(A("wCurPocket")) == 0, f"bag: items pocket for {name}")
    ids = [i for i, _n in p1.bag_pocket(v.addr("wNumItems"))]
    _bneed(fatal, item_id in ids, f"bag: {name} in the items pocket {ids}")
    idx = ids.index(item_id)
    sel = lambda: M(A("wMenuCursorY")) + M(A("wMenuScrollPosition"))   # live list cursor
    same = 0
    for _ in range(4 * len(ids) + 12):      # taps can be dropped: go up until it stops moving
        a = sel(); v.tap("up", 4, 16); p1.settle(6)
        same = same + 1 if sel() == a else 0
        if same >= 3:
            break
    top = sel()
    for _ in range(4 * idx + 12):
        if sel() - top >= idx:
            break
        v.tap("down", 4, 16); p1.settle(6)
    _bneed(fatal, sel() - top == idx, f"bag cursor on {name} (index {sel() - top}, want {idx})")


def use_healing_items(frac=0.6, max_uses=6):
    """While the lead's HP < frac, use (Super) Potions from the bag through the menus."""
    used = 0
    while used < max_uses:
        lv, hp, mhp, _, _ = party()
        if hp >= mhp * frac:
            break
        if hp == 0:
            # a fainted lead needs a Revive (play_round1_m2.heal_team), not a potion
            log("lead fainted: no potion use")
            return False
        items = dict(p1.bag_pocket(v.addr("wNumItems")))
        pick = next((i for i in (0x12, 0x11, 0x10) if items.get(i)), None)
        if pick is None:
            log("no healing items left")
            return False
        name = ITEM_ZH[pick]
        # a step into grass may have started a wild battle just before the menu opens, or a
        # trainer may have spotted the player (his intro text is up): finish that first
        for _ in range(8):
            if M(A("wBattleMode")):
                fight_battle(allow_loss=ALLOW_LOSS)
            elif not p1.script_idle():
                mash_text(max_frames=600, tag="before the pack")
            else:
                break
            p1.settle(30)
        for _ in range(3):
            p1.settle(20)
            if M(A("wBattleMode")):
                fight_battle(allow_loss=ALLOW_LOSS)
                p1.settle(30)
                continue
            v.tap("start", 4, 30); p1.settle(10)
            if M(A("wBattleMode")):
                fight_battle(allow_loss=ALLOW_LOSS)
                p1.settle(30)
                continue
            break
        lv, hp, mhp, _, _ = party()
        if hp >= mhp * frac:
            v.tap("b", 4, 30); p1.settle(20)
            break
        need(p1.pack_from_start(), "start menu: pack")
        p1.settle(30)
        _bag_cursor_to_item(pick, name)
        v.tap("a", 4, 30); p1.settle(10)
        need(p1.menu_select("使用"), "bag: use")
        p1.settle(40)
        v.tap("a", 4, 60)                # first party mon
        for _ in range(30):
            v.tap("a", 3, 12)
            if party()[1] > hp:
                break
        # party screen -> bag -> start menu -> field. The bag isn't a script and B presses are
        # eaten while the HP bar fills: press until no menu text is left on screen
        menu_words = ("道具", "重要", "背包", "使用", "取消", "寶可夢", "圖鑑", "設定", "回復")
        clean = 0
        for k in range(40):
            v.tap("b", 4, 16)
            txt = "".join(p1.screen_text())
            clean = clean + 1 if (p1.script_idle() and not any(w in txt for w in menu_words)) else 0
            if k >= 3 and clean >= 2:
                break
        p1.settle(20)
        used += 1
        log(f"used {name}: HP {hp} -> {party()[1]}/{mhp}")
        need(party()[1] > hp, f"{name} restored HP")
    return True


def play_slice2_allow_loss(on):
    global ALLOW_LOSS
    ALLOW_LOSS = on


def route3_whiteout_recover():
    """Lost on Route 3 (one Pikachu vs eight trainers): the whiteout puts us in the Pewter
    Pokecenter healed; walk back to Route 3 (input only). Beaten trainers stay beaten."""
    log(f"whited out on Route 3: recovering from the Pewter Pokecenter")
    for _ in range(40):
        if v.loc()[0:2] == key("PEWTER_POKECENTER_1F") and p1.script_idle():
            break
        mash_text(max_frames=300, tag="whiteout")
    need(v.loc()[0:2] == key("PEWTER_POKECENTER_1F"), f"whiteout -> Pewter Pokecenter, at {v.loc()}")
    STATS["whiteouts"] = STATS.get("whiteouts", 0) + 1
    exit_bottom("PEWTER_CITY")
    v.walk_to(34, 17)
    push_until_map("right", "ROUTE_3", tries=10)
    need(v.wait_map(*key("ROUTE_3"), timeout=600), f"route 3 again, at {v.loc()}")
    v.tick(60)


def seg2_route3():
    """Round 1 east of Pewter: Route 3 (8 Yellow trainers), Mt. Moon (no Silver), Route 4 lass."""
    load("s18_brock")
    for x in (4, 5, 4):             # the follower can be standing on the mat
        v.walk_to(x, 12)
        if push_until_map("down", "PEWTER_CITY", tries=2):
            break
    need(v.wait_map(*key("PEWTER_CITY"), timeout=10), "gym exit")
    v.tick(60)
    enter_door(13, 25, "PEWTER_POKECENTER_1F")
    heal_at_center("PEWTER_POKECENTER_1F", "PEWTER_CITY")
    # Super Potions for Route 3 / Mt. Moon (one Pikachu, no Pokecenter until Cerulean)
    enter_door(23, 17, "PEWTER_MART")
    buy_items((1, 3), "傷藥", 10)  # Yellow Pewter Mart stock has no Super Potion
    exit_bottom("PEWTER_CITY")
    v.walk_to(34, 17)
    push_until_map("right", "ROUTE_3", tries=10)
    need(v.wait_map(*key("ROUTE_3"), timeout=600), f"route 3, at {v.loc()}")
    v.tick(60)
    v.shot("s3_route3_arrive")
    nlog0 = len(STATS.get("trainer_log", []))
    for x, y, ev, n, mon, lvl in ROUTE3_PLAN:
        use_healing_items(0.5)
        for _try in range(3):
            try:
                play_slice2_allow_loss(True)
                ok = interact(x, y, tag=f"route3 trainer {x},{y}")
            except Fainted:
                ok = False
                route3_whiteout_recover()
            finally:
                play_slice2_allow_loss(False)
            if p1.event_set(ev):
                break
            log(f"route 3 trainer {(x, y)} not beaten yet (try {_try}), at {where()}")
        log(f"route 3 trainer {(x, y)} ok={ok} beaten={p1.event_set(ev)} at {where()}")
        need(p1.event_set(ev), f"route 3 trainer at {(x, y)} beaten ({ev})")
    seen = STATS.get("trainer_log", [])[nlog0:]
    want = [(sz, species_id(mon), lv) for _, _, _, sz, mon, lv in [(0, 0, 0, a, b, c) for _, _, _, a, b, c in ROUTE3_PLAN]]
    got = sorted((sz, sp, lv) for cls, sz, sp, lv in seen)
    log(f"route 3 battles (party size, first species, first level): {got}")
    need(got == sorted(want), f"Route 3 parties are Yellow's: wanted {sorted(want)}")
    need(max(lv for _, _, lv in got) <= 14, "no Crystal-level trainer on Route 3")
    # information NPC and the sign
    interact(53, 3, tag="route3 nerd")
    v.shot("s3_route3_nerd")
    interact(49, 13, tag="route3 sign")
    use_healing_items(0.8)
    save("s20_route3_done")
    # Mt. Moon and Route 4 moved to play_round1.py (seg3_mtmoon, seg3_route4)


def talk_everyone(tag):
    """Talk to every NPC in the current map (follower_check before/after each)."""
    for x, y in sorted(live_npcs()):
        interact(x, y, tag=f"{tag} {x},{y}")


def seg2_sweep():
    """The user's follower-sprite repro: talk to everyone in the Viridian houses, leave, walk
    around town, read every sign; after each step every object's VRAM tiles must be its own."""
    load("s13_route2_grind")
    if not p1.walk_off_robust("S", prefer_x=8, tries=8):
        v.fail("route 2 -> viridian")
    need(v.loc()[0:2] == key("VIRIDIAN_CITY"), f"viridian, got {v.loc()}")
    v.tick(60)
    signs = [(17, 17), (19, 1), (21, 29), (30, 19), (24, 25), (27, 7)]
    n_talk = 0
    for hx, hy, const in [(21, 9, "VIRIDIAN_NICKNAME_SPEECH_HOUSE"), (21, 15, "VIRIDIAN_SCHOOL_HOUSE")]:
        enter_door(hx, hy, const)
        v.shot(f"s2_sweep_{const.lower()}")
        n_talk += len(live_npcs())
        talk_everyone(const.lower())
        exit_bottom("VIRIDIAN_CITY", xs=(3, 2, 4))
        v.tick(60)
        follower_check("after " + const)
        for sx, sy in signs[:3]:
            interact(sx, sy, tag=f"sign {sx},{sy}")
    for sx, sy in signs:
        interact(sx, sy, tag=f"sign {sx},{sy}")
    for x, y in sorted(live_npcs()):
        interact(x, y, tag=f"viridian npc {x},{y}")
    # Pallet: the neighbor's house (Daisy) and both town signs -- the other half of
    # the user's "follower becomes the last NPC" / garbled-sign screenshots.
    if not p1.walk_off_robust("S", prefer_x=19, tries=10):
        v.fail("viridian -> route 1")
    need(v.loc()[0:2] == key("ROUTE_1"), f"route 1, got {v.loc()}")
    if not p1.walk_off_robust("S", prefer_x=10, tries=10):
        v.fail("route 1 -> pallet")
    need(v.loc()[0:2] == key("PALLET_TOWN"), f"pallet, got {v.loc()}")
    v.tick(60)
    enter_door(13, 5, "BLUES_HOUSE")
    v.shot("s2_sweep_blues_house")
    n_talk += len(live_npcs())
    talk_everyone("blues house")
    exit_bottom("PALLET_TOWN", xs=(3, 2, 4))
    v.tick(60)
    follower_check("after BLUES_HOUSE")
    for sx, sy, tag in ((7, 9, "pallet sign"), (3, 5, "reds sign"), (13, 13, "lab sign"), (11, 5, "blues sign")):
        interact(sx, sy, tag=tag)
    follower_check("sweep end")
    log(f"sweep: house NPCs talked to {n_talk}, signs {len(signs)+4}, audits {p1.STATS_AUDIT.get('checks')}")
    v.shot("s2_sweep_end")

if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        print("  Pokemon pic without colour:", p1.COLOUR_FAIL)
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if ORPHANS:
        print("  stray tiles:", ORPHANS)
