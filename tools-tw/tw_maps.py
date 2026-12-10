#!/usr/bin/env python3
"""Translate Crystal map texts (maps/<Map>.asm) from tools-tw/tw_maps/<Map>.tw.

.tw lines:  Label = 中文|下一段/強制換行     (same wrapping rules as gen1_src.py:
18 columns, `|` = new paragraph, `/` = forced line break).  `#` lines are comments.
A label's block (from `Label:` up to its terminator) is rewritten; the original
terminator (done / prompt / text_end ...) is kept.  Blocks that use text_ram /
text_decimal etc. may embed them as {ram wStringBuffer3} / {dec wX, 2, 5} at a
paragraph start or end (they get their own lines).
  tw_maps.py dump Map      print the English blocks as a .tw skeleton
  tw_maps.py apply [Map..] apply (default: every .tw file)       idempotent
"""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools-tw"))
from gen1_src import wrap  # noqa: E402

TEXT_CMDS = ("text", "line", "cont", "para", "next")
END_CMDS = ("done", "prompt", "text_end", "text_promptbutton", "text_waitbutton")
BLOCK_RE = re.compile(r"(?m)^(\w+):\n((?:\t(?:text|line|cont|para|next|text_ram|text_decimal|text_start|text_promptbutton|text_waitbutton|text_end|done|prompt|text_asm|sound_\w+|text_pause|text_dots|text_today|text_low|text_bcd|text_move|text_box|text_buffer|text_scroll|text_far)\b[^\n]*\n|\n(?=\t))+)")


def blocks(s):
    for m in BLOCK_RE.finditer(s):
        yield m


def english_of(body):
    out, par = [], []
    for l in body.splitlines():
        l = l.strip()
        if not l:
            continue
        m = re.match(r'(\w+)\s*(?:"(.*)")?\s*(.*)$', l)
        cmd, txt, rest = m.group(1), m.group(2), m.group(3)
        if cmd in ("text", "para") and par:
            out.append(" ".join(par)); par = []
        if txt is not None:
            par.append(txt)
        elif cmd not in END_CMDS:
            par.append("{" + (cmd + " " + rest).strip() + "}")
    if par:
        out.append(" ".join(par))
    return re.sub(r"(\w)- (\w)", r"\1\2", " | ".join(out))


def render(zh, term):
    lines, first = [], True
    for pi, par in enumerate(zh.split("|")):
        par = par.strip()
        pre, post = [], []
        while par.startswith("{"):
            j = par.index("}"); pre.append(par[1:j]); par = par[j + 1:].strip()
        tail = re.search(r"((?:\{[^}]*\})+)$", par)
        if tail:
            post = re.findall(r"\{([^}]*)\}", tail.group(1)); par = par[:tail.start()].strip()
        if pre:
            assert first, "inline commands only at the very start"
        for c in pre:
            lines.append(c)
        wl = wrap(par) if par else []
        for li, l in enumerate(wl):
            if li == 0:
                kw = "text" if first else "para"
            else:
                kw = "line" if li == 1 else "cont"
            lines.append(f'{kw} "{l}"')
        first = False
        for c in post:
            lines.append(c)
            lines.append("text_start")
    if lines and lines[-1] == "text_start":
        lines.pop()
    lines.append(term)
    return "".join("\t" + l + "\n" for l in lines)


def load(path):
    d = {}
    for l in path.read_text(encoding="utf-8").splitlines():
        if not l.strip() or l.startswith("#"):
            continue
        k, v = l.split("=", 1)
        d[k.strip()] = v.strip()
    return d


def apply(name):
    tw = load(ROOT / "tools-tw/tw_maps" / f"{name}.tw")
    p = ROOT / "maps" / f"{name}.asm"
    s = p.read_text(encoding="utf-8")
    done, out, last = set(), [], 0
    for m in blocks(s):
        lab = m.group(1)
        if lab not in tw:
            continue
        body = m.group(2)
        term = body.rstrip("\n").splitlines()[-1].strip()
        if term.split()[0] not in END_CMDS:
            term = "done"
        out.append(s[last:m.start(2)]); out.append(render(tw[lab], term)); last = m.start(2) + len(body.rstrip("\n")) + 1
        done.add(lab)
    out.append(s[last:])
    p.write_text("".join(out), encoding="utf-8")
    miss = set(tw) - done
    if miss:
        print(f"tw_maps: {name}: labels not found: {sorted(miss)}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "dump":
        s = (ROOT / "maps" / f"{sys.argv[2]}.asm").read_text(encoding="utf-8")
        for m in blocks(s):
            e = english_of(m.group(2))
            if re.search(r"[A-Za-z]{2,}", re.sub(r"\{[^}]*\}|<[^>]*>", "", e)):
                print(f"{m.group(1)} = {e}")
    else:
        names = sys.argv[2:] if len(sys.argv) > 2 else None
        names = names or sorted(p.stem for p in (ROOT / "tools-tw/tw_maps").glob("*.tw"))
        sys.exit(max([apply(n) for n in names] + [0]))
