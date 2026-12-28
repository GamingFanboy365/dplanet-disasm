# General Scales Galleon

The flying ship of [General Scales](General-Scales.md), where the game begins.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 0 | `Front End` | 12 x 7 | 84 | 1 | 5 | -23, -24, 0 |
| 30 | `InsideGalleon` | 1 x 3 | 3 | 3 | 58 | -7, -28, 0 |
| 60 | `galleonship` | 5 x 8 | 39 | 1 | 36 | none |
| 61 | `cfgalleon` | 3 x 3 | 6 | 1 | 2 | none |

The fight takes place in map 0, an open space in which the same block is repeated
in all 84 cells. It holds the objects `SB_Galleon` and `SB_Cloudrunner`.
The deck itself is a moving map part (60) that the engine carries around as an
object. `cfgalleon` (61) is another moving part for a ship at CloudRunner Fortress.

## In the story

* [Krystal](Krystal.md) flies a CloudRunner and shoots at the cannons and the
  propeller (texts 7, 101 and 245). The clue for the ship's head is in text 105.
* On board she finds Princess [Kyte](Kyte.md) in a cage (text 246) and meets
  Scales (texts 107 to 109).
* The ship comes to rest at [Warlock Mountain](Warlock-Mountain.md) (texts 119 to
  122), where Krystal looks for the wizard to open the cage.
* In text 49 Scales is surprised that she survived "the fall from the galleon".

## Objects

| Object | Map | Count | What |
|---|---:|---:|---|
| `SB_Propeller`, `SB_ShipHead` | 60 | 1, 1 | Targets |
| `SB_ShipGun`, `SB_ShipGunBroke` | 60 | 2, 2 | Cannons, whole and broken |
| `SB_KyteCage`, `SB_CageKyte` | 60 | 1, 1 | The cage and Kyte |
| `WM_GeneralScale` | 60 | 1 | Scales |
| `generalscales` | 30 | 1 | Scales inside the ship |
| `CFRemovalSharpy` | 30 | 1 | A SharpClaw moving the CloudRunners' gold |

Map 30, `InsideGalleon`, is joined by warps to
[CloudRunner Fortress](CloudRunner-Fortress.md), not to the opening fight. It
belongs to the scene in which the gold is loaded (texts 25 and 309).

On a later *Star Fox Adventures* disc map 0 is called Ship Battle.

## Sources

* The ROM: texts 7, 25, 49, 101, 105, 107 to 109, 119 to 122, 245, 246, 309; map
  data; `WARPTAB.bin`.

<!-- categories: Places -->
