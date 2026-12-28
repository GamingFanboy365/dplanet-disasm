"""Changes to the game's data for the fixed version (tools/fix_rom.py).

Everything is taken from the user's own ROM; nothing of the game is stored here."""
import struct

from . import speech


def u32s(data):
    return list(struct.unpack(f">{len(data) // 4}I", data))


def sabre_model(files, inner):
    """Fox's two models, 7 and 8, get the shape of Sabre's complete model, 10.

    They have the same joints. The 8 bytes in front, with the number of animations, stay those of the
    place, so all 589 animations of the hero work with him. The objects need no change."""
    data, tab = files["MODELS.bin"], u32s(files["MODELS.tab"])
    count = tab.index(0xFFFFFFFF) - 1 if 0xFFFFFFFF in tab else len(tab) - 1
    out, places, moves = bytearray(), [], []
    for i in range(count):
        places.append(len(out))
        take = 10 if i in (7, 8) else i
        a, b = tab[take], tab[take + 1]
        moves.append((len(out) + 8, len(out) + b - a, a + 8))
        out += data[tab[i]:tab[i] + 8] + data[a + 8:b]
    places.append(len(out))
    files["MODELS.bin"] = bytes(out)
    files["MODELS.tab"] = struct.pack(f">{len(tab)}I", *places, *tab[len(places):])
    inner["MODELS.bin"] = moves


# Text number: [(old, new)]. They follow the voices: a name is replaced, or left out with the words around it.
# No word is added.
SABRE_TEXTS = {
    56: [("I am Fox Mcloud, Royal Knight of the Lylat System. ", "")],
    143: [("Fox", "Sabre")],
    202: [("My name is Fox, and this is", "This is")],
    517: [("You must be Fox, ", ""), ("beneath this very temple,", "beneath this very temple."),
          ("it was from there that I was able to contact, General Pepper.", " ")],
    595: [("Fox", "Sabre")],
}


# Recording, counted from 0: what it is made of now, as (recording, from, to) in frames of 26 ms.
# None is silence. Each new "Sabre" is a word of the same character from another recording.
# Where nobody of that voice says it, the name is left out. The length stays, so that the lips keep in time.
SABRE_VOICES = {
    # "My name is Fox, and this is the Crown Prince of the EarthWalkers": from "this" on
    189: [(None, 0, 62), (189, 62, 338)],
    # Belina Te: "Sabre! You made it!"
    196: [(196, 0, 2), (None, 0, 1), (199, 38, 57), (None, 0, 4), (196, 26, 57)],
    # Tricky: "Show her, Sabre!"
    264: [(264, 0, 24), (275, 25, 47), (264, 50, 54), (264, 50, 122)],
    # Tricky: "Sabre, look!"
    312: [(None, 0, 2), (275, 25, 47), (None, 0, 2), (312, 26, 48)],
    # EarthWarrior: "You are very brave to help us."
    318: [(318, 0, 65), (None, 0, 37), (318, 102, 204)],
    # EarthWarrior: "Hurry, I won't be able to last much longer."
    343: [(343, 0, 15), (None, 0, 25), (343, 40, 174)],
    # Kyte: "But you're not ...!"
    403: [(None, 0, 54), (403, 54, 82), (None, 0, 47)],
    # Krazoa: "Time is running short! Sabre must hurry!"
    416: [(416, 0, 64), (416, 60, 64), (416, 60, 64), (416, 60, 61), (34, 468, 484), (416, 89, 155)],
    # "I am Fox McCloud, Royal Knight of the Lylat System" is gone, "I've come to take the prince ..." stays
    426: [(None, 0, 154), (426, 154, 255)],
    # Tricky: "This is my friend Sabre!"
    501: [(501, 0, 40), (787, 2, 26), (501, 83, 95), (501, 83, 89), (501, 82, 162)],
    # The queen of the EarthWalkers: "Thank you, Sabre."
    674: [(674, 0, 30), (827, 213, 234), (None, 0, 9)],
    # Drakor: "Tell him, Sabre." The whole line, from another take that is never played
    798: [(790, 0, 371), (None, 0, 20)],
    # The king of the EarthWalkers: "Randorn spoke very highly of you."
    811: [(None, 0, 70), (811, 70, 161)],
    # The king: ends before "... able to contact General Pepper"
    812: [(812, 0, 380), (None, 0, 139)],
    # The queen: "Be strong, Sabre. Be strong."
    826: [(826, 0, 35), (827, 213, 234), (826, 61, 65), (826, 60, 104)],
    # Randorn, a single shout
    883: [(883, 0, 2), (901, 56, 80), (None, 0, 9)],
    # Randorn: "Krystal. How is Sabre?"
    887: [(887, 0, 67), (901, 56, 80), (None, 0, 10)],
    # Krystal: "Sabre's fine." from "Sabre's dead?"
    888: [(888, 0, 4), (35, 13, 38), (888, 27, 48), (888, 50, 134)],
    # Randorn on Andross and Pigma: now "I have had enough of these constant battles. I blamed myself."
    # The first sentence is his own, from a recording that is never played.
    889: [(None, 0, 20), (894, 0, 110), (None, 0, 40), (889, 76, 126), (None, 0, 178)],
    # "Can you hear me? It's me!"
    896: [(896, 0, 81), (None, 0, 33)],
    # Krystal on General Pepper and Andross: "Of course I remember."
    899: [(899, 0, 61), (None, 0, 235)],
}
# Mouths that would move without a voice: sequence, actor, first and last frame of the scene
SHUT_MOUTHS = [
    (366, 2, 166, 262), (706, 4, 1230, 1283), (707, 4, 1230, 1283), (818, 0, 78, 116), (819, 0, 78, 116), (820, 0, 78, 116),
    (847, 4, 1884, 1971), (847, 4, 2016, 2090), (100, 8, 945, 1187), (946, 4, 654, 758), (947, 4, 654, 758),
    (946, 4, 1665, 1875), (947, 4, 1665, 1875), (461, 1, 866, 920), (286, 4, 1512, 1553),
]
JAW = 17


