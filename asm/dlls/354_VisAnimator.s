# DLL 354 (id 0x8091): VisAnimator (objects: VisAnimator)
# text 0x360, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VisAnimator_ctor
dll_dtor   VisAnimator_dtor
dll_export VisAnimator_setup  # 0
dll_export VisAnimator_control  # 1
dll_export VisAnimator_update  # 2
dll_export VisAnimator_print  # 3
dll_export VisAnimator_free  # 4
dll_export VisAnimator_getModelFlags  # 5
dll_export VisAnimator_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import trackFindBlock, 0x14
got_import trackGetBlockByIndex, 0x18
dll_gp_relocs
    .word VisAnimator_setup
    .word VisAnimator_control
dll_data_relocs
dll_got_end

dll_text

glabel VisAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VisAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VisAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lhu    $t6, 0xB0($s1)
/* 004C */ lw     $s0, 0xB8($s1)
/* 0050 */ addiu  $t0, $zero, 0x1
/* 0054 */ ori    $t7, $t6, 0x6000
/* 0058 */ sh     $t7, 0xB0($s1)
/* 005C */ lbu    $t8, 0x1B($s2)
/* 0060 */ sb     $t8, 0x1($s0)
/* 0064 */ lbu    $t9, 0x1C($s2)
/* 0068 */ sllv   $t1, $t0, $t9
/* 006C */ sb     $t1, 0x4($s0)
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ lh     $a0, 0x18($s2)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lbu    $t2, 0x4($s0)
/* 0084 */ lw     $gp, 0x20($sp)
/* 0088 */ and    $t3, $v0, $t2
/* 008C */ beqz   $t3, .LA0
/* 0090 */ nop
/* 0094 */ lb     $t4, 0x1($s0)
/* 0098 */ xori   $t5, $t4, 0x1
/* 009C */ sb     $t5, 0x1($s0)
.LA0:
/* 00A0 */ lw     $t9, GOT_trackFindBlock($gp)
/* 00A4 */ lwc1   $f12, 0xC($s1)
/* 00A8 */ lwc1   $f14, 0x10($s1)
/* 00AC */ jalr   $t9
/* 00B0 */ lw     $a2, 0x14($s1)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ or     $a0, $v0, $zero
/* 00BC */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ beqz   $v0, .LF0
/* 00D0 */ or     $a0, $v0, $zero
/* 00D4 */ lw     $t9, GOT_text($gp)
/* 00D8 */ or     $a1, $s1, $zero
/* 00DC */ or     $a2, $s0, $zero
/* 00E0 */ addiu  $t9, $t9, %lo(VisAnimator_apply)
/* 00E4 */ jalr   $t9
/* 00E8 */ or     $a3, $s2, $zero
/* 00EC */ lw     $gp, 0x20($sp)
.LF0:
/* 00F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F4 */ lh     $a0, 0x18($s2)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lbu    $t6, 0x4($s0)
/* 0104 */ lbu    $t8, 0x0($s0)
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ and    $t7, $v0, $t6
/* 0110 */ ori    $t0, $t8, 0x1
/* 0114 */ sb     $t7, 0x2($s0)
/* 0118 */ sb     $t7, 0x3($s0)
/* 011C */ sb     $t0, 0x0($s0)
/* 0120 */ lw     $ra, 0x24($sp)
/* 0124 */ lw     $s0, 0x14($sp)
/* 0128 */ lw     $s1, 0x18($sp)
/* 012C */ lw     $s2, 0x1C($sp)
/* 0130 */ jr     $ra
/* 0134 */ addiu  $sp, $sp, 0x28

