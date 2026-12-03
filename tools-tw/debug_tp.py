"""Debug-only helpers for quick mechanic tests (NOT used by the verification runs):
poke a teleport / flags / moves into a loaded state."""
import play_slice1 as p1
from play_slice2 import v, pb

def wr(name, val):
    a = v.addr(name)
    if 0xD000 <= a < 0xE000:
        pb.memory[1, a] = val
    else:
        pb.memory[a] = val

def set_event(name, on=True):
    i = p1.event_index(name); a = 0xDA72 + i // 8
    pb.memory[1, a] = (pb.memory[1, a] | (1 << (i % 8))) if on else (pb.memory[1, a] & ~(1 << (i % 8)))

def all_badges():
    wr("wJohtoBadges", 0xFF); wr("wKantoBadges", 0xFF)

def set_move(slot, move_id, pp=20):
    a = v.addr("wPartyMon1Moves") + slot
    pb.memory[1, a] = move_id
    pb.memory[1, v.addr("wPartyMon1Moves") + 21 + slot] = pp  # MON_PP = MON_MOVES + 21

def teleport(const, x, y):
    g, n, *_ = v.CONSTS[const]
    wr("wMapGroup", g); wr("wMapNumber", n); wr("wXCoord", x); wr("wYCoord", y)
    wr("wDefaultSpawnpoint", 0xFF)  # SPAWN_N_A
    wr("hMapEntryMethod", 0xF1)     # MAPSETUP_WARP
    wr("wMapStatus", 1)             # MAPSTATUS_ENTER
    v.tick(240)
    return v.loc()

def strong_lead(level=70, hp=250):
    """Debug only: make the lead strong enough to ignore wild battles (big HP, high level)."""
    wr("wPartyMon1Level", level)
    for nm in ("wPartyMon1HP", "wPartyMon1MaxHP"):
        a = v.addr(nm); pb.memory[1, a] = hp >> 8; pb.memory[1, a + 1] = hp & 0xFF
