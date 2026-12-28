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
