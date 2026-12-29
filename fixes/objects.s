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

# Fix: Objects that do not exist are left out
# Where: core `objDefLoad` 0x80022AC8, `objFinishCreate` 0x80021A84
# Bug: Object 822 stands in the Walled City and 904 on Warlock Mountain, but the table has no definition for them (-1). The test
#   against the number of definitions let -1 pass, so a definition was read from a wrong place in memory: the
#   Walled City crashed when it was loaded. An object that could not be made was also finished like any other, at address 0.
# Now: Such an object is not made, and `objFinishCreate` does nothing without an object.
# Seen: game
@core 80022AC8-80022ACC
    sltu   $at, $t6, $t7
@core 80021A84-80021AE0
    beqz   $a0, .Lfinish_none
     addiu $sp, $sp, -0x30
    sw     $s0, 0x28($sp)
    or     $s0, $a0, $zero
    sw     $ra, 0x2C($sp)
    sw     $a1, 0x34($sp)
    lw     $v0, 0x30($s0)
    beql   $v0, $zero, .L80021AE0
     lwc1  $f0, 0xC($s0)
    lwc1   $f12, 0xC($s0)
    lwc1   $f14, 0x10($s0)
    lw     $a2, 0x14($s0)
    addiu  $t6, $s0, 0x1C
    addiu  $t7, $s0, 0x20
    sw     $t7, 0x14($sp)
    sw     $t6, 0x10($sp)
    sw     $v0, 0x18($sp)
    jal    carrierToWorld
     addiu $a3, $s0, 0x18
    lwc1   $f0, 0xC($s0)
    lwc1   $f2, 0x10($s0)
    b      .L80021AF4
     lwc1  $f12, 0x14($s0)
@core 80021CB4-80021CB8
.Lfinish_none:
    addiu  $sp, $sp, 0x30

# Fix: The push blocks of the Walled City
# Where: core `hitLinesMove` 0x80059D88; DLL 782 `WCPushBlock_setup` 0x4C
# Bug: A push block has two models and loads only the one it needs, but the collision always asked for the first.
#   For the blocks that use the second one `hitLinesMove` read from address 0 when anything moved near them: the Walled City
#   crashed while it was loaded.
# Now: The block tells the collision which model it uses, and `hitLinesMove` passes over an object without a model,
#   as `hitTrackCollect` does. (The crash was seen; the walls of a block with the second model only read.)
# Seen: game
@core 80059D88-80059DD0
    lw     $v0, 0x54($s0)
    beqz   $v0, .Lhit_first_model
     or    $t1, $zero, $zero
    lh     $t8, 0x58($v0)
    andi   $t9, $t8, 0x1
    beql   $t9, $zero, .L80059FAC
     lw    $v0, 0x94($sp)
    lb     $t1, 0xA0($v0)
.Lhit_first_model:
    lw     $t0, 0x7C($s0)
    sll    $t2, $t1, 2
    addu   $t3, $t0, $t2
    lw     $v1, 0x0($t3)
    beql   $v1, $zero, .L80059FAC
     lw    $v0, 0x94($sp)
    lwc1   $f16, 0xC($s0)
    lwc1   $f4, 0xC0($sp)
@dll 782 4C-50
    lw     $t1, 0x54($a0)
    lb     $t2, 0xAD($a0)
    beqz   $t1, .Lpush_no_hits
    nop
    sb     $t2, 0xA0($t1)
.Lpush_no_hits:
    sb     $t0, 0x276($v0)

# Fix: No endless loop when Tricky enters a map
# Where: DLL 25 `walkgroupsBuild` 0xA38-0xB34, 0xBB0-0xCA8
# Bug: Tricky's walking areas are numbered within a map, and maps that are far apart use the same numbers. With two of
#   them loaded, such as Northern Wastes and Walled City after a fall out of the world, one replaces areas of the other.
#   The ends of a passage are then moved, a twentieth of its length at a time, until they are in an area that is
#   somewhere else. That never ends, and the console stops.
# Now: An end moves twenty steps at most, which is the whole length of the passage.
# Seen: game
# $s4 and $s5 are free here. $gp need not be loaded again: the function called is in this DLL.
# (No code at the end of the DLL: a jump back from there hides functions from the GameCube port's translator.)
@dll 25 A38-A3C
    addiu  $s4, $zero, 0x14
@dll 25 AE4-AE8
    addiu  $s4, $s4, -0x1
@dll 25 AEC-AF0
    slt    $s5, $zero, $s4
@dll 25 B2C-B34
    slt    $at, $v0, $s5
    bnez   $at, .LA44
@dll 25 BB0-BB4
    addiu  $s4, $zero, 0x14
@dll 25 C58-C5C
    addiu  $s4, $s4, -0x1
@dll 25 C60-C64
    slt    $s5, $zero, $s4
@dll 25 CA0-CA8
    slt    $at, $v0, $s5
    bnez   $at, .LBBC

