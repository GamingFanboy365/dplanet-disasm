# The fixed version

A patch that repairs bugs of the 1 December 2000 build, starts on any cartridge and brings
[Sabre](../wiki/github/Sabre.md) back in the place of Fox McCloud. It is **work in progress**: more fixes are being added, and the goal is a game
that can be completed from start to end. See the [roadmap](roadmap.md).

## Applying the patch

[`patches/dinosaur_planet_fixed.bps`](../patches/dinosaur_planet_fixed.bps) works on the unmodified ROM with the SHA-1
`cb9760b49198f7b754593a01c8ed642211caacde`. Any program for BPS patches can apply it.
A BPS file holds checksums of both ROMs, so it refuses a wrong one, such as a ROM that was already "cracked".

To build the ROM and the patch from the source:

```bash
make fixed
```

`make run-fixed` starts it. `python3 tools/fix_rom.py --only TEXT` builds with only the fixes whose name contains the text, for tests.

## Sabre is back

* **Model.** `Sabre` and `AnimSabre` use models 7 and 8, which show Fox. Both now contain the shape of model 10, Rare's own complete Sabre, which no object
  used. It has the same 36 joints. The number of animations stays as it was, so he has all 589 of them.
* **Texts.** Five English texts called the hero Fox. In 143, 202 and 595 only the name is changed. In two others the story of *Star Fox* was written in, and **the new words are
  ours, not Rare's**:

  | Text | Before | Now |
  |---:|---|---|
  | 56 | "I am Fox Mcloud, Royal Knight of the Lylat System. I've come ..." | "I am Sabre. I've come ..." |
  | 517 | "... that I was able to contact, General Pepper." | "... that I was able to contact your father." |

* **Voices are not done yet.** Some recordings still say "Fox".

Nothing of this is stored in the repository: `tools/dino/restore.py` takes it from your ROM.

## Bugs fixed in the code

The fixes are assembly in [`fixes/`](../fixes). "Tested in the code only" means: the fault is plain in the disassembly and the fixed
ROM runs, but the scene itself was not played.

<!-- fixes -->

### The swoop bird aims at its path

* **Where:** DLL 235 `Swoop_flyAlongCurve` 0x1520
* **Bug:** The distance on the ground was the root of dx * dx * dz * dz.
* **Now:** It is the root of dx * dx + dz * dz.
* **Tested:** in the code only

### The Kamerian dragon loses energy only from real hits

* **Where:** DLL 707 `KamerianBoss_control` 0x1B8C
* **Bug:** Hits on a part that is still closed ran on into the code that takes energy away, and the energy could fall below nothing and become full again.
* **Now:** Such hits end there, and at nothing it stops.
* **Tested:** in the code only

### Starts on any cartridge

* **Where:** core `mainCheckDevCart` 0x800145AC; DLL 3 `animseq` 0x645C; DLL 210 `Sabre` 0xA670
* **Bug:** The game reads a mark from a development cartridge and clears its own memory when the mark is missing, so the screen stays black.
* **Now:** The three places act as if the mark had been found.
* **Tested:** in the game

### Memory: every heap is tried

* **Where:** core `mmAlloc` 0x80016AA8
* **Bug:** The game has three heaps. A request of 4,500 bytes or more looked only in the first and second, one of 1,024 or more only in the second and third, a smaller one only in the third. So a request could fail while 100 KB lay free. No map was seen to get that far in normal play.
* **Now:** The order is the same, but the heaps that are left are tried too.
* **Tested:** in the code only

### Pressure plates go back to their place

* **Where:** DLL 287 `WCTemplePressur_seqCallback` 0x7CC; DLL 781 `WCPressureSwitc_seqCallback` 0x780
* **Bug:** When a scene resets the plate, its x position was written into z and then lost.
* **Now:** It goes into x.
* **Tested:** in the code only

### Particle emitters in world space send out their own effect

* **Where:** DLL 332 `FXEmit_emit` 0xA9C
* **Bug:** One of the branches read the wrong field and always started effect 0.
* **Now:** It reads the number of the effect, as the others do.
* **Tested:** in the code only

### The bone dust scene waits for the last piece

* **Where:** DLL 548 `GPBoneHead_isAllTaken` 0x13AC
* **Bug:** The check for pieces that are left never looked at the first one.
* **Now:** It looks at all.
* **Tested:** in the code only

### Log fires keep their sound

* **Where:** DLL 531 `DIMLogFire_seqCallback` 0x690, 0x7C4
* **Bug:** After the sound of a fire was stopped the game still thought it was playing. It never came back, and the next stop could cut off the sound of something else.
* **Now:** The note about the sound is cleared.
* **Tested:** in the code only

