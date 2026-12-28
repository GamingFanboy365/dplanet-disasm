# Fix: The mist on two-layer ground is drawn the plain way
# Where: core `trackDrawList` 0x800435B0
# Bug: Not a fault on the console. Ground that mixes two textures, such as rock that goes over into grass, gets its
#   mist as a third layer. That layer is plain white, and only the last stage of the graphics chip puts the colour of the fog in its
#   place. Simple video plugins such as `rice` skip that and show large white surfaces.
# Now: The layer has the colour of the fog from the start and is laid over the ground in the usual way.
# Seen: game
@core 800435B0-80043650
    lui        $s2, 0x50
    andi       $t8, $s7, 0x2004
    bnez       $t8, .Lmist_mode
     ori       $v0, $s2, 0x4A50
    ori        $v0, $s2, 0x4DD8
.Lmist_mode:
    or         $s2, $v0, $zero
    lui        $t9, %hi(D_80092A90)
    lw         $t9, %lo(D_80092A90)($t9)
    addiu      $t6, $zero, 0xFF
    sw         $t6, 0x10($sp)
    or         $a0, $s1, $zero
    lbu        $a1, 0x1C($t9)
    lbu        $a2, 0x1D($t9)
    jal        dlSetPrimColour
     lbu       $a3, 0x1E($t9)
    # colour = primitive colour, alpha = share of fog in the corner
    lw         $v0, 0x0($s1)
    lui        $t6, 0xFCFF
    ori        $t6, $t6, 0xFFFF
    lui        $t4, 0xFFFD
    ori        $t4, $t4, 0xF8FC
    sw         $t6, 0x0($v0)
    sw         $t4, 0x4($v0)
    jal        dlSetCombine
     or        $a0, $s1, $zero
    lw         $v0, 0x0($s1)
    lui        $t1, 0xEF08
    ori        $t1, $t1, 0xC00
    sw         $t1, 0x0($v0)
    sw         $s2, 0x4($v0)
    jal        dlSetOtherMode
     or        $a0, $s1, $zero

# Fix: The light on what the hero holds
# Where: core `objDrawModel` 0x80035558
# Bug: Weapons are drawn in a colour that the model of their holder must set first, and only
#   models with bit 4 of the byte 0x71 do so. Fox's models have it, Sabre's older one does not, so his sword
#   was plain white. The original game does not show this, it comes from the change of the hero.
# Now: The colour is also set by every object that holds something.
# Seen: game
@core 80035558-800355F4
    addiu      $a0, $sp, 0x68
    lbu        $a1, 0xD7($sp)
    lbu        $t4, 0x71($t5)
    lbu        $a2, 0xD6($sp)
    lw         $t6, 0xC8($s0)
    andi       $t4, $t4, 0x4
    or         $t6, $t6, $t4
    beqz       $t6, .Lheld_done
     lbu       $a3, 0xD5($sp)
    lui        $t7, %hi(D_800B2E23)
    lbu        $t7, %lo(D_800B2E23)($t7)
    jal        dlSetEnvColour
     sw        $t7, 0x10($sp)
.Lheld_done:
    lbu        $v0, 0xFF($sp)
    addiu      $a0, $sp, 0x68
    lbu        $a1, 0xD7($sp)
    lbu        $a2, 0xD6($sp)
    lbu        $a3, 0xD5($sp)
    sw         $v0, 0x10($sp)
    jal        dlSetPrimColour
     sw        $v0, 0x48($sp)
    lh         $t9, 0x6($s0)
    lw         $t8, 0x68($sp)
    lui        $t2, 0xDB06
    andi       $t0, $t9, 0x200
    bnez       $t0, .L800356B0
     addiu     $t1, $t8, 0x8
    sw         $t1, 0x68($sp)
    ori        $t2, $t2, 0x000C
    sw         $t2, 0x0($t8)
    lhu        $t3, 0x34($s1)
    andi       $t5, $t3, 0x1
    sll        $t4, $t5, 2
    addu       $t6, $s1, $t4
    lw         $t7, 0xC($t6)
    sw         $t7, 0x4($t8)
    lw         $t9, 0x68($sp)
    addiu      $t8, $t2, 0x8
    addiu      $t0, $t9, 0x8
