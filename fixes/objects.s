# Fix: Pressure plates go back to their place
# Where: DLL 287 `WCTemplePressur_seqCallback` 0x7CC; DLL 781 `WCPressureSwitc_seqCallback` 0x780
# Bug: When a scene resets the plate, its x position was written into z and then lost.
# Now: It goes into x.
# Seen: code
@dll 287 7CC-7D0
    swc1   $f8, 0xC($s0)
@dll 781 780-784
    swc1   $f8, 0xC($s0)

# Fix: Particle emitters in world space send out their own effect
# Where: DLL 332 `FXEmit_emit` 0xA9C
# Bug: One of the branches read the wrong field and always started effect 0.
# Now: It reads the number of the effect, as the others do.
# Seen: code
@dll 332 A9C-AA0
    lh     $a1, 0xA($s2)

# Fix: The bone dust scene waits for the last piece
# Where: DLL 548 `GPBoneHead_isAllTaken` 0x13AC
# Bug: The check for pieces that are left never looked at the first one.
# Now: It looks at all.
# Seen: code
@dll 548 13AC-1460
.Lbone_next:
    beqz   $a1, .Lbone_all
    addiu  $a1, $a1, -0x1
    lw     $t7, 0x0($a0)
    beqz   $t7, .Lbone_next
    addiu  $a0, $a0, 0x4
    jr     $ra
    or     $v0, $zero, $zero
.Lbone_all:
    jr     $ra
    addiu  $v0, $zero, 0x1

# Fix: Log fires keep their sound
# Where: DLL 531 `DIMLogFire_seqCallback` 0x690, 0x7C4
# Bug: After the sound of a fire was stopped the game still thought it was playing. It never came back,
#   and the next stop could cut off the sound of something else.
# Now: The note about the sound is cleared.
# Seen: code
@dll 531 690-694
    lw     $gp, 0x28($sp)
    sw     $zero, 0xC($s0)
@dll 531 7C4-7C8
    lw     $gp, 0x28($sp)
    sw     $zero, 0x10($s0)

# Fix: The boulder does not listen to the second controller
# Where: DLL 536 `DIMBoulder_control` 0x144
# Bug: Holding A on controller 2 let the boulder go. This was a help for testing.
# Now: Only a hit does.
# Seen: code
@dll 536 144-168
    b      .L620
    nop

# Fix: The galleon does not listen to the D-pad
# Where: DLL 572 `SB_Galleon_updateBattle` 0x13C8
# Bug: Up on the D-pad counted as a hit on the ship. This was a help for testing.
# Now: Only a hit does.
# Seen: code
@dll 572 13C8-13CC
    or     $t3, $zero, $zero

# Fix: The cage falls silent when it is opened
# Where: DLL 745 `DR_Cage_control` 0x218, 0x390
# Bug: The test was the wrong way round: the sound was stopped only when it was not playing.
# Now: It is stopped when it plays.
# Seen: code
@dll 745 218-21C
    beqz   $v0, .L240
@dll 745 390-394
    beqz   $v0, .L91C

# Fix: The falling tunnel flickers
# Where: DLL 757 `DR_CollapseTube_animateTexture` 0x31C, 0x324
# Bug: The picture chosen for the flicker was replaced at once by a value that was never set.
# Now: The chosen picture stays.
# Seen: code
@dll 757 31C-320
    addiu  $v1, $zero, 0x100
@dll 757 324-328
    or     $v1, $zero, $zero

# Fix: Blocked stone blocks stay where they are
# Where: DLL 782 `WCPushBlock_control` 0x670
# Bug: To see whether a block had somewhere to go, its height was compared with the z of the goal. A
#   block with no way out still began to slide.
# Now: z is compared with z.
# Seen: code
@dll 782 670-674
    lwc1   $f10, 0x14($s1)

# Fix: The smoke ring fades away
# Where: DLL 136 `modgfx32_start` 0x334
# Bug: The last of twelve steps of this effect was not counted, so the smoke of logs, rock falls and
#   fires in Diamond Bay vanished at once.
# Now: All twelve run.
# Seen: code
@dll 136 334-338
    subu   $t9, $v0, $a3
    addiu  $t9, $t9, 0x18

# Fix: No crash without a sidekick or a path
# Where: DLL 516 `SC_lightfoot_logicWork` 0x1CF8; DLL 721 `SC_beacon` 0x9A4; DLL 722 `MMP_mseedrecept`
#   0xE20; DLL 723 `GPbonfire` 0xBE8; DLL 708 `Nurse_stateFly` 0xBB8
# Bug: The answer of a search was used without a look whether anything had been found.
# Now: The step is left out when there is nothing.
# Seen: code
@dll 516 1CF8-1CFC
    beqz   $v0, .L1D74
    lw     $gp, 0x18($sp)
    lw     $t2, 0x68($v0)
@dll 721 9A4-9A8
    beqz   $v0, .L9CC
    nop
    lh     $t3, 0x32($v0)
@dll 722 E20-E24
    beqz   $v0, .LE48
    nop
    lh     $t4, 0x32($v0)
@dll 723 BE8-BEC
    beqz   $v0, .LC10
    nop
    lh     $t5, 0x32($v0)
@dll 708 BB8-BBC
    bnez   $v0, .Lnurse_boss
    lwc1   $f6, 0xC($s0)
    or     $v0, $s0, $zero
.Lnurse_boss:

# Fix: Speeder bikes straighten up
# Where: DLL 711 `IMSnow` 0x21B8 and DLL 732 `CRSnow` 0x25C0, `movePlayerBike`
# Bug: When the lean of the bike should go back to nothing it grew instead.
# Now: It goes back.
# Seen: code
@dll 711 21B8-21BC
    addu   $t3, $v0, $t2
@dll 732 25C0-25C4
    addu   $t6, $v0, $t5
