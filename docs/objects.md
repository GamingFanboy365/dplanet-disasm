# Objects

Everything that is placed in a map or moves is an object: characters, enemies,
doors, triggers, light sources, sounds. An object is a definition from
`OBJECTS.bin`, a placement from a map (`MAPS.bin`) and, for 1,238 of the 1,269
definitions, a DLL with its behaviour.

Tables: [objects](tables/objects.md), [DLLs](tables/dlls.md),
[maps](tables/maps.md). Layout of the files: [file formats](file_formats.md).

## From a map to code

1. The object list of a map gives a 16-bit id, a position and extra settings
   whose meaning depends on the object.
2. `OBJINDEX.bin` turns the id into a number in `OBJECTS.bin`. 65535 means the
   object no longer exists.
3. The definition names the DLL (id 0x8000 + n, i.e. number 209 + n), the
   models, the scale and a name of at most 15 characters.

One DLL can serve many objects. DLL 210 runs both `Sabre` and `Krystal`; DLL
214 plays the part of nearly every `Anim...` actor in cutscenes.

## Object DLL exports

| No. | Name used here | Called by | Purpose |
|---:|---|---|---|
| 0 | `setup` | `objRunSetup` | Once, with the placement data |
| 1 | `control` | `objRunControl` | Every frame: behaviour |
| 2 | `update` | `objRunUpdate` | Every frame, after all objects had their `control` |
| 3 | `print` | `objPrint` | Draw. Without a DLL the engine's own renderer is used |
| 4 | `free` | `objFreeObject` | Before the object goes away |
| 5 | `getModelFlags` | `objGetModelFlags` | Which model and features to load |
| 6 | `getStateSize` | `objAllocState` | Bytes of private memory wanted |

Further exports are services for other objects.

## Object structure in RAM

What is known so far; all offsets were read from the code.

| Offset | Type | Meaning |
|---|---|---|
| 0x0C | f32[3] | Position |
| 0x44 | s16 | Copied from the definition (0x5A) by `objRunSetup` |
| 0x46 | s16 | Object number |
| 0x50 | pointer | Definition |
| 0x68 | handle | Object DLL, or 0 |
| 0x80 | f32[3] | Position copy; `objRunSetup` sets it to the position |
| 0x8C | f32[3] | Second position copy, set the same way |
| 0xB0 | flags | |
| 0xB8 | pointer | Private state, `getStateSize` bytes, or 0 |

`objFreeObject` also tells the sound (`amsfx`), music (`amseq`) and particle
(`expgfx`) DLLs to let go of the object.

If an object crashes, the crash screen can say which one was in which phase,
because `diSetPhase` keeps a note before each of these calls.
