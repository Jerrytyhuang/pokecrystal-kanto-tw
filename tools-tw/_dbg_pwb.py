import play_slice2 as s2
v=s2.v; M=s2.M; A=s2.A; pb=s2.pb
s2.load("s16_pewter")
fr=0
log=[]
for d in ["up"]*8:
    pb.button_press(d)
    for f in range(18):
        pb.tick(); fr+=1
        r=pb.register_file
        log.append((fr,d,v.loc()[2:4],hex(r.PC),hex(r.SP),M(0xff9d), pb.memory[0xff42]))
        if r.SP < 0xc000: break
    pb.button_release(d)
    if r.SP < 0xc000: break
    for f in range(6):
        pb.tick(); fr+=1
        r=pb.register_file
        log.append((fr,'-',v.loc()[2:4],hex(r.PC),hex(r.SP),M(0xff9d), pb.memory[0xff42]))
        if r.SP < 0xc000: break
    if r.SP < 0xc000: break
for l in log[-30:]: print(l)
