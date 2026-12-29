# Fix: No free scarabs on the D-pad
# Where: DLL 210 `Sabre_control` 0x9B4
# Bug: Holding up on the D-pad gives the hero a scarab in every picture. This was a help for testing.
# Now: The button does nothing.
# Seen: code
@dll 210 9B4-9E8

# Fix: Hurting ground works at one speed
# Where: DLL 210 `Sabre_updateStep` 0x150C, 0x15B0
# Bug: The time until ground of types 6 and 26 hurts again was counted twice when the game was slow:
#   at two frames per picture it hurt after half the time, at three after a third.
# Now: Every step takes off one, because the function already runs once per frame.
# Seen: code
@dll 210 150C-1510
    addiu  $t2, $zero, 0x1
@dll 210 15B0-15B4
    addiu  $t0, $zero, 0x1

# Fix: The first look at an item waits for the dark screen
# Where: DLL 210 `Sabre_stateCollectFirst` 0x163FC
# Bug: The code looked at the address of the function that says whether a fade is over and never
#   called it, so the scene could start while the screen was still fading.
# Now: The function is called.
# Seen: code
@dll 210 163FC-16404
    lw     $t9, 0x14($t7)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    beql   $v0, $zero, .L164C8

# Fix: Tricky's food is used up
# Where: DLL 211 `Tricky_stateFollow` 0x1BF4
# Bug: There are two food bags. Feeding Tricky from the second one never used it up and wrote its
#   count into the first.
# Now: The count goes back to the bag it came from.
# Seen: code
@dll 211 1BF4-1BF8
    lh     $a0, 0x2A($sp)

# Fix: Tricky starts where he stands
# Where: DLL 211 `Tricky_setup` 0x330
# Bug: The setup of Tricky does not call `objcollideReset`, as that of the other animals does. The old places of his feet and
#   body stay at 0, 0, 0, so his first step goes from the origin of the world to where he stands. Every face on the way is
#   collected, too many for the list in Diamond Bay (see "Too many collision faces at one place").
# Now: The call is there, and the old places are where he stands.
# Seen: accurate
@dll 211 330-334
    lw     $gp, 0x38($sp)
    lw     $t2, GOT_gDLL_objcollide($gp)
    lw     $a0, 0x70($sp)
    or     $a1, $s0, $zero
    lw     $t2, 0x0($t2)
    lw     $t3, 0x0($t2)
    lw     $t9, 0x20($t3)
    jalr   $t9
    nop
    lw     $gp, 0x38($sp)

# Fix: No crash when A is pressed at the moment of an arrival
# Where: DLL 210 `Sabre_control` 0x9E8
# Bug: The weapon of a new player was made at the end of his first frame, after his actions of that frame. When A
#   started an attack in that very frame, `Sabre_stateAttack` read the weapon from address 0x44: a crash.
# Now: The weapon is made before the first action.
# Seen: game
@dll 210 9E8-9F0
    lw     $v0, 0xC8($s2)
    bnez   $v0, .Lplayer_has_weapon
    nop
    lbu    $t4, 0x8B4($s1)
    lw     $t8, GOT_data($gp)
    lw     $t9, GOT_objNewPlacement($gp)
    sll    $t3, $t4, 1
    addiu  $t8, $t8, %lo(data_24)
    addu   $t6, $t3, $t8
    addiu  $a0, $zero, 0x18
    jalr   $t9
    lh     $a1, 0x0($t6)
    lw     $gp, 0x30($sp)
    lw     $t1, 0x30($s2)
    or     $a0, $v0, $zero
    lw     $t9, GOT_objSetupObject($gp)
    addiu  $a1, $zero, 0x4
    addiu  $a2, $zero, -0x1
    addiu  $a3, $zero, -0x1
    jalr   $t9
    sw     $t1, 0x10($sp)
    lw     $gp, 0x30($sp)
    sw     $v0, 0xC8($s2)
.Lplayer_has_weapon:
    lui    $at, 0x4080
    mtc1   $at, $f2

# Fix: Tricky forgets a way whose points are gone
# Where: DLL 211 `Tricky_moveToTarget` 0x5410
# Bug: On a longer way Tricky keeps the address of the route point he is walking to. The points belong to a map and
#   leave the memory with it. When the player is far away by then, Tricky goes on to whatever lies at the old address: his
#   place becomes no number at all, faces are looked for in wrong places of the memory and it is written over.
# Now: Before every step the points are looked up by their number. When one is gone, he looks for a new way.
# Seen: game
@dll 211 5410-5414
    sw     $a1, 0xCC($sp)
    lw     $t9, GOT_page1($gp)
    addiu  $t9, $t9, %lo(Tricky_checkWay)
    jalr   $t9
    or     $a0, $s0, $zero
    lw     $gp, 0x28($sp)
# at the end, because 100 bytes more in the middle would push other functions over 0x8000, out of reach of their callers
@dll 211 append

