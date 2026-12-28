"""Just enough big-endian ELF32 reading to pull section contents out."""
import struct

SHT_NOBITS = 8


def sections(data):
    """-> {name: (size, contents or None)}"""
    assert data[:4] == b"\x7fELF"
    shoff = struct.unpack_from(">I", data, 0x20)[0]
    entsize, num, strndx = struct.unpack_from(">HHH", data, 0x2E)
    raw = [struct.unpack_from(">10I", data, shoff + i * entsize) for i in range(num)]
    names = raw[strndx][4]
    out = {}
    for h in raw:
        a = names + h[0]
        name = data[a:data.index(b"\0", a)].decode()
        body = None if h[1] == SHT_NOBITS else data[h[4]:h[4] + h[5]]
        out[name] = (h[5], body)
    return out
