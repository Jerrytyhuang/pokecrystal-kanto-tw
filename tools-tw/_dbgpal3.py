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

ab=v.addr("wAttrmap")
gb=pb
import re
# press A (stats) and watch (0,0) attr
for _ in range(1):
    v.tap("a", 4, 0)
for k in range(40):
    r=gb._cmd(f"watch {ab} -1 6")
    print(k, r, "sym", end=" ")
    m=re.match(r"hit (\d+) (\d+) (\d+) (\d+)",r)
    if m:
        pc=int(m.group(1)); sp=int(m.group(4)); print(hex(pc), hex(sp), end=" ")
        st=[pb.memory[sp+i] for i in range(24)]
        print(" ".join("%04x"%(st[i]|st[i+1]<<8) for i in range(0,24,2)), "bank", pb.memory[0xFF80+0x00] if False else "", end="")
    print()
