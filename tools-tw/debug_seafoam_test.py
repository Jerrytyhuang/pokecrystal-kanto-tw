import sys; sys.path.insert(0, "/workspace/pokecrystal-kanto-tw/tools-tw"); sys.argv=["x","none"]
import play_round1 as r
import play_slice1 as p1
from play_slice2 import v, load, pb, interact
import debug_tp as d
import play_slice2; play_slice2.pika_power_check = lambda *a, **k: None
load("s9_dex")
d.strong_lead(); d.wr("wRepelEffect", 250); d.all_badges(); d.set_move(2, 57); d.set_move(3, 70)  # SURF, STRENGTH
print("tp", d.teleport("SEAFOAM_ISLANDS_1F_G1", 18, 11))
v.shot("sf_1f")
# use strength on boulder above
v.hold("up", 4); v.tick(10)
for i in range(12):
    v.tap("a", 3, 30)
v.tick(60); v.shot("sf_strength")
for i in range(4):
    v.step_dir(0, -1); v.tick(20); print("push up", v.loc())
v.shot("sf_pushed")
v.step_dir(1,0); v.step_dir(0,-1); print("at", v.loc())
v.step_dir(-1,0); v.tick(30)
for i in range(10): v.tap("a",3,30)
v.tick(60); v.shot("sf_fell")
print("hole1 filled", p1.event_set("EVENT_SEAFOAM_1F_HOLE1_FILLED_G1"), "b1 gone", p1.event_set("EVENT_SEAFOAM_1F_BOULDER1_GONE_G1"), v.loc())
# walk into hole 1 now? it is filled -> boulder gone; player falls through hole 1
v.walk_to(18,6); v.step_dir(-1,0); v.tick(200); print("after hole", v.loc()); v.shot("sf_b1f")
