import play_slice2 as s2
v=s2.v; M=s2.M; A=s2.A; pb=s2.pb
s2.load("s16b_museum")
print(v.walk_to(7,6), v.loc())
hist=[]
pb.button_press("down")
for f in range(400):
    pb.tick()
    r=pb.register_file
    hist.append((f, v.loc()[:4], hex(r.PC), hex(r.SP), M(0xff9d), hex(pb.memory[0xff40])))
    if f==20: pb.button_release("down")
    if r.SP < 0xc000 or r.PC in range(0x38,0x40): break
for h in hist[-25:]: print(h)
v.shot("dbg_mu")
