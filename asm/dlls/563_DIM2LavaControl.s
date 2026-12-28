# DLL 563 (id 0x8162): DIM2LavaControl (objects: DIM2LavaControl)
# text 0x3C0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   DIM2LavaControl_ctor
dll_dtor   DIM2LavaControl_dtor
dll_export DIM2LavaControl_setup  # 0
dll_export DIM2LavaControl_control  # 1
dll_export DIM2LavaControl_update  # 2
dll_export DIM2LavaControl_print  # 3
dll_export DIM2LavaControl_free  # 4
dll_export DIM2LavaControl_getModelFlags  # 5
dll_export DIM2LavaControl_getStateSize  # 6
dll_export DIM2LavaControl_cool  # 7
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objDrawModel, 0x14
got_import bitTableSet, 0x18
got_import objFindNearestInGroup, 0x1C
got_import gDLL_gameplay, 0x20
got_import envLightFxStart, 0x24
dll_gp_relocs
    .word DIM2LavaControl_setup
    .word DIM2LavaControl_print
    .word DIM2LavaControl_cool
    .word DIM2LavaControl_applyLevel
dll_data_relocs
dll_got_end

dll_text

glabel DIM2LavaControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2LavaControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2LavaControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $a3, 0xB8($s0)
/* 0040 */ lh     $t6, 0x1A($a1)
/* 0044 */ sb     $t6, 0x0($a3)
/* 0048 */ lb     $t7, 0x0($a3)
/* 004C */ sb     $t7, 0x1($a3)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lh     $a0, 0x1E($a1)
/* 0058 */ sw     $a3, 0x24($sp)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ beqz   $v0, .L78
/* 006C */ lw     $a3, 0x24($sp)
/* 0070 */ b      .L7C
/* 0074 */ addiu  $v0, $zero, 0x1
.L78:
/* 0078 */ or     $v0, $zero, $zero
.L7C:
/* 007C */ lb     $t8, 0x2($a3)
/* 0080 */ or     $t9, $t8, $v0
/* 0084 */ sb     $t9, 0x2($a3)
/* 0088 */ lb     $t0, 0x2($a3)
/* 008C */ andi   $t1, $t0, 0x1
/* 0090 */ beqz   $t1, .LB8
/* 0094 */ nop
/* 0098 */ lw     $t9, GOT_text($gp)
/* 009C */ or     $a0, $s0, $zero
/* 00A0 */ or     $a1, $a3, $zero
/* 00A4 */ addiu  $t9, $t9, %lo(DIM2LavaControl_applyLevel)
/* 00A8 */ jalr   $t9
/* 00AC */ or     $a2, $zero, $zero
/* 00B0 */ b      .LD4
/* 00B4 */ lw     $gp, 0x18($sp)
.LB8:
/* 00B8 */ lw     $t9, GOT_text($gp)
/* 00BC */ or     $a0, $s0, $zero
/* 00C0 */ or     $a1, $a3, $zero
/* 00C4 */ addiu  $t9, $t9, %lo(DIM2LavaControl_applyLevel)
/* 00C8 */ jalr   $t9
/* 00CC */ addiu  $a2, $zero, 0x3
/* 00D0 */ lw     $gp, 0x18($sp)
.LD4:
/* 00D4 */ lhu    $t2, 0xB0($s0)
/* 00D8 */ ori    $t3, $t2, 0xA000
/* 00DC */ sh     $t3, 0xB0($s0)
/* 00E0 */ lw     $ra, 0x1C($sp)
/* 00E4 */ lw     $s0, 0x14($sp)
/* 00E8 */ jr     $ra
/* 00EC */ addiu  $sp, $sp, 0x28

