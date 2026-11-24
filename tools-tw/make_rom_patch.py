#!/usr/bin/env python3
"""Build IPS and BPS patches of pokecrystal.gbc against the official US Crystal ROM."""
from __future__ import annotations

import struct
import sys
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
# Do not require the stock ROM inside the repo. Pass it as argv or /tmp.
STOCK_CANDIDATES = [
    Path(sys.argv[1]) if len(sys.argv) > 1 else None,
    Path("/tmp/pokecrystal-stock-v10.gbc"),
]
EXPECTED_STOCK = "f4cd194bdee0d04ca4eac29e09b8e4e9d818c133"


def sha1(data: bytes) -> str:
    import hashlib
    return hashlib.sha1(data).hexdigest()


def write_ips(src: bytes, dst: bytes, path: Path) -> None:
    assert len(src) == len(dst)
    out = bytearray(b"PATCH")
    n = len(dst)
    i = 0
    while i < n:
        if src[i] == dst[i]:
            i += 1
            continue
        start = i
        i += 1
        while i < n and src[i] != dst[i] and (i - start) < 0xFFFF:
            i += 1
        # IPS offset is 3 bytes; avoid the literal EOF address 0x454F46 as an offset
        offset = start
        chunk = dst[start:i]
        if offset == 0x454F46:
            # split so we never write "EOF" as a record offset
            out += b"\x45\x4F\x45" + struct.pack(">H", 1) + bytes([chunk[0]])
            chunk = chunk[1:]
            offset += 1
            if not chunk:
                continue
        out += offset.to_bytes(3, "big") + struct.pack(">H", len(chunk)) + chunk
    out += b"EOF"
    path.write_bytes(out)


def encode_varint(n: int) -> bytes:
    """BPS number encoding (beat/Flips spec): the LAST byte has bit 7 set,
    continuation bytes have it clear, with the usual "minus one" carry."""
    out = bytearray()
    while True:
        x = n & 0x7F
        n >>= 7
        if n == 0:
            out.append(0x80 | x)
            return bytes(out)
        out.append(x)
        n -= 1


def write_bps(src: bytes, dst: bytes, path: Path, metadata: bytes = b"") -> None:
    # Simple encoder: SourceRead for matches, TargetRead for diffs.
    body = bytearray()
    i = 0
    n = len(dst)
    slen = len(src)
    while i < n:
        if i < slen and src[i] == dst[i]:
            j = i + 1
            while j < n and j < slen and src[j] == dst[j]:
                j += 1
            length = j - i
            body.append(((length - 1) << 2) | 0) if False else None
            # command: (length-1) << 2 | action; action 0 = SourceRead
            # varint encode the whole command
            body += encode_varint(((length - 1) << 2) | 0)
            i = j
        else:
            j = i + 1
            while j < n and (j >= slen or src[j] != dst[j]):
                j += 1
            length = j - i
            body += encode_varint(((length - 1) << 2) | 1)  # TargetRead
            body += dst[i:j]
            i = j

    header = bytearray(b"BPS1")
    header += encode_varint(len(src))
    header += encode_varint(len(dst))
    header += encode_varint(len(metadata))
    header += metadata
    patch = header + body
    patch += struct.pack("<I", zlib.crc32(src) & 0xFFFFFFFF)
    patch += struct.pack("<I", zlib.crc32(dst) & 0xFFFFFFFF)
    patch += struct.pack("<I", zlib.crc32(patch) & 0xFFFFFFFF)
    path.write_bytes(patch)


def main() -> int:
    stock_path = next((p for p in STOCK_CANDIDATES if p and p.exists()), None)
    if not stock_path:
        print("Stock US Crystal ROM not found (needed only to build patches).", file=sys.stderr)
        return 1
    src = stock_path.read_bytes()
    dst = (ROOT / "pokecrystal.gbc").read_bytes()
    h = sha1(src)
    if h != EXPECTED_STOCK:
        print(f"Stock SHA1 {h} != {EXPECTED_STOCK}", file=sys.stderr)
        return 1
    outdir = ROOT / "patches"
    outdir.mkdir(exist_ok=True)
    ips = outdir / "pokecrystal-kanto-tw.ips"
    bps = outdir / "pokecrystal-kanto-tw.bps"
    write_ips(src, dst, ips)
    write_bps(src, dst, bps, metadata=b"pokecrystal-kanto-tw")
    print("stock", h)
    print("patched", sha1(dst))
    print("wrote", ips, ips.stat().st_size)
    print("wrote", bps, bps.stat().st_size)
    return 0


if __name__ == "__main__":
    sys.exit(main())
