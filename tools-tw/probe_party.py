import sys
name = sys.argv[1]
import play_round1_m2 as m2
import play_slice1 as p1
p1.load(name)
print("PARTY", m2.team_str(), "moves", [m2.mon(i)["moves"] for i in range(m2.pcount())])
