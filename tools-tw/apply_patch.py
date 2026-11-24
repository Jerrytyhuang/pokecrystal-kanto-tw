#!/usr/bin/env python3
"""Apply an IPS or BPS patch (independent of make_rom_patch.py) and check it.

usage: apply_patch.py STOCK.gbc PATCH.(ips|bps) OUT.gbc
BPS source/target/patch CRC32s are verified as the format requires.
"""
import sys, zlib, hashlib


def apply_ips(src: bytes, p: bytes) -> bytes:
    assert p[:5] == b"PATCH", "not an IPS file"
    out = bytearray(src)
    i = 5
    while p[i:i + 3] != b"EOF":
        off = int.from_bytes(p[i:i + 3], "big"); size = int.from_bytes(p[i + 3:i + 5], "big"); i += 5
        if size == 0:  # RLE record
            n = int.from_bytes(p[i:i + 2], "big"); val = p[i + 2]; i += 3
            data = bytes([val]) * n
        else:
            data = p[i:i + size]; i += size
        if off + len(data) > len(out):
            out.extend(b"\0" * (off + len(data) - len(out)))
        out[off:off + len(data)] = data
    return bytes(out)


def apply_bps(src: bytes, p: bytes) -> bytes:
    assert p[:4] == b"BPS1", "not a BPS file"
    assert zlib.crc32(p[:-4]) == int.from_bytes(p[-4:], "little"), "patch CRC mismatch"
    pos = 4

    def num():
        nonlocal pos
        data, shift = 0, 1
        while True:
            x = p[pos]; pos += 1
            data += (x & 0x7F) * shift
            if x & 0x80:
                return data
            shift <<= 7
            data += shift

    ssize, tsize, msize = num(), num(), num()
    pos += msize
    assert ssize == len(src), "source size mismatch"
    assert zlib.crc32(src) == int.from_bytes(p[-12:-8], "little"), "source CRC mismatch"
    out = bytearray(); srel = trel = 0
    end = len(p) - 12
    while pos < end:
        d = num(); cmd, length = d & 3, (d >> 2) + 1
        if cmd == 0:
            out += src[len(out):len(out) + length]
        elif cmd == 1:
            out += p[pos:pos + length]; pos += length
        elif cmd == 2:
            o = num(); srel += (-1 if o & 1 else 1) * (o >> 1)
            out += src[srel:srel + length]; srel += length
        else:
            o = num(); trel += (-1 if o & 1 else 1) * (o >> 1)
            for _ in range(length):
                out.append(out[trel]); trel += 1
    assert len(out) == tsize, "target size mismatch"
    assert zlib.crc32(out) == int.from_bytes(p[-8:-4], "little"), "target CRC mismatch"
    return bytes(out)


if __name__ == "__main__":
    src = open(sys.argv[1], "rb").read(); patch = open(sys.argv[2], "rb").read()
    out = apply_bps(src, patch) if patch[:4] == b"BPS1" else apply_ips(src, patch)
    open(sys.argv[3], "wb").write(out)
    print(hashlib.sha1(out).hexdigest(), sys.argv[3])