# drops the way in Tricky's state when one of its points is no longer loaded
glabel Tricky_checkWay
    addiu  $sp, $sp, -0x28
    sw     $ra, 0x1C($sp)
    sw     $gp, 0x20($sp)
    sw     $s0, 0x14($sp)
    sw     $s1, 0x18($sp)
    or     $s0, $a0, $zero
    lbu    $t0, 0x19($s0)
    slti   $at, $t0, 0x6
    bnez   $at, .Lpoints_answer
    nop
    addiu  $at, $zero, 0x6
    bne    $t0, $at, .Lpoints_check
    addiu  $s1, $s0, 0x46C
    addiu  $s1, $s0, 0x3C0
.Lpoints_check:
    lw     $v1, 0x0($s1)
    beqz   $v1, .Lpoints_next
    nop
    lw     $t6, GOT_gDLL_curves($gp)
    lw     $a0, 0x14($v1)
    lw     $t6, 0x0($t6)
    lw     $t7, 0x0($t6)
    lw     $t9, 0x1C($t7)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    lw     $v1, 0x0($s1)
    bne    $v0, $v1, .Lpoints_lost
    nop
.Lpoints_next:
    addiu  $t0, $s0, 0x46C
    bne    $s1, $t0, .Lpoints_answer
    nop
    b      .Lpoints_check
    addiu  $s1, $s0, 0x468
.Lpoints_lost:
    # 5: look for a way
    addiu  $t0, $zero, 0x5
    sb     $t0, 0x19($s0)
.Lpoints_answer:
    # the last answer of Tricky_getNextRoutePoint
    lw     $v1, 0x4D4($s0)
    beqz   $v1, .Lpoints_done
    nop
    lw     $t6, GOT_gDLL_curves($gp)
    lw     $a0, 0x14($v1)
    lw     $t6, 0x0($t6)
    lw     $t7, 0x0($t6)
    lw     $t9, 0x1C($t7)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    lw     $v1, 0x4D4($s0)
    beq    $v0, $v1, .Lpoints_done
    nop
    sw     $zero, 0x4D0($s0)
.Lpoints_done:
    lw     $ra, 0x1C($sp)
    lw     $s0, 0x14($sp)
    lw     $s1, 0x18($sp)
    jr     $ra
    addiu  $sp, $sp, 0x28

# Fix: Hits count on a ship and on other things that move
# Where: core `hitCheckAttackSwept` 0x800297D4
# Bug: Between two pictures the game works out where a swung weapon was, so that a fast swing cannot pass through
#   somebody. It takes the origin of the map off the hero's place. On a ship or another carrier that place is already
#   counted from the carrier, not from the map (`objGetMatrix` makes the difference, this function does not), so the
#   weapon seems to come from about 28,000 units away. The way from there leads through the ship: the swing counts as
#   one that has hit a wall, and is lost. On the galleon most swings at the SharpClaw of the deck went that way.
# Now: The origin is only taken off when the hero does not stand on a carrier.
# Seen: game, on the galleon of the GameCube version, also on a real console
@core 800297D4-80029878
    bnezl      $s2, .Lswept_joint
     lw        $v0, 0x258($sp)
    addiu      $v0, $zero, -0x1
.Lswept_joint:
    lw         $a0, 0x20($s1)
    lbu        $a1, 0x6F($s1)
    lw         $a2, 0x28($s1)
    lbu        $a3, 0x6E($s1)
    sw         $v0, 0x14($sp)
    jal        animSelectJoints
     sw        $s0, 0x10($sp)
    mtc1       $s4, $f8
    lwc1       $f16, 0x2A4($sp)
    cvt.s.w    $f10, $f8
    lwc1       $f8, 0x288($sp)
    div.s      $f0, $f10, $f16
    lwc1       $f18, 0x10($s3)
    mul.s      $f10, $f0, $f8
    lwc1       $f4, 0x284($sp)
    add.s      $f6, $f18, $f10
    lwc1       $f18, 0x14($s3)
    mul.s      $f8, $f0, $f4
    lwc1       $f16, 0x280($sp)
    add.s      $f4, $f18, $f8
    lwc1       $f10, 0x18($s3)
    mul.s      $f8, $f0, $f16
    lw         $t9, 0x30($s7)
    add.s      $f10, $f10, $f8
    lui        $at, %hi(D_80092A70)
    bnez       $t9, .Lswept_carried
     swc1      $f4, 0x1C8($sp)
    lwc1       $f4, %lo(D_80092A70)($at)
    lwc1       $f16, %lo(D_80092A74)($at)
    sub.s      $f6, $f6, $f4
    sub.s      $f10, $f10, $f16
.Lswept_carried:
    swc1       $f6, 0x1C4($sp)
    swc1       $f10, 0x1CC($sp)
    addiu      $t7, $sp, 0x106
    addiu      $t8, $zero, -0x1
    or         $a0, $s6, $zero
    addiu      $a1, $sp, 0x194
    addiu      $a2, $sp, 0x1DC