# export 1
glabel DIM2LavaControl_control
/* 00F0 */ sw     $a0, 0x0($sp)
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 2
glabel DIM2LavaControl_update
/* 00FC */ sw     $a0, 0x0($sp)
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 3
glabel DIM2LavaControl_print
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x28
/* 0118 */ sw     $ra, 0x24($sp)
/* 011C */ sw     $gp, 0x20($sp)
/* 0120 */ lb     $t6, 0x3F($sp)
/* 0124 */ lw     $t7, 0x38($sp)
/* 0128 */ lui    $at, 0x3F80
/* 012C */ beql   $t6, $zero, .L150
/* 0130 */ lw     $ra, 0x24($sp)
/* 0134 */ lw     $t9, GOT_objDrawModel($gp)
/* 0138 */ mtc1   $at, $f18
/* 013C */ sw     $t7, 0x10($sp)
/* 0140 */ jalr   $t9
/* 0144 */ swc1   $f18, 0x14($sp)
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ lw     $ra, 0x24($sp)
.L150:
/* 0150 */ addiu  $sp, $sp, 0x28
/* 0154 */ jr     $ra
/* 0158 */ nop

# export 4
glabel DIM2LavaControl_free
/* 015C */ sw     $a0, 0x0($sp)
/* 0160 */ sw     $a1, 0x4($sp)
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 5
glabel DIM2LavaControl_getModelFlags
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ or     $v0, $zero, $zero
/* 0174 */ jr     $ra
/* 0178 */ nop

# export 6
glabel DIM2LavaControl_getStateSize
/* 017C */ sw     $a0, 0x0($sp)
/* 0180 */ sw     $a1, 0x4($sp)
/* 0184 */ addiu  $v0, $zero, 0x3
/* 0188 */ jr     $ra
/* 018C */ nop

# export 7, called when a snowball falls into the lava; counts down and sets the bit at 0
# export 7
glabel DIM2LavaControl_cool
/* 0190 */ lui    $gp, 0x0
/* 0194 */ ori    $gp, $gp, 0x0
/* 0198 */ nop
/* 019C */ addiu  $sp, $sp, -0x28
/* 01A0 */ sw     $ra, 0x1C($sp)
/* 01A4 */ sw     $gp, 0x18($sp)
/* 01A8 */ sw     $a0, 0x28($sp)
/* 01AC */ lw     $t6, 0x28($sp)
/* 01B0 */ lw     $a3, 0xB8($t6)
/* 01B4 */ lb     $t7, 0x2($a3)
/* 01B8 */ andi   $t8, $t7, 0x1
/* 01BC */ bnel   $t8, $zero, .L238
/* 01C0 */ lw     $ra, 0x1C($sp)
/* 01C4 */ lb     $a2, 0x0($a3)
/* 01C8 */ lw     $t9, 0x28($sp)
/* 01CC */ blez   $a2, .L218
/* 01D0 */ lw     $v0, 0x4C($t9)
/* 01D4 */ addiu  $t0, $a2, -0x1
/* 01D8 */ sb     $t0, 0x0($a3)
/* 01DC */ lb     $a2, 0x0($a3)
/* 01E0 */ bnez   $a2, .L218
/* 01E4 */ nop
/* 01E8 */ lb     $t1, 0x2($a3)
/* 01EC */ addiu  $a1, $zero, 0x1
/* 01F0 */ ori    $t2, $t1, 0x1
/* 01F4 */ sb     $t2, 0x2($a3)
/* 01F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01FC */ lh     $a0, 0x1E($v0)
/* 0200 */ sw     $a3, 0x24($sp)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $a3, 0x24($sp)
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ lb     $a2, 0x0($a3)
.L218:
/* 0218 */ lw     $t9, GOT_text($gp)
/* 021C */ lw     $a0, 0x28($sp)
/* 0220 */ or     $a1, $a3, $zero
/* 0224 */ addiu  $t9, $t9, %lo(DIM2LavaControl_applyLevel)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x18($sp)
/* 0234 */ lw     $ra, 0x1C($sp)
.L238:
/* 0238 */ addiu  $sp, $sp, 0x28
/* 023C */ jr     $ra
/* 0240 */ nop

