# Swap Store

A shop that stands by itself, outside the main land. It is reached through a
[SwapStone](SwapStones-and-Warpstones.md): the menu there offers WARP, SWAP and
SHOP (text 511).

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 51 | `Swap Store` | 3 x 3 | 5 | 5 | 112 | -1, -1, 0 |

## The shopkeeper

The shopkeeper haggles. The texts refuse a price as too low, accept one, call the
player a cheapskate and throw the player out (texts 218 to 222). Without enough
scarabs nobody may enter (text 226).

There is also a bet: the shopkeeper throws scarabs into a cave, and the player keeps what can
be collected in time (texts 227 and 228).

## Goods

| Object | Count |
|---|---:|
| `SPMap` | 5 |
| `SPFoodContainer` | 3 |
| `SPReplayDisk` | 2 |
| `SPMagicChest` | 2 |
| `SPMagic` | 2 |
| `SPSideFood` | 2 |
| `SPFruit`, `SPMeat`, `SPRedMushroom`, `SPRedMaggot` | 1, 1, 1, 1 |
| `SPFishingNet`, `SPLantern` | 1, 1 |

Lines 63 to 85 of text 3 name the goods: fruit, meat, green and blue magic,
fishing net, firefly lantern, translator, food bags and magic chests in several
sizes, maps, and replay disks for Warlock Mountain and Ice Mountain. The
translator has an object, `SPTranslator`, but it is not placed in the shop.

On a later *Star Fox Adventures* disc the map is simply called Shop.

## Sources

* The ROM: texts 3, 217 to 229, 511 and 550; map data; DLLs 767 to 772.

<!-- categories: Places -->
