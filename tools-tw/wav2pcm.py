#!/usr/bin/env python3
"""Convert a 22050 Hz 8-bit mono WAV into pret pokeyellow's 1-bit packed PCM format
(8 samples per byte, MSB first, sample > 0x80 -> 1). Our own reimplementation of the
format pret's tools/pcm produces, so the build only needs the WAV sources.
Usage: wav2pcm.py in.wav out.pcm"""
import struct, sys


def wav2pcm(data):
    assert data[:4] == b"RIFF" and data[8:12] == b"WAVE", "not a RIFF/WAVE file"
    riff = struct.unpack_from("<I", data, 4)[0] + 8
    i = 12
    samples = None
    while i < riff:
        cid, size = data[i:i + 4], struct.unpack_from("<I", data, i + 4)[0]
        i += 8
        if cid == b"fmt ":
            fmt, ch, rate = struct.unpack_from("<HHI", data, i)
            bits = struct.unpack_from("<H", data, i + 14)[0]
            assert (fmt, ch, rate, bits) == (1, 1, 22050, 8), "need 22050 Hz 8-bit mono PCM"
        elif cid == b"data":
            samples = data[i:i + size]
            break
        i += size
    assert samples, "no samples"
    out = bytearray((len(samples) + 7) // 8)
    for k, s in enumerate(samples):
        if s > 0x80:
            out[k // 8] |= 0x80 >> (k % 8)
    return bytes(out)


if __name__ == "__main__":
    src, dst = sys.argv[1:3]
    open(dst, "wb").write(wav2pcm(open(src, "rb").read()))
