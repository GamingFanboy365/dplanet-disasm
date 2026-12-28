"""Changes to the game's data for the fixed version (tools/fix_rom.py).

Everything is taken from the user's own ROM; nothing of the game is stored here."""
import struct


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


# Text number: [(old, new)]. Only the name changes, except in 56 and 517, where the story of Star Fox had
# been written in: those words are ours, not Rare's.
SABRE_TEXTS = {
    56: [("I am Fox Mcloud, Royal Knight of the Lylat System. ", "I am Sabre. ")],
    143: [("Fox", "Sabre")],
    202: [("Fox", "Sabre")],
    517: [("You must be Fox", "You must be Sabre"), ("contact, General Pepper.", "contact your father.")],
    595: [("Fox", "Sabre")],
}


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


ALL = {
    "Sabre is back: his own model": sabre_model,
    "Sabre is back: his name in the texts": sabre_texts,
}
