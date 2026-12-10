import sys
import play_surfpika as sp
from play_surfpika import load, log
from play_round1 import party_moves
load(sys.argv[1])
n = sp.M(sp.A("wPartyCount"))
lv = [sp.M(sp.A("wPartyMon1") + 0x30 * i + 0x1f) for i in range(n)]
log("levels %s" % lv)
n = sp.M(sp.A("wPartyCount"))
log("loc %s party %s moves %s" % (sp.where(), sp.party_species(), [party_moves(i) for i in range(n)]))
try:
    c = sp.M(sp.A("wCoins")), sp.M(sp.A("wCoins") + 1)
    log("coins bcd %02x%02x era %s" % (c[0], c[1], sp.M(sp.A("wKantoEra")) if sp.A("wKantoEra") else "?"))
except Exception as e:
    log("coins err %s" % e)