# export 1
glabel VisAnimator_control
/* 0138 */ lui    $gp, 0x0
/* 013C */ ori    $gp, $gp, 0x0
/* 0140 */ nop
/* 0144 */ addiu  $sp, $sp, -0x30
/* 0148 */ sw     $ra, 0x1C($sp)
/* 014C */ sw     $gp, 0x18($sp)
/* 0150 */ sw     $s0, 0x14($sp)
/* 0154 */ or     $a1, $a0, $zero
/* 0158 */ lw     $t6, 0x4C($a1)
/* 015C */ lw     $t9, GOT_trackFindBlock($gp)
/* 0160 */ sw     $t6, 0x2C($sp)
/* 0164 */ lw     $s0, 0xB8($a1)
/* 0168 */ lw     $a2, 0x14($a1)
/* 016C */ lwc1   $f14, 0x10($a1)
/* 0170 */ lwc1   $f12, 0xC($a1)
/* 0174 */ jalr   $t9
/* 0178 */ sw     $a1, 0x30($sp)
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ or     $a0, $v0, $zero
/* 0184 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x18($sp)
/* 0194 */ lw     $a1, 0x30($sp)
/* 0198 */ bnez   $v0, .L1B0
/* 019C */ sw     $v0, 0x24($sp)
/* 01A0 */ lbu    $t7, 0x0($s0)
/* 01A4 */ ori    $t8, $t7, 0x1
/* 01A8 */ b      .L240
/* 01AC */ sb     $t8, 0x0($s0)
.L1B0:
/* 01B0 */ lw     $t9, 0x2C($sp)
/* 01B4 */ lh     $a0, 0x18($t9)
/* 01B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01BC */ sw     $a1, 0x30($sp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lbu    $t0, 0x4($s0)
/* 01CC */ lbu    $t2, 0x3($s0)
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ and    $t1, $v0, $t0
/* 01D8 */ lw     $a1, 0x30($sp)
/* 01DC */ andi   $v1, $t1, 0xFF
/* 01E0 */ beq    $v1, $t2, .L204
/* 01E4 */ sb     $t1, 0x2($s0)
/* 01E8 */ lb     $t3, 0x1($s0)
/* 01EC */ lbu    $t5, 0x0($s0)
/* 01F0 */ andi   $v1, $t1, 0xFF
/* 01F4 */ xori   $t4, $t3, 0x1
/* 01F8 */ ori    $t6, $t5, 0x1
/* 01FC */ sb     $t4, 0x1($s0)
/* 0200 */ sb     $t6, 0x0($s0)
.L204:
/* 0204 */ lbu    $t7, 0x0($s0)
/* 0208 */ sb     $v1, 0x3($s0)
/* 020C */ andi   $t8, $t7, 0x1
/* 0210 */ beql   $t8, $zero, .L244
/* 0214 */ lw     $ra, 0x1C($sp)
/* 0218 */ lw     $t9, GOT_text($gp)
/* 021C */ lw     $a0, 0x24($sp)
/* 0220 */ or     $a2, $s0, $zero
/* 0224 */ addiu  $t9, $t9, %lo(VisAnimator_apply)
/* 0228 */ jalr   $t9
/* 022C */ lw     $a3, 0x2C($sp)
/* 0230 */ lbu    $t9, 0x0($s0)
/* 0234 */ lw     $gp, 0x18($sp)
/* 0238 */ andi   $t0, $t9, 0xFFFE
/* 023C */ sb     $t0, 0x0($s0)
.L240:
/* 0240 */ lw     $ra, 0x1C($sp)
.L244:
/* 0244 */ lw     $s0, 0x14($sp)
/* 0248 */ addiu  $sp, $sp, 0x30
/* 024C */ jr     $ra
/* 0250 */ nop

# export 2
glabel VisAnimator_update
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ jr     $ra
/* 025C */ nop

# export 3
glabel VisAnimator_print
/* 0260 */ sw     $a0, 0x0($sp)
/* 0264 */ sw     $a1, 0x4($sp)
/* 0268 */ sw     $a2, 0x8($sp)
/* 026C */ sw     $a3, 0xC($sp)
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 4
glabel VisAnimator_free
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ sw     $a1, 0x4($sp)
/* 0280 */ jr     $ra
/* 0284 */ nop

# export 5
glabel VisAnimator_getModelFlags
/* 0288 */ sw     $a0, 0x0($sp)
/* 028C */ or     $v0, $zero, $zero
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 6
glabel VisAnimator_getStateSize
/* 0298 */ sw     $a0, 0x0($sp)
/* 029C */ sw     $a1, 0x4($sp)
/* 02A0 */ addiu  $v0, $zero, 0x5
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# shows or hides the shapes with one of its up to three numbers
glabel VisAnimator_apply
/* 02AC */ addiu  $sp, $sp, -0x8
/* 02B0 */ sw     $s0, 0x4($sp)
/* 02B4 */ or     $s0, $a2, $zero
/* 02B8 */ sw     $a1, 0xC($sp)
/* 02BC */ lh     $a1, 0x36($a0)
/* 02C0 */ lw     $v1, 0xC($a0)
/* 02C4 */ or     $v0, $zero, $zero
/* 02C8 */ blez   $a1, .L354
/* 02CC */ or     $a2, $v1, $zero
/* 02D0 */ lui    $t1, 0xFFDF
/* 02D4 */ ori    $t1, $t1, 0xFFFF
/* 02D8 */ lui    $t2, 0x20
.L2DC:
/* 02DC */ lbu    $v1, 0x14($a2)
/* 02E0 */ lbu    $t6, 0x1A($a3)
/* 02E4 */ addiu  $v0, $v0, 0x1
/* 02E8 */ beql   $t6, $v1, .L31C
/* 02EC */ lb     $t7, 0x1($s0)
/* 02F0 */ lbu    $t0, 0x1D($a3)
/* 02F4 */ beql   $t0, $zero, .L308
/* 02F8 */ lbu    $t0, 0x1E($a3)
/* 02FC */ beql   $t0, $v1, .L31C
/* 0300 */ lb     $t7, 0x1($s0)
/* 0304 */ lbu    $t0, 0x1E($a3)
.L308:
/* 0308 */ beql   $t0, $zero, .L34C
/* 030C */ slt    $at, $v0, $a1
/* 0310 */ bnel   $t0, $v1, .L34C
/* 0314 */ slt    $at, $v0, $a1
/* 0318 */ lb     $t7, 0x1($s0)
.L31C:
/* 031C */ beql   $t7, $zero, .L33C
/* 0320 */ lw     $t3, 0x0($a2)
/* 0324 */ lw     $t8, 0x0($a2)
/* 0328 */ and    $t9, $t8, $t1
/* 032C */ sw     $t9, 0x0($a2)
/* 0330 */ b      .L348
/* 0334 */ lh     $a1, 0x36($a0)
/* 0338 */ lw     $t3, 0x0($a2)
.L33C:
/* 033C */ or     $t4, $t3, $t2
/* 0340 */ sw     $t4, 0x0($a2)
/* 0344 */ lh     $a1, 0x36($a0)
.L348:
/* 0348 */ slt    $at, $v0, $a1
.L34C:
/* 034C */ bnez   $at, .L2DC
/* 0350 */ addiu  $a2, $a2, 0x18
.L354:
/* 0354 */ lw     $s0, 0x4($sp)
/* 0358 */ jr     $ra
/* 035C */ addiu  $sp, $sp, 0x8