def shut_mouths(files):
    curves = bytearray(files["ANIMCURVES.bin"])
    for sequence, actor, a, b in SHUT_MOUTHS:
        number = struct.unpack_from(">H", files["OBJSEQ2CURVE.tab"], 2 * sequence)[0] + actor
        size, commands, start = struct.unpack_from(">HHI", files["ANIMCURVES.tab"], 8 * number)
        changed = 0
        for at in range(start + 4 * commands, start + size, 8):
            channel, frame = curves[at + 5] & 31, struct.unpack_from(">h", curves, at + 6)[0]
            if channel == JAW and a <= frame <= b:
                struct.pack_into(">f", curves, at, 0)
                changed += 1
        if not changed:
            raise SystemExit(f"sequence {sequence}, actor {actor}: no mouth to shut")
    files["ANIMCURVES.bin"] = bytes(curves)


def sabre_voices(files, inner, place=lambda i: i):
    """No recording that the game can play calls the hero Fox or tells of Star Fox any more.

    place: where a recording of the ROM stands in the files."""
    data, tab = files["MPEG.bin"], u32s(files["MPEG.tab"])
    clips = [data[a:b] for a, b in zip(tab, tab[1:])]
    voices = {place(i): [(None if x is None else place(x), a, b) for x, a, b in some] for i, some in SABRE_VOICES.items()}
    out, places, moves = bytearray(), [], []
    for i, clip in enumerate(clips):
        places.append(len(out))
        if i in voices:
            old, header, rate, end = speech.read(clip)
            new = []
            for source, a, b in voices[i]:
                new += [speech.QUIET] * (b - a) if source is None else speech.read(clips[source])[0][a:b]
            if len(new) != len(old):
                raise SystemExit(f"recording {i}: {len(new)} frames instead of {len(old)}")
            clip = speech.write(new, header, rate, end)
            size, at = speech.frame_size(clip), len(out)
            for source, a, b in voices[i]:
                if source is not None and speech.frame_size(clips[source]) == size:
                    moves.append((at, at + size * (b - a), tab[source] + size * a))
                at += size * (b - a)
        else:
            moves.append((len(out), len(out) + len(clip), tab[i]))
        out += clip
        out += b"\xFF" * (-len(out) % 4)
    places.append(len(out))
    files["MPEG.bin"], files["MPEG.tab"] = bytes(out), struct.pack(f">{len(places)}I", *places)
    inner["MPEG.bin"] = moves
    shut_mouths(files)


