import play_slice2 as s2
v=s2.v; M=s2.M; A=s2.A; pb=s2.pb
def run(seq):
    s2.load("s16_pewter")
    for d in seq:
        pb.button_press(d)
        for f in range(16):
            pb.tick()
            if pb.register_file.SP < 0xc000:
                pb.button_release(d); v.shot("dbg_crash"); return f"CRASH stepping {d} from {last} frame {f} scy={pb.memory[0xff42]}"
        pb.button_release(d)
        for f in range(8): pb.tick()
        last=v.loc()
        print(' ',d,last)
    return "ok"
last=None
print(run(["up"]*8))
