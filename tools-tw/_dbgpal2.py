import sys; sys.path.insert(0,'.')
import survey_ui as su, play_slice1 as p1
v,pb=p1.v,p1.pb
def pals(kind=0xFF68):
    out=[]
    for pal in range(8):
        cols=[]
        for c in range(4):
            idx=pal*8+c*2
            pb.memory[0xFF68 if kind==0xFF68 else 0xFF6A]=idx
            lo=pb.memory[0xFF69 if kind==0xFF68 else 0xFF6B]
            pb.memory[0xFF68 if kind==0xFF68 else 0xFF6A]=idx+1
            hi=pb.memory[0xFF69 if kind==0xFF68 else 0xFF6B]
            cols.append("%04x"%(lo|hi<<8))
        out.append(" ".join(cols))
    return out
def show(tag):
    ab=v.addr("wAttrmap")
    print("==",tag)
    for y in range(0,8):
        print(" ".join("%02x"%pb.memory[ab+y*20+x] for x in range(20)))
    for i,p in enumerate(pals()): print("BG",i,p)
su.boot_continue()
v.tap("start",4,30); p1.settle(40)
assert p1.menu_select("寶可夢"); p1.settle(40)
show("party")

v.tap("a",4,30); p1.settle(20)
p1.menu_select("能力") if any("能力" in r for r in p1.screen_text()) else p1.menu_select("強弱")
ab=v.addr("wAttrmap")
last=None
for i in range(200):
    v.tick(2)
    cur=(pb.memory[ab+0],pb.memory[ab+3*20+3],pb.memory[v.addr("wTilemap")+3*20+3])
    if cur!=last: print(i,cur, v.loc()[0:2]); last=cur
