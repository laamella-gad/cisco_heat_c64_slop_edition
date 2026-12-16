#!/usr/bin/env python3
"""Compare a 64tass --intel-hex output with a reference binary.

usage: check_hex.py out.hex reference [start-end@src ...]

Every byte the assembler emitted must equal the reference byte at the same
address. A .prg reference is addressed from its load address, any other file
from $0000. A map start-end@src (hex) says that addresses start-end were
taken from reference address src (a code part copied elsewhere before it ran).
"""
import sys


def read_hex(path):
    mem, base = {}, 0
    for line in open(path):
        line = line.strip()
        if not line.startswith(":"):
            continue
        raw = bytes.fromhex(line[1:])
        count, addr, kind = raw[0], raw[1] << 8 | raw[2], raw[3]
        data = raw[4:4 + count]
        if kind == 0:
            for i, b in enumerate(data):
                mem[base + addr + i] = b
        elif kind == 4:
            base = (data[0] << 8 | data[1]) << 16
    return mem


def main():
    hexfile, ref = sys.argv[1], sys.argv[2]
    maps = []
    for m in sys.argv[3:]:
        span, src = m.split("@")
        start, end = (int(x, 16) for x in span.split("-"))
        maps.append((start, end, int(src, 16)))
    data = open(ref, "rb").read()
    load = 0
    if ref.endswith(".prg"):
        load, data = data[0] | data[1] << 8, data[2:]
    differ = 0
    mem = read_hex(hexfile)
    for addr, b in sorted(mem.items()):
        src = addr
        for start, end, s in maps:
            if start <= addr <= end:
                src = s + addr - start
                break
        i = src - load
        if not 0 <= i < len(data) or data[i] != b:
            if differ < 10:
                print(f"{hexfile}: ${addr:04x} differs")
            differ += 1
    print(f"{hexfile}: {len(mem)} bytes, {differ} differ")
    sys.exit(1 if differ else 0)


if __name__ == "__main__":
    main()