# Fix: Getting on a snow bike or an animal that is out of sight
# Where: `getSeatPos` of DLL 711 `IMSnow` 0x1510, 712 `DIMSnowHorn1` 0x1274, 713 `DR_EarthWarrior` 0x19B8,
#   714 `DR_CloudRunner` 0x10E4 and 732 `CRSnow` 0x1990
# Bug: The place of the rider is worked out while the bike or the animal is drawn. If the player gets on while the camera
#   has not shown it yet, the place is still 0, 0, 0: the hero is moved to the middle of the world, the
#   vehicle is unloaded because it is far away, and the game crashes.
# Now: Until it has been drawn, the place of the vehicle itself is used.
# Seen: game
@dll 711 1510-152C
    lw     $v0, 0xB8($a0)
    lw     $t0, 0x384($v0)
    bnez   $t0, .Lseat_known
    nop
    addiu  $v0, $a0, -0x378
.Lseat_known:
    lw     $t0, 0x384($v0)
    lw     $t1, 0x388($v0)
    lw     $t2, 0x38C($v0)
    sw     $t0, 0x0($a1)
    sw     $t1, 0x0($a2)
    sw     $t2, 0x0($a3)
@dll 712 1274-1290
    lw     $v0, 0xB8($a0)
    lw     $t0, 0x860($v0)
    bnez   $t0, .Lseat_known
    nop
    addiu  $v0, $a0, -0x854
.Lseat_known:
    lw     $t0, 0x860($v0)
    lw     $t1, 0x864($v0)
    lw     $t2, 0x868($v0)
    sw     $t0, 0x0($a1)
    sw     $t1, 0x0($a2)
    sw     $t2, 0x0($a3)
@dll 713 19B8-19D4
    lw     $v0, 0xB8($a0)
    lw     $t0, 0x9B4($v0)
    bnez   $t0, .Lseat_known
    nop
    addiu  $v0, $a0, -0x9A8
.Lseat_known:
    lw     $t0, 0x9B4($v0)
    lw     $t1, 0x9B8($v0)
    lw     $t2, 0x9BC($v0)
    sw     $t0, 0x0($a1)
    sw     $t1, 0x0($a2)
    sw     $t2, 0x0($a3)
@dll 714 10E4-1100
    lw     $v0, 0xB8($a0)
    lw     $t0, 0x86C($v0)
    bnez   $t0, .Lseat_known
    nop
    addiu  $v0, $a0, -0x860
.Lseat_known:
    lw     $t0, 0x86C($v0)
    lw     $t1, 0x870($v0)
    lw     $t2, 0x874($v0)
    sw     $t0, 0x0($a1)
    sw     $t1, 0x0($a2)
    sw     $t2, 0x0($a3)
@dll 732 1990-19AC
    lw     $v0, 0xB8($a0)
    lw     $t0, 0x388($v0)
    bnez   $t0, .Lseat_known
    nop
    addiu  $v0, $a0, -0x37C
.Lseat_known:
    lw     $t0, 0x388($v0)
    lw     $t1, 0x38C($v0)
    lw     $t2, 0x390($v0)
    sw     $t0, 0x0($a1)
    sw     $t1, 0x0($a2)
    sw     $t2, 0x0($a3)

# Fix: The river logs no longer shoot out of the world
# Where: DLL 793 `BWLog_floatEnd` 0x147C and 0x1548, DLL 417 `DFlog_updateMotion` 0x14E8
# Bug: Water slows a log down by the square of its speed. Above a certain speed this takes away more than twice the
#   speed, so the log turns round and is faster than before, and so on. A log that lies on the bank never
#   stops falling as far as its speed is concerned, although the ground holds it. When the current pulls it back into
#   the water, its height goes from -1,606 to -7 x 10^25 within three pictures and is then no number at all. The log and
#   its rider are gone.
# Now: The water can stop a log, but not turn it round. Below that speed nothing changes.
# Seen: game, only `BWLog`; `DFlog` uses the same formula
@dll 793 147C-1480
    sub.s  $f10, $f0, $f4
    mul.s  $f6, $f10, $f0
    nop
    c.lt.s $f6, $f16
    nop
    bc1f   .Ldrag_ok1
    nop
    mov.s  $f10, $f16
.Ldrag_ok1:
@dll 793 1548-154C
    sub.s  $f6, $f0, $f8
    mul.s  $f10, $f6, $f0
    nop
    c.lt.s $f10, $f16
    nop
    bc1f   .Ldrag_ok2
    nop
    mov.s  $f6, $f16
.Ldrag_ok2:
@dll 417 14E8-14EC
    sub.s  $f10, $f0, $f6
    mul.s  $f8, $f10, $f0
    nop
    c.lt.s $f8, $f22
    nop
    bc1f   .Ldrag_ok
    nop
    mov.s  $f10, $f22
.Ldrag_ok:

# Fix: The totem poles of SwapStone Circle look for their level control
# Where: DLL 521 `SC_totempole_control` 0xC4
# Bug: A pole looks for the object that controls the level once and keeps its address. That object belongs to another
#   part of the map, and when it leaves the memory first, the pole calls a function through what is left at the old address:
#   the game crashes. If there is no such object at all, the pole reads from address 0.
# Now: The pole looks each time, and does nothing while there is none.
# Seen: game
@dll 521 C4-EC
    lw     $t9, GOT_text($gp)
    or     $a0, $s1, $zero
    addiu  $t9, $t9, %lo(SC_totempole_findLevelControl)
    jalr   $t9
    nop
    lw     $gp, 0x30($sp)
    beqz   $v0, .Lpole_end
    sw     $v0, 0xC($s0)
    nop
    nop
@dll 521 3C8-3CC
.Lpole_end:
    lw     $ra, 0x34($sp)
