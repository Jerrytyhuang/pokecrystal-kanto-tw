#!/usr/bin/env python3
"""Screenshot the clock-intro dialogue (「現在是10點」「0分」) for before/after grids."""
import play_slice1 as p1
v, pb = p1.v, p1.pb
n = 0
def look():
    global n
    rows = p1.screen_text()
    if any("點" in r or "分" in r for r in rows[-4:]) and n < 6:
        v.tick(30)
        v.shot(f"clock_{n}"); n += 1

for i in range(80):
    pb.button("start", 4); v.tick(8)
    pb.button("a", 4); v.tick(12)
    look()
for i in range(400):
    if v.name_menu_visible():
        break
    rows = p1.screen_text()
    if any("點" in r or "分" in r for r in rows[-4:]) and n < 6:
        v.tick(40)
        v.shot(f"clock_{n}"); n += 1
        for _ in range(3):
            pb.button("a", 4); v.tick(40)
    pb.button("a", 4); v.tick(22)
print("clock shots", n)