### The boulder does not listen to the second controller

* **Where:** DLL 536 `DIMBoulder_control` 0x144
* **Bug:** Holding A on controller 2 let the boulder go. This was a help for testing.
* **Now:** Only a hit does.
* **Tested:** in the code only

### The galleon does not listen to the D-pad

* **Where:** DLL 572 `SB_Galleon_updateBattle` 0x13C8
* **Bug:** Up on the D-pad counted as a hit on the ship. This was a help for testing.
* **Now:** Only a hit does.
* **Tested:** in the code only

### The cage falls silent when it is opened

* **Where:** DLL 745 `DR_Cage_control` 0x218, 0x390
* **Bug:** The test was the wrong way round: the sound was stopped only when it was not playing.
* **Now:** It is stopped when it plays.
* **Tested:** in the code only

### The falling tunnel flickers

* **Where:** DLL 757 `DR_CollapseTube_animateTexture` 0x31C, 0x324
* **Bug:** The picture chosen for the flicker was replaced at once by a value that was never set.
* **Now:** The chosen picture stays.
* **Tested:** in the code only

### Blocked stone blocks stay where they are

* **Where:** DLL 782 `WCPushBlock_control` 0x670
* **Bug:** To see whether a block had somewhere to go, its height was compared with the z of the goal. A block with no way out still began to slide.
* **Now:** z is compared with z.
* **Tested:** in the code only

### The smoke ring fades away

* **Where:** DLL 136 `modgfx32_start` 0x334
* **Bug:** The last of twelve steps of this effect was not counted, so the smoke of logs, rock falls and fires in Diamond Bay vanished at once.
* **Now:** All twelve run.
* **Tested:** in the code only

### No crash without a sidekick or a path

* **Where:** DLL 516 `SC_lightfoot_logicWork` 0x1CF8; DLL 721 `SC_beacon` 0x9A4; DLL 722 `MMP_mseedrecept` 0xE20; DLL 723 `GPbonfire` 0xBE8; DLL 708 `Nurse_stateFly` 0xBB8
* **Bug:** The answer of a search was used without a look whether anything had been found.
* **Now:** The step is left out when there is nothing.
* **Tested:** in the code only

### Speeder bikes straighten up

* **Where:** DLL 711 `IMSnow` 0x21B8 and DLL 732 `CRSnow` 0x25C0, `movePlayerBike`
* **Bug:** When the lean of the bike should go back to nothing it grew instead.
* **Now:** It goes back.
* **Tested:** in the code only

### No free scarabs on the D-pad

* **Where:** DLL 210 `Sabre_control` 0x9B4
* **Bug:** Holding up on the D-pad gives the hero a scarab in every picture. This was a help for testing.
* **Now:** The button does nothing.
* **Tested:** in the code only

### Hurting ground works at one speed

* **Where:** DLL 210 `Sabre_updateStep` 0x150C, 0x15B0
* **Bug:** The time until ground of types 6 and 26 hurts again was counted twice when the game was slow: at two frames per picture it hurt after half the time, at three after a third.
* **Now:** Every step takes off one, because the function already runs once per frame.
* **Tested:** in the code only

### The first look at an item waits for the dark screen

* **Where:** DLL 210 `Sabre_stateCollectFirst` 0x163FC
* **Bug:** The code looked at the address of the function that says whether a fade is over and never called it, so the scene could start while the screen was still fading.
* **Now:** The function is called.
* **Tested:** in the code only

### Tricky's food is used up

* **Where:** DLL 211 `Tricky_stateFollow` 0x1BF4
* **Bug:** There are two food bags. Feeding Tricky from the second one never used it up and wrote its count into the first.
* **Now:** The count goes back to the bag it came from.
* **Tested:** in the code only

<!-- /fixes -->

## Not a bug: white surfaces

In some emulators large parts of the landscape are plain white, for example in Diamond Bay and SwapStone Hollow. The game is not at fault: with a renderer that copies the
console's graphics chip exactly, all surfaces in both maps have their textures. The other maps have not been compared yet. See [emulator](emulator.md#known-problems).

## Real hardware

It has not been tried on a console. What speaks for it: it runs in an emulator that executes the original graphics microcode and draws like the console's
graphics chip. An Expansion Pak is needed, as for the original.

## Adding a fix

The format is explained at the top of `tools/dino/fixes.py`. This list is made from the comments in the fix files by `make docs`.
