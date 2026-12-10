import sys
seg = sys.argv[1]
import play_surfpika as P
P.load(seg)
print("PROBE loc", P.v.loc(), "state", P.player_state(), "tile", P.M(P.v.addr("wPlayerTileCollision")), "sprite", P.M(P.v.addr("wPlayerSprite")))
