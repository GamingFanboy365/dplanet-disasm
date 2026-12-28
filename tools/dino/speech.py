"""Cuts and joins the recordings of MPEG.bin without decoding them.

A recording is a run of MPEG layer III frames, 576 samples (26 ms) each. A frame keeps its values in a
stream that may begin up to 255 bytes before the frame, so frames cannot just be copied: read()
takes the values out, write() packs them into new frames. The sound itself is never changed."""
from collections import namedtuple

RATES = (0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160)
SAMPLE_RATE = 22050
FRAME = 576 / SAMPLE_RATE

Frame = namedtuple("Frame", "side data")   # the 9 bytes of side information as a number, and the values
QUIET = Frame(150 << 34, b"")               # volume 150 and nothing else, as in the game's own silent frames


def bits(value, start, count, total=72):
    return value >> (total - start - count) & (1 << count) - 1


def put(value, start, count, new, total=72):
    shift = total - start - count
    return value & ~((1 << count) - 1 << shift) | new << shift


def frame_size(data):
    return 72000 * RATES[data[2] >> 4] // SAMPLE_RATE + (data[2] >> 1 & 1)


def read(data):
    """The frames of a recording, its header without rate and padding, and its rate in kbit/s."""
    at, stream, frames, header, rate = 0, bytearray(), [], None, None
    while data[at] == 0xFF and data[at + 1] != 0xFF:
        head = int.from_bytes(data[at:at + 4], "big")
        if head >> 19 & 3 != 2 or head >> 10 & 3 or head >> 6 & 3 != 3 or not head >> 16 & 1:
            raise ValueError("only MPEG 2, 22,050 Hz, mono, without check sums")
        rate = RATES[head >> 12 & 15]
        size = frame_size(data[at:at + 4])
        header = head & ~0xF200
        side = int.from_bytes(data[at + 4:at + 13], "big")
        begin, length = len(stream) - bits(side, 0, 8), bits(side, 9, 12)
        stream += data[at + 13:at + size]
        if begin < 0:                    # refers to something in front of the recording
            frames.append(QUIET)
        else:
            frames.append(Frame(side, bytes(stream[begin:begin + (length + 7) // 8])))
        at += size
    return frames, header, rate, data[at:]


def pack(frames, header, rate):
    # like the game's own recordings, without the padding that would keep the rate exact
    out, stream, heads, room = [], bytearray(), [], 0
    size = 72000 * rate // SAMPLE_RATE - 13
    latest, end = [], len(frames) * size         # the last place for each frame that leaves room for the rest
    for i in reversed(range(len(frames))):
        end = min(end, (i + 1) * size) - len(frames[i].data)
        latest.append(end)
    for frame in frames:
        # where it was before if there is room, so that untouched stretches stay the same byte for byte
        begin = max(bits(frame.side, 0, 8), room - latest.pop())
        begin = min(begin, room - len(stream), 255)
        stream += b"\xFF" * (room - begin - len(stream)) + frame.data
        room += size
        if len(stream) > room:
            return None
        heads.append(put(frame.side, 0, 8, begin))
    stream += b"\xFF" * (room - len(stream))
    head = (header | RATES.index(rate) << 12).to_bytes(4, "big")
    for i, side in enumerate(heads):
        out.append(head + side.to_bytes(9, "big") + stream[i * size:(i + 1) * size])
    return b"".join(out)


def write(frames, header, rate, end):
    """At the same rate if the frames fit, else at 40 kbit/s, which the game's own recordings use too."""
    data = pack(frames, header, rate) or pack(frames, header, 40)
    if data is None:
        raise ValueError("the frames do not fit")
    return data + end
