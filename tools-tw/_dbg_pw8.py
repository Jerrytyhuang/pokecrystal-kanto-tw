import play_slice2 as s2
v=s2.v; M=s2.M; A=s2.A; pb=s2.pb
mo=A("wMapObjects")
def run(seq, kill=()):
    s2.load("s16_pewter")
    for k in kill:
        pb.memory[mo+k*16+1]=0
    for d in seq:
        pb.button_press(d)
        for f in range(18):
            pb.tick()
            if pb.register_file.PC in range(0x38,0x40):
                pb.button_release(d); return f"CRASH {kill} at {v.loc()}"
        pb.button_release(d)
        for f in range(6): pb.tick()
    return f"ok {kill} {v.loc()}"
s2.load("s16_pewter")
for k in range(1,8): print(k, [hex(M(mo+k*16+i)) for i in range(4)])
for kill in [(),(1,),(2,),(3,),(4,),(5,),(2,4)]:
    print(run(["up"]*8, kill))
