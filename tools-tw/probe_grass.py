import sys
import play_slice2 as s2
import play_slice1 as p1
import verify_slice1 as v
from play_slice2 import where
p1.load(sys.argv[1])
k = where()[0]
g = v.map_grid(k)
for y, row in enumerate(g):
    print(y, "".join(row))
