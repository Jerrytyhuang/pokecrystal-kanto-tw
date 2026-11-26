import play_slice2 as s2
v=s2.v; M=s2.M; A=s2.A; pb=s2.pb
s2.load("s16_pewter")
hits=[]
def cb(ctx):
    r=pb.register_file
    if len(hits)<3:
        hits.append((hex(r.SP), [hex(M(r.SP+i)|M(r.SP+i+1)<<8) for i in range(0,16,2)], hex(M(0xff9d)), hex(r.A),hex(r.HL), hex(r.D<<8|r.E), hex(r.B<<8|r.C)))
pb.hook_register(0, 0x38, cb, None)
for d in ["up"]*8:
    pb.button_press(d)
    for f in range(18): pb.tick()
    pb.button_release(d)
    for f in range(6): pb.tick()
    if hits: break
for h in hits: print(h)
