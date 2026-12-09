"""Tiny PyBoy-compatible shim over mgba_server (headless libmgba).

Implements just the subset of the PyBoy API used by the kanto-tw harness:
button/tick/memory/frame_count/save_state/load_state/screen.image/register_file.PC/stop.
"""
import os, subprocess, tempfile
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
KEYS = {"a": 0, "b": 1, "select": 2, "start": 3, "right": 4, "left": 5, "up": 6, "down": 7}


class _Mem:
    def __init__(self, gb):
        self.gb = gb

    def __getitem__(self, k):
        if isinstance(k, tuple):
            bank, a = k
            return self.gb._r8(a, bank)
        return self.gb._r8(k, -1)

    def __setitem__(self, k, v):
        bank, a = k if isinstance(k, tuple) else (-1, k)
        self.gb._cmd(f"w8 {a} {bank} {v}")


class _Regs:
    def __init__(self, gb):
        self.gb = gb

    @property
    def PC(self):
        return int(self.gb._cmd("pc"))


class _Screen:
    def __init__(self, gb):
        self.gb = gb

    @property
    def image(self):
        self.gb.p.stdin.write(b"shot\n"); self.gb.p.stdin.flush()
        data = self.gb.p.stdout.read(160 * 144 * 4)
        return Image.frombytes("RGBA", (160, 144), data)


class MGBA:
    def __init__(self, rom, window=None, symbols=None, ram_file=None, **kw):
        self.tmp = tempfile.mkdtemp(prefix="mgba")
        sav = ""
        if ram_file is not None:
            data = ram_file.read()
            if data:
                sav = os.path.join(self.tmp, "in.sav")
                open(sav, "wb").write(data)
        self.p = subprocess.Popen([os.environ.get("KTW_SERVER") or os.path.join(HERE, "mgba_server"), str(rom), sav],
                                  stdin=subprocess.PIPE, stdout=subprocess.PIPE)
        self._pages = {}
        self.memory = _Mem(self)
        self.register_file = _Regs(self)
        self.screen = _Screen(self)
        self.frame_count = 0
        self.held = {}  # key -> frames remaining
        self.syms = {}
        if symbols and os.path.exists(symbols):
            for line in open(symbols):
                line = line.split(";")[0].strip()
                if not line or " " not in line:
                    continue
                ba, name = line.split(None, 1)
                if ":" not in ba:
                    continue
                b, a = ba.split(":")
                self.syms[name] = (int(b, 16), int(a, 16))

    def _cmd(self, s):
        if not s.startswith(("r8 ", "rd ", "pc")):
            self._pages = {}   # memory may change: run / w8 / sload / watch
        self.p.stdin.write((s + "\n").encode()); self.p.stdin.flush()
        return self.p.stdout.readline().decode().strip()

    def _r8(self, a, seg):
        # read whole 256-byte pages (one round trip) and keep them until the emulator runs
        # or memory is written; I/O and OAM ($FE00+) are always read directly.
        if a >= 0xFE00:
            return int(self._cmd(f"r8 {a} {seg}"))
        key = (a >> 8, seg)
        page = self._pages.get(key)
        if page is None:
            page = self._pages[key] = bytes.fromhex(self._cmd(f"rd {a & 0xFF00} {seg} 256"))
        return page[a & 0xFF]

    def set_emulation_speed(self, s):
        pass

    def symbol_lookup(self, name):
        if name not in self.syms:
            raise ValueError(name)
        return self.syms[name]

    def button(self, name, delay=1):
        self.held[KEYS[name]] = max(1, delay)

    def button_press(self, name):
        self.held[KEYS[name]] = 1 << 30

    def button_release(self, name):
        self.held.pop(KEYS[name], None)

    def tick(self, count=1, render=True, sound=False):
        while count > 0:
            mask = 0
            for k in self.held:
                mask |= 1 << k
            # run as many frames as possible with the same key mask
            n = count
            if self.held:
                n = min(n, min(self.held.values()))
            r = self._cmd(f"run {n} {mask}")
            self.frame_count += n
            count -= n
            for k in list(self.held):
                self.held[k] -= n
                if self.held[k] <= 0:
                    del self.held[k]
        return True

    SRAM_MAGIC = b"KTWSRAM1"

    def save_state(self, f):
        # mGBA's raw state has no cart RAM: append it, so a checkpoint after an in-game save
        # (the Hall of Fame) continues from that save in the next segment, as in PyBoy
        path = os.path.join(self.tmp, "st")
        self._cmd(f"ssave {path}")
        f.write(open(path, "rb").read())
        sp = os.path.join(self.tmp, "st.sram")
        self._cmd(f"sram {sp}")
        sram = open(sp, "rb").read()
        f.write(sram + self.SRAM_MAGIC + len(sram).to_bytes(4, "little"))

    def load_state(self, f):
        data = f.read()
        sram = None
        if data[-12:-4] == self.SRAM_MAGIC:
            n = int.from_bytes(data[-4:], "little")
            sram = data[-12 - n:-12]
            data = data[:-12 - n]
        path = os.path.join(self.tmp, "st")
        open(path, "wb").write(data)
        if sram is not None:
            sp = os.path.join(self.tmp, "st.sram")
            open(sp, "wb").write(sram)
            self._cmd(f"srestore {sp}")
        self._cmd(f"sload {path}")
        self.held.clear()

    def stop(self, save=True, ram_file=None):
        if ram_file is not None:
            path = os.path.join(self.tmp, "out.sav")
            self._cmd(f"sram {path}")
            ram_file.write(open(path, "rb").read())
        try:
            self.p.stdin.write(b"quit\n"); self.p.stdin.flush()
            self.p.wait(5)
        except Exception:
            self.p.kill()
