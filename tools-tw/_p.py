import sys; sys.argv=[sys.argv[0]]
import verify_slice1 as v
pb=v.pb
with open('/workspace/ktw-states/s12_route2.state','rb') as f: pb.load_state(f)
m=lambda a: pb.memory[a]
print("lvl",m(0xdcfe),"hp",m(0xdd01)*256+m(0xdd02),"/",m(0xdd03)*256+m(0xdd04),"moves",[m(0xdce1+i) for i in range(4)],"pp",[m(0xdcf6+i) for i in range(4)])
print("money", hex(m(0xd84e)),hex(m(0xd84f)),hex(m(0xd850)), "items",[m(0xd892+i) for i in range(12)])
print("balls",[m(0xd8d7+i) for i in range(8)])
