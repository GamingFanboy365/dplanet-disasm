# SwapStones and Warpstones

A SwapStone is a living stone that changes the player from one hero to the
other, or sends them to [Warlock Mountain](Warlock-Mountain.md). There are two.

| Name | Where | Speaks to | Text |
|---|---|---|---:|
| Rubble | [SwapStone Circle](SwapStone-Circle.md) | [Krystal](Krystal.md) | 91 |
| Rocky | [SwapStone Hollow](SwapStone-Hollow.md) | [Sabre](Sabre.md) | 164 |

They are twins (texts 164 and 172). The texts give the names, but not the
places. The places follow from who they talk to and from the task list: Sabre
meets the stone in the Hollow (text 257), Krystal goes back to the Circle to
swap (text 318). Both stones are the same object, `SHswapstone`:
SwapStone Hollow (1), SwapStone Circle (1). Beside each is a lift, `SHswaplift`.

## What they do

Text 235 explains the choices, made with the control stick:

* **Left**: swap to the other hero.
* **Right**: warp to Warlock Mountain.
* **Forward**: enter the "cave of treasures", which should be the
  [Swap Store](Swap-Store.md). The menu calls this choice SHOP (text 511,
  DLL 79).
* **B button**: let the stone sleep.

They also sell advice for two units of magic (text 31).

## Rules

* No swap while the hero carries a SpellStone or a spirit (text 36). The
  SpellStone must be placed first (text 37), the spirit must be taken to
  Warlock Mountain (text 38).
* In text 42 the stone refuses to warp to Warlock Mountain without a spirit.

## In the data

Two `Transporter` objects in Warlock Mountain lead back. Their settings name
entries in `WARPTAB.bin`: number 14 is a point in SwapStone Circle, number 15 a
point in SwapStone Hollow.

## Warpstones

The word "Warpstone" does not occur in the ROM's texts or object names. In
*Star Fox Adventures* there is only one hero, and the Swapstones became
Warpstones
([Time Extension](https://timeextension.com/features/the-making-of-star-fox-adventures-the-game-that-was-once-dinosaur-planet)).
The rename of the two places on a later disc shows the same change; see
[Star Fox Adventures Connection](Star-Fox-Adventures-Connection.md).

## Sources

* The ROM: texts 28 to 45, 91, 164, 172, 235, 257, 318, 511; object placement;
  `WARPTAB.bin`; DLLs 79, 514 and 515.
* Web page linked above.

<!-- categories: Gameplay, Characters -->
