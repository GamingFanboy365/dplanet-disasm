#!/usr/bin/env python3
"""Make and apply patches in the BPS format.

    python3 tools/bps.py apply baserom.z64 patches/dinosaur_planet_fixed.bps fixed.z64
    python3 tools/bps.py create old.z64 new.z64 out.bps
"""
import struct
import sys
import zlib
from pathlib import Path

SOURCE_READ, TARGET_READ, SOURCE_COPY, TARGET_COPY = range(4)


def number(n):
    out = bytearray()
    while True:
        low = n & 0x7F
        n >>= 7
        if not n:
            out.append(low | 0x80)
            return bytes(out)
        out.append(low)
        n -= 1


def same(a, i, b, j, limit):
    """How many bytes from a[i] and b[j] on are equal, at most limit."""
    n, step = 0, 1 << 16
    while n < limit:
        k = min(step, limit - n)
        if a[i + n:i + n + k] == b[j + n:j + n + k]:
            n += k
            continue
        while k > 1:
            half = k // 2
            if a[i + n:i + n + half] == b[j + n:j + n + half]:
                n += half
                k -= half
            else:
                k = half
        return n
    return limit


def create(source, target, hints=(), periods=()):
    """hints: (start in target, end, place in source) of parts that were moved.
    periods: lengths of blocks that may stand many times in a row, such as frames of silence."""
    out = bytearray(b"BPS1" + number(len(source)) + number(len(target)) + number(0))
    hints = sorted(hints)
    copied_from = repeated_from = at = pending = 0

    def action(kind, length):
        out.extend(number((length - 1) << 2 | kind))

    def flush():
        nonlocal pending
        if pending:
            action(TARGET_READ, pending)
            out.extend(target[at - pending:at])
            pending = 0

    h = 0
    while at < len(target):
        while h < len(hints) and hints[h][1] <= at:
            h += 1
        end = len(target) if h == len(hints) else hints[h][0] if at < hints[h][0] else hints[h][1]
        moved = hints[h][2] - hints[h][0] if h < len(hints) and at >= hints[h][0] else 0
        place = at + moved
        if place != at and at < len(source) and source[at:at + 32] == target[at:at + 32]:
            place = at
        n = same(source, place, target, at, min(end - at, len(source) - place)) if place < len(source) else 0
        if n >= 8 or (n and n == end - at and not pending):
            flush()
            if place == at:
                action(SOURCE_READ, n)
            else:
                action(SOURCE_COPY, n)
                step = place - copied_from
                out.extend(number(abs(step) << 1 | (step < 0)))
                copied_from = place + n
            at += n
            continue
        for period in periods:
            if at >= period and target[at - period:at] == target[at:at + period]:
                n = same(target, at - period, target, at, len(target) - at)
                flush()
                action(TARGET_COPY, n)
                step = at - period - repeated_from
                out.extend(number(abs(step) << 1 | (step < 0)))
                repeated_from = at - period + n
                at += n
                break
        else:
            pending += 1
            at += 1
    flush()
    out += struct.pack("<II", zlib.crc32(source), zlib.crc32(target))
    return bytes(out + struct.pack("<I", zlib.crc32(out)))


def apply(source, patch):
    if patch[:4] != b"BPS1" or struct.unpack("<I", patch[-4:])[0] != zlib.crc32(patch[:-4]):
        raise SystemExit("this is no BPS patch, or it is damaged")
    want_source, want_target = struct.unpack("<II", patch[-12:-4])
    if zlib.crc32(source) != want_source:
        raise SystemExit("wrong ROM: the patch was made for another file")
    at = 4

    def read():
        nonlocal at
        value, shift = 0, 1
        while True:
            byte = patch[at]
            at += 1
            value += (byte & 0x7F) * shift
            if byte & 0x80:
                return value
            shift <<= 7
            value += shift

    read()
    size = read()
    metadata = read()
    at += metadata
    out, places = bytearray(), {SOURCE_COPY: 0, TARGET_COPY: 0}
    while at < len(patch) - 12:
        action = read()
        kind, n = action & 3, (action >> 2) + 1
        if kind == SOURCE_READ:
            out += source[len(out):len(out) + n]
        elif kind == TARGET_READ:
            out += patch[at:at + n]
            at += n
        else:
            step = read()
            place = places[kind] = places[kind] + (-(step >> 1) if step & 1 else step >> 1)
            if kind == SOURCE_COPY:
                out += source[place:place + n]
            else:
                for i in range(n):
                    out.append(out[place + i])
            places[kind] += n
    if len(out) != size or zlib.crc32(out) != want_target:
        raise SystemExit("the result is wrong")
    return bytes(out)


def main():
    if len(sys.argv) != 5 or sys.argv[1] not in ("apply", "create"):
        raise SystemExit(__doc__)
    a, b, out = map(Path, sys.argv[2:])
    out.write_bytes(globals()[sys.argv[1]](a.read_bytes(), b.read_bytes()))
    print(out)


if __name__ == "__main__":
    main()