# passes count/total to the nearest object of group 0x1D and sets one of four light effects
glabel DIM2LavaControl_applyLevel
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x48
/* 0254 */ sw     $ra, 0x24($sp)
/* 0258 */ sw     $gp, 0x20($sp)
/* 025C */ sw     $a0, 0x48($sp)
/* 0260 */ sw     $a2, 0x50($sp)
/* 0264 */ lw     $t7, GOT_data($gp)
/* 0268 */ addiu  $t6, $sp, 0x38
/* 026C */ addiu  $a0, $zero, 0x1D
/* 0270 */ addiu  $t7, $t7, %lo(data_0)
/* 0274 */ lw     $at, 0x0($t7)
/* 0278 */ lw     $t0, 0x4($t7)
/* 027C */ addiu  $a2, $sp, 0x44
/* 0280 */ sw     $at, 0x0($t6)
/* 0284 */ sw     $t0, 0x4($t6)
/* 0288 */ lb     $v0, 0x0($a1)
/* 028C */ lui    $at, 0x43FA
/* 0290 */ mtc1   $at, $f16
/* 0294 */ bnel   $v0, $zero, .L2AC
/* 0298 */ lb     $t1, 0x1($a1)
/* 029C */ mtc1   $zero, $f0
/* 02A0 */ b      .L2C0
/* 02A4 */ nop
/* 02A8 */ lb     $t1, 0x1($a1)
.L2AC:
/* 02AC */ mtc1   $v0, $f4
/* 02B0 */ mtc1   $t1, $f8
/* 02B4 */ cvt.s.w $f6, $f4
/* 02B8 */ cvt.s.w $f10, $f8
/* 02BC */ div.s  $f0, $f6, $f10
.L2C0:
/* 02C0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 02C4 */ swc1   $f16, 0x44($sp)
/* 02C8 */ lw     $a1, 0x48($sp)
/* 02CC */ jalr   $t9
/* 02D0 */ swc1   $f0, 0x40($sp)
/* 02D4 */ lw     $gp, 0x20($sp)
/* 02D8 */ lwc1   $f0, 0x40($sp)
/* 02DC */ beqz   $v0, .L34C
/* 02E0 */ or     $a0, $v0, $zero
/* 02E4 */ sw     $v0, 0x30($sp)
/* 02E8 */ lw     $t2, 0x68($v0)
/* 02EC */ mfc1   $a1, $f0
/* 02F0 */ lw     $t3, 0x0($t2)
/* 02F4 */ lw     $t9, 0x20($t3)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $a0, 0x30($sp)
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ addiu  $a1, $zero, 0x1
/* 030C */ lw     $t4, 0x68($a0)
/* 0310 */ lw     $t5, 0x0($t4)
/* 0314 */ lw     $t9, 0x24($t5)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $a0, 0x30($sp)
/* 0324 */ lw     $gp, 0x20($sp)
/* 0328 */ addiu  $a1, $zero, 0xB3
/* 032C */ lw     $t8, 0x68($a0)
/* 0330 */ addiu  $a2, $zero, 0x18
/* 0334 */ addiu  $a3, $zero, 0x18
/* 0338 */ lw     $t6, 0x0($t8)
/* 033C */ lw     $t9, 0x28($t6)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x20($sp)
.L34C:
/* 034C */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0350 */ lw     $t7, 0x0($t7)
/* 0354 */ lw     $t0, 0x0($t7)
/* 0358 */ lw     $t9, 0x98($t0)  # gDLL_gameplay[37]
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $t1, 0x50($sp)
/* 0368 */ addiu  $t3, $sp, 0x38
/* 036C */ lh     $t5, 0x8($v0)
/* 0370 */ sll    $t2, $t1, 1
/* 0374 */ addu   $t4, $t2, $t3
/* 0378 */ lh     $v1, 0x0($t4)
/* 037C */ lw     $a0, 0x48($sp)
/* 0380 */ lw     $gp, 0x20($sp)
/* 0384 */ beq    $t5, $v1, .L3A8
/* 0388 */ or     $a1, $a0, $zero
/* 038C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0390 */ andi   $a2, $v1, 0xFFFF
/* 0394 */ or     $a3, $zero, $zero
/* 0398 */ sw     $zero, 0x10($sp)
/* 039C */ jalr   $t9
/* 03A0 */ sw     $zero, 0x14($sp)
/* 03A4 */ lw     $gp, 0x20($sp)
.L3A8:
/* 03A8 */ lw     $ra, 0x24($sp)
/* 03AC */ addiu  $sp, $sp, 0x48
/* 03B0 */ jr     $ra
/* 03B4 */ nop
/* 03B8 */ nop
/* 03BC */ nop

dll_data
data_0:
    .word 0x0120011F
    .word 0x011E011A
    .word 0x00000000
    .word 0x00000000
