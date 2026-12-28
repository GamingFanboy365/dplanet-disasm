# Extracting the assets

[`tools/extract.py`](../tools/extract.py) takes everything out of your own copy of the
ROM and writes it in formats that common programs open. Bring your own ROM: none is
included here, and what the script writes is game data that must not be shared.

It needs Python 3.9 or newer and nothing else, and takes about a minute.

```bash
python3 tools/extract.py my_rom.z64
```

The result is in `extracted/`, about 400 MB in 22,000 files. The ROM may be a `.z64`, `.v64`
or `.n64` file; the script checks that it is the unmodified ROM of 1 December 2000. `--any-rom` also takes
a patched one of the same size.

Only some groups, into another folder:

```bash
python3 tools/extract.py my_rom.z64 --only models,textures -o somewhere
```

`--list` shows the groups with the ROM files that each of them reads. Every one of the 74 files belongs to
a group; four of them are empty in the ROM.

| Folder | Contents |
|---|---|
| `raw/` | The 74 files as they are, and the boot code, the core and the data behind the last file |
| `code/` | The 796 DLLs as single files, the import table |
| `models/` | 1,028 models: `.obj` with materials, a `.png` preview, joints, hit spheres and animation lists as `.json` |
| `animations/` | 2,295 animations, all values per frame |
| `textures/` | `TEX0` and `TEX1` as `.png`, one per animation frame |
| `pictures/` | Full-screen pictures, fonts with the measures of each character, sky colours |
| `maps/` | Each map as `.obj` with a `.png` preview, and its objects, warps and start positions as `.json` |
| `maps/blocks/` | The 640 x 640 pieces the maps are made of, and the walking maps of the enemies as `.png` |
| `objects/` | The 1,269 object definitions |
| `cutscenes/`, `actions/` | Sequences with their actors and curves; music, camera, light and weather records |
| `sound/` | Samples as `.wav`, sequences as `.mid`, speech as `.mp3`, instruments and the sound effect list as `.json` |
| `text/`, `game/` | All texts per language, game bits, the ready-made save, small tables |

`rom_files.json` in the output lists offset, size and SHA-1 of every file.

## Good to know

* **Pose.** `NNNN_Name.obj` stands as in the first picture of its first animation, which is how the game
  shows it at first. `NNNN_Name_rest.obj` is the same model with all joints straight, for rigging. The name
  is that of the first object that uses the model; models without a name are used by no object.
* **Animations are not built into the models.** `.obj` cannot hold them. The `.json` files have
  all values; [file formats](file_formats.md#animbin-and-animtab) says how they are applied.
* **Colours.** The `.obj` files carry the vertex colours of the game behind the coordinates (`v x y z r g b`). A
  program that ignores them shows most things too bright, and parts without a texture white.
* **Hidden shapes.** Some shapes are never drawn and only stop the player, mostly with a placeholder texture. They are
  in files of their own, `..._hidden.obj`, and not in the previews.
* **Texture edges.** Where the game repeats the last row of a texture outwards, as around the pupils of the
  eyes, triangles are cut at the edge of the texture, because few programs can do this with an `.obj`. For
  textures that the game mirrors there is a doubled `_mirror.png`.
* **Layers.** Eyelids lie exactly on the eyes. They are lifted by a tiny amount so that they do not flicker.
* **Previews** are drawn from the exported triangles, without the lights of the game. Shiny surfaces get their
  texture coordinates while the game runs, so they look plain.
* **Moving maps** such as `dfpodium` show only small triangles: their blocks are a placeholder in the ROM, and
  the thing that moves is an object.
* **Music** has the notes and the loops (as markers), but a `.mid` file does not carry the instruments; a
  player uses its own.