def sabre_texts(files, inner):
    """The English texts that call the hero Fox call him Sabre again."""
    data, tab = files["GAMETEXT.bin"], bytearray(files["GAMETEXT.tab"])
    languages, count = struct.unpack_from(">HH", tab)
    out, moves = bytearray(), []
    for language in range(languages):
        at = 4 + language * (5 * count + 4)
        old = struct.unpack_from(">I", tab, at)[0]
        sizes = struct.unpack_from(f">{count}H", tab, at + 4 + count)
        places = struct.unpack_from(f">{count}H", tab, at + 4 + 3 * count)
        start, new_sizes, new_places = len(out), [], []
        for i, (size, place) in enumerate(zip(sizes, places)):
            text = data[old + 2 * place:old + 2 * place + size]
            if language == 0:
                for a, b in SABRE_TEXTS.get(i, ()):
                    if text.count(a.encode()) != 1:
                        raise SystemExit(f"text {i}: {a!r} not found")
                    text = text.replace(a.encode(), b.encode())
                if len(text) != size:
                    text = text.rstrip(b"\0") + b"\0"
                    text += bytes(len(text) % 2)
            new_places.append((len(out) - start) // 2)
            new_sizes.append(len(text))
            moves.append((len(out), len(out) + len(text), old + 2 * place))
            out += text
        struct.pack_into(">I", tab, at, start)
        struct.pack_into(f">{count}H", tab, at + 4 + count, *new_sizes)
        struct.pack_into(f">{count}H", tab, at + 4 + 3 * count, *new_places)
    files["GAMETEXT.bin"], files["GAMETEXT.tab"] = bytes(out), bytes(tab)
    inner["GAMETEXT.bin"] = moves


def edit_maps(files, inner, edits, copies):
    """edits: {map: function(list of placements) that changes the list}. A placement is a bytearray.
    copies: {map: map whose record it gets}."""
    data, tab = files["MAPS.bin"], u32s(files["MAPS.tab"])
    out, places, moves = bytearray(), [], []
    for m in range((len(tab) - 1) // 7):
        if tab[m * 7 + 6] == 0xFFFFFFFF:
            break
        a = copies.get(m, m)
        o = tab[a * 7:a * 7 + 8]
        base = len(out)
        if m not in edits:
            places += [base + x - o[0] for x in o[:7]]
            out += data[o[0]:o[7]]
            moves.append((base, len(out), o[0]))
            continue
        records, p = [], o[4]
        while p + 24 <= o[5]:
            records.append(bytearray(data[p:p + 4 * data[p + 2]]))
            p += 4 * data[p + 2]
        edits[m](records)
        body = b"".join(records)
        head = bytearray(data[o[0]:o[4]])
        struct.pack_into(">H", head, 0x08, len(body))
        struct.pack_into(">h", head, 0x1C, len(records))
        out += head + body
        moves.append((base, len(out), o[0]))
        places += [base + x - o[0] for x in o[:5]] + [len(out)]
        out += data[o[5]:o[6]]
        places.append(len(out))
        out += bytes(-len(out) % 16)
    places.append(len(out))
    files["MAPS.bin"] = bytes(out)
    files["MAPS.tab"] = struct.pack(f">{len(tab)}I", *places, *tab[len(places):])
    inner["MAPS.bin"] = moves


def find(records, number):
    """A placement by its own number (offset 0x14)."""
    return next(r for r in records if struct.unpack_from(">I", r, 0x14)[0] == number)


def only_in_act(record, act):
    """Hide a placement in all acts but one (1 to 8)."""
    record[3] = 0xFF & ~(1 << act - 1)
    record[5] |= 0xE0


NEW = 0x43000                       # numbers for new placements; Rare's end at 0x42890


def act_copy(records, number, act, new_number, **changes):
    """Rare's placement stays in act 1; a copy of it is for another act."""
    old = find(records, number)
    new = bytearray(old)
    only_in_act(old, 1)
    only_in_act(new, act)
    struct.pack_into(">I", new, 0x14, new_number)
    for at, (kind, value) in changes.items():
        struct.pack_into(kind, new, int(at[1:], 16), value)
    records.insert(records.index(old) + 1, new)


def vfp_act2(records):
    """Volcano Force Point, act 2: the three scorpion robots have placements in an older layout, with their bit
    at 0x1E, not 0x18. So bit 0 was set when one died, and two lifts and the puzzle pad waited for ever.
    They get the layout of the robot of act 1."""
    good = find(records, 0x427C9)[0x18:]
    for number, bit in (0x417B1, 0x4F1), (0x41840, 0x4F2), (0x41991, 0x4F5):
        r = find(records, number)
        r[0x18:] = struct.pack(">H", bit) + good[2:]


def trex_end(records):
    """The scene with Sabre and the third spellstone (sequence 723) starts with bit 0x820 (free).

    It is placed in the T. rex's arena without a bit, so it never started. At its end it leads to the
    Walled City; that is Rare's."""
    struct.pack_into(">HH", find(records, 0x32538), 0x18, 0x821, 0x820)


def city_act2(records):
    """Walled City, act 2: the door with the places for the sun stone and the moon stone (Rare's) opens,
    and behind it is the way to the shrine, not to the T. rex. The two copies are ours."""
    act_copy(records, 0x41392, 2, NEW, x18=(">H", 0x202), x22=(">H", 0x243), x1A=(">H", 0x81A))
    act_copy(records, 0x413AE, 2, NEW + 1, x1A=(">B", 40))


SEEDS = [(230, -1086, 190), (455, -1076, 1055), (385, -1073, 930), (170, -1085, 480)]


def moon_seeds(records):
    """Four moon seeds in the caves of SwapStone Hollow, there after the third spellstone is placed.

    Bit 0x86A counts the seeds and four places on Moon Mountain Pass take them, but nothing gave any. The
    texts say where they grow; object (the unused FireNut) and places are ours."""
    for i, (x, y, z) in enumerate(SEEDS):
        records.insert(0, bytearray(struct.pack(
            ">HBBBBBBfffI4B2Hh2BhBBiHh", 0xD3, 12, 0, 4, 4, 0x31, 0x31, x, y, z, NEW + 0x10 + i,
            0x0A, 0, 5, 0, (0x701, 0x706, 0x709, 0x70B)[i], 0x95, -1, 0, 0, 0x878, 0, 0, 0, 0x86A, 0)))


DRAKOR, CREDITS, DRAGON = 69, 72, 74            # free places in WARPTAB.bin


def warp_point(bit, target, at, number):
    """A WarpPoint that takes the player away as soon as the bit is set."""
    return bytearray.fromhex("0058090001046432") + at + struct.pack(
        ">IBbBBBBBBHh", number, 0, -1, target, 0, 0, 2, 0, 0, bit, 0)


def last_stone(records):
    """The last spellstone -> the Kamerian Dragon. There is no way into the dragon's cave: it lies on the
    layer of the surface, no path and no warp leads there. The step is ours; "let's go stop the dragon" says
    the EarthWarrior in Dragon Rock."""
    scene = find(records, 0x40669)          # sequence 858, "The Last SpellStone!", sets 0x7CD
    scene[0x1D] = 8                         # at the end, not at the start
    records.insert(0, warp_point(0x7CD, DRAGON, scene[8:20], NEW + 0x30))


def dragon(records):
    """Dragon -> talk with Drakor (sequence 996) -> fight with Drakor. Fight and talk are Rare's; that the
    one leads to the other is concluded from Drakor's last words ("then you must die")."""
    plane = find(records, 0x41AF3)          # started the talk as soon as Sabre walked through
    at = plane.index(bytes.fromhex("051244d7"), 0x18)
    plane[at:at + 4] = bytes(4)
    talk = find(records, 0x416B1)
    struct.pack_into(">H", talk, 0x18, 0x81F)
    talk[0x1D] = 8                          # bit 0x81F at the end
    records.insert(0, warp_point(0x81F, DRAKOR, talk[8:20], NEW + 0x20))


def drakor(records):
    """Drakor's end scene sets its bit at the end, not at the start."""
    find(records, 0x40324)[0x1D] = 8


# These moving maps, Drakor's flying rock and the columns at the dragon, have a name but no record. The game
# then reads memory that is not theirs: the fight with Drakor crashed. They get the record of 78, an ice
# floe, with one start point in it. (A record without placements would not do: `mapScanRecords` then leaves
# the numbers of the last moving map in place.)
NO_RECORD = {91: 78, 95: 78}


def story(files, inner):
    """Placements that close the gaps in the story. The code that goes with them: fixes/story.s."""
    edits = {2: last_stone, 4: vfp_act2, 8: moon_seeds, 13: city_act2, 44: drakor, 48: trex_end, 53: dragon}
    edit_maps(files, inner, edits, NO_RECORD)
    warps = bytearray(files["WARPTAB.bin"])
    struct.pack_into(">fff", warps, 16 * DRAKOR, 4811.0, 6.0, 7110.0)
    struct.pack_into(">fff", warps, 16 * CREDITS, 13617.0, 211.0, -638.0)
    struct.pack_into(">fff", warps, 16 * DRAGON, 1925.0, -1805.0, -5930.0)
    files["WARPTAB.bin"] = bytes(warps)


ALL = {
    "Sabre is back: his own model": sabre_model,
    "Sabre is back: his name in the texts": sabre_texts,
    "Sabre is back: his name in the voices": sabre_voices,
    "The story goes on to the end": story,
}
