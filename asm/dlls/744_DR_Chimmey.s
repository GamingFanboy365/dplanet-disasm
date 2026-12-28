# DLL 744 (id 0x8217): DR_Chimmey (objects: DR_Chimmey)
# text 0x4E0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   DR_Chimmey_ctor
dll_dtor   DR_Chimmey_dtor
dll_export DR_Chimmey_setup  # 0
dll_export DR_Chimmey_control  # 1
dll_export DR_Chimmey_update  # 2
dll_export DR_Chimmey_print  # 3
dll_export DR_Chimmey_free  # 4
dll_export DR_Chimmey_getModelFlags  # 5
dll_export DR_Chimmey_getStateSize  # 6
dll_export DR_Chimmey_takeHits  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objNewPlacement, 0x14
got_import objSetupObject, 0x18
got_import envLightFxStart, 0x1C
got_import objGetSidekick, 0x20
got_import objGetPlayer, 0x24
got_import vec3fDistanceSquared, 0x28
got_import diPrintf, 0x2C
got_import D_8008C950, 0x30
got_import objFreeObject, 0x34
got_import objDrawModel, 0x38
got_import objFreeObjectType, 0x3C
got_import gDLL_camcontrol, 0x40
dll_gp_relocs
    .word DR_Chimmey_setup
    .word DR_Chimmey_control
    .word DR_Chimmey_print
    .word DR_Chimmey_free
    .word DR_Chimmey_setCamera
dll_data_relocs
dll_got_end

dll_text

glabel DR_Chimmey_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Chimmey_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Chimmey_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lb     $t6, 0x18($a2)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ addiu  $t1, $zero, 0x3
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a0)
/* 0050 */ lh     $t8, 0x1C($a2)
/* 0054 */ addiu  $a1, $zero, 0x33
/* 0058 */ sb     $t8, 0x18($v0)
/* 005C */ lh     $t9, 0x1A($a2)
/* 0060 */ mtc1   $t9, $f4
/* 0064 */ nop
/* 0068 */ cvt.s.w $f6, $f4
/* 006C */ swc1   $f6, 0xC($v0)
/* 0070 */ lh     $t0, 0x1E($a2)
/* 0074 */ sb     $t1, 0x16($v0)
/* 0078 */ sh     $t0, 0x14($v0)
/* 007C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ addiu  $sp, $sp, 0x20
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 1
glabel DR_Chimmey_control
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x40
/* 00AC */ sw     $s1, 0x24($sp)
/* 00B0 */ or     $s1, $a0, $zero
/* 00B4 */ sw     $ra, 0x2C($sp)
/* 00B8 */ sw     $gp, 0x28($sp)
/* 00BC */ sw     $s0, 0x20($sp)
/* 00C0 */ lw     $t6, 0x4C($s1)
/* 00C4 */ sw     $t6, 0x38($sp)
/* 00C8 */ lw     $s0, 0xB8($s1)
/* 00CC */ lb     $t7, 0x17($s0)
/* 00D0 */ bnel   $t7, $zero, .L20C
/* 00D4 */ lw     $t6, 0x0($s0)
/* 00D8 */ lb     $t8, 0x16($s0)
/* 00DC */ bgtz   $t8, .L178
/* 00E0 */ nop
/* 00E4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 00E8 */ addiu  $a0, $zero, 0x24
/* 00EC */ addiu  $a1, $zero, 0x1B5
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x28($sp)
/* 00FC */ addiu  $t9, $zero, 0x2
/* 0100 */ sb     $t9, 0x4($v0)
/* 0104 */ lw     $t9, GOT_objSetupObject($gp)
/* 0108 */ sw     $zero, 0x10($sp)
/* 010C */ or     $a0, $v0, $zero
/* 0110 */ addiu  $a1, $zero, 0x5
/* 0114 */ addiu  $a2, $zero, -0x1
/* 0118 */ jalr   $t9
/* 011C */ addiu  $a3, $zero, -0x1
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $t0, $zero, 0x1
/* 0128 */ addiu  $t1, $zero, 0x82
/* 012C */ lw     $t9, GOT_text($gp)
/* 0130 */ sw     $v0, 0x0($s0)
/* 0134 */ sb     $t0, 0x17($s0)
/* 0138 */ addiu  $t9, $t9, %lo(DR_Chimmey_setCamera)
/* 013C */ sw     $t1, 0x10($s0)
/* 0140 */ addiu  $a0, $zero, 0x1
/* 0144 */ jalr   $t9
/* 0148 */ addiu  $a1, $zero, 0x1
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ or     $a0, $s1, $zero
/* 0154 */ or     $a1, $s1, $zero
/* 0158 */ lw     $t9, GOT_envLightFxStart($gp)
/* 015C */ addiu  $a2, $zero, 0x24D
/* 0160 */ or     $a3, $zero, $zero
/* 0164 */ sw     $zero, 0x10($sp)
/* 0168 */ jalr   $t9
/* 016C */ sw     $zero, 0x14($sp)
/* 0170 */ b      .L208
/* 0174 */ lw     $gp, 0x28($sp)
.L178:
/* 0178 */ lw     $t9, GOT_objGetSidekick($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ beqz   $v0, .L208
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0190 */ sw     $v0, 0x34($sp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x28($sp)
/* 01A0 */ addiu  $a0, $s1, 0x18
/* 01A4 */ addiu  $a1, $v0, 0x18
/* 01A8 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $t2, 0x38($sp)
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ lw     $a2, 0x34($sp)
/* 01C0 */ lh     $v0, 0x1C($t2)
/* 01C4 */ multu  $v0, $v0
/* 01C8 */ mflo   $t3
/* 01CC */ mtc1   $t3, $f4
/* 01D0 */ nop
/* 01D4 */ cvt.s.w $f6, $f4
/* 01D8 */ c.le.s $f0, $f6
/* 01DC */ nop
/* 01E0 */ bc1fl  .L20C
/* 01E4 */ lw     $t6, 0x0($s0)
/* 01E8 */ lw     $t4, 0x68($a2)
/* 01EC */ or     $a0, $a2, $zero
/* 01F0 */ addiu  $a1, $zero, 0x4
/* 01F4 */ lw     $t5, 0x0($t4)
/* 01F8 */ lw     $t9, 0x3C($t5)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x28($sp)
.L208:
/* 0208 */ lw     $t6, 0x0($s0)
.L20C:
/* 020C */ beql   $t6, $zero, .L2F0
/* 0210 */ lw     $ra, 0x2C($sp)
/* 0214 */ lw     $a1, 0x10($s0)
/* 0218 */ beql   $a1, $zero, .L2F0
/* 021C */ lw     $ra, 0x2C($sp)
/* 0220 */ lw     $t9, GOT_diPrintf($gp)
/* 0224 */ lw     $a0, GOT_ro($gp)
/* 0228 */ jalr   $t9
/* 022C */ addiu  $a0, $a0, %lo(ro_0)
/* 0230 */ lw     $a0, 0x0($s0)
/* 0234 */ lwc1   $f8, 0x10($s1)
/* 0238 */ lwc1   $f10, 0xC($s0)
/* 023C */ lw     $a1, 0xC($s1)
/* 0240 */ lw     $a3, 0x14($s1)
/* 0244 */ sw     $zero, 0x14($sp)
/* 0248 */ sw     $zero, 0x10($sp)
/* 024C */ lw     $t7, 0x68($a0)
/* 0250 */ add.s  $f16, $f8, $f10
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ lw     $t8, 0x0($t7)
/* 025C */ mfc1   $a2, $f16
/* 0260 */ lw     $t9, 0x20($t8)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ lw     $t0, 0x10($s0)
/* 0274 */ lw     $t1, GOT_D_8008C950($gp)
/* 0278 */ lbu    $t1, 0x0($t1)
/* 027C */ subu   $t2, $t0, $t1
/* 0280 */ bgtz   $t2, .L2EC
/* 0284 */ sw     $t2, 0x10($s0)
/* 0288 */ lw     $t9, GOT_objFreeObject($gp)
/* 028C */ lw     $a0, 0x0($s0)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ addiu  $t4, $zero, 0x1
/* 02A0 */ sw     $zero, 0x0($s0)
/* 02A4 */ lw     $t9, GOT_text($gp)
/* 02A8 */ sw     $zero, 0x10($s0)
/* 02AC */ sb     $zero, 0x17($s0)
/* 02B0 */ addiu  $t9, $t9, %lo(DR_Chimmey_setCamera)
/* 02B4 */ sb     $t4, 0x16($s0)
/* 02B8 */ addiu  $a0, $zero, 0x1
/* 02BC */ jalr   $t9
/* 02C0 */ or     $a1, $zero, $zero
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ or     $a0, $s1, $zero
/* 02CC */ or     $a1, $s1, $zero
/* 02D0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 02D4 */ addiu  $a2, $zero, 0x24E
/* 02D8 */ or     $a3, $zero, $zero
/* 02DC */ sw     $zero, 0x10($sp)
/* 02E0 */ jalr   $t9
/* 02E4 */ sw     $zero, 0x14($sp)
/* 02E8 */ lw     $gp, 0x28($sp)
.L2EC:
/* 02EC */ lw     $ra, 0x2C($sp)
.L2F0:
/* 02F0 */ lw     $s0, 0x20($sp)
/* 02F4 */ lw     $s1, 0x24($sp)
/* 02F8 */ jr     $ra
/* 02FC */ addiu  $sp, $sp, 0x40

# export 2
glabel DR_Chimmey_update
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 3
glabel DR_Chimmey_print
/* 030C */ lui    $gp, 0x0
/* 0310 */ ori    $gp, $gp, 0x0
/* 0314 */ nop
/* 0318 */ addiu  $sp, $sp, -0x28
/* 031C */ sw     $ra, 0x24($sp)
/* 0320 */ sw     $gp, 0x20($sp)
/* 0324 */ lb     $t6, 0x3F($sp)
/* 0328 */ lw     $t7, 0x38($sp)
/* 032C */ lui    $at, 0x3F80
/* 0330 */ beql   $t6, $zero, .L354
/* 0334 */ lw     $ra, 0x24($sp)
/* 0338 */ lw     $t9, GOT_objDrawModel($gp)
/* 033C */ mtc1   $at, $f18
/* 0340 */ sw     $t7, 0x10($sp)
/* 0344 */ jalr   $t9
/* 0348 */ swc1   $f18, 0x14($sp)
/* 034C */ lw     $gp, 0x20($sp)
/* 0350 */ lw     $ra, 0x24($sp)
.L354:
/* 0354 */ addiu  $sp, $sp, 0x28
/* 0358 */ jr     $ra
/* 035C */ nop

# export 4
glabel DR_Chimmey_free
/* 0360 */ lui    $gp, 0x0
/* 0364 */ ori    $gp, $gp, 0x0
/* 0368 */ nop
/* 036C */ addiu  $sp, $sp, -0x20
/* 0370 */ sw     $ra, 0x1C($sp)
/* 0374 */ sw     $gp, 0x18($sp)
/* 0378 */ sw     $a1, 0x24($sp)
/* 037C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0380 */ addiu  $a1, $zero, 0x33
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ lw     $ra, 0x1C($sp)
/* 0394 */ addiu  $sp, $sp, 0x20
/* 0398 */ jr     $ra
/* 039C */ nop

# export 5
glabel DR_Chimmey_getModelFlags
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ or     $v0, $zero, $zero
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 6
glabel DR_Chimmey_getStateSize
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ sw     $a1, 0x4($sp)
/* 03B8 */ addiu  $v0, $zero, 0x1C
/* 03BC */ jr     $ra
/* 03C0 */ nop

# lowers its counter by n; true when it is used up
# export 7
glabel DR_Chimmey_takeHits
/* 03C4 */ lw     $v0, 0xB8($a0)
/* 03C8 */ lb     $t6, 0x16($v0)
/* 03CC */ subu   $t7, $t6, $a1
/* 03D0 */ sb     $t7, 0x16($v0)
/* 03D4 */ lb     $t8, 0x16($v0)
/* 03D8 */ or     $v0, $zero, $zero
/* 03DC */ bgtz   $t8, .L3EC
/* 03E0 */ nop
/* 03E4 */ jr     $ra
/* 03E8 */ addiu  $v0, $zero, 0x1
.L3EC:
/* 03EC */ jr     $ra
/* 03F0 */ nop

# switches to camera mode 0x5A looking at it, or back to normal
glabel DR_Chimmey_setCamera
/* 03F4 */ lui    $gp, 0x0
/* 03F8 */ ori    $gp, $gp, 0x0
/* 03FC */ nop
/* 0400 */ addiu  $sp, $sp, -0x40
/* 0404 */ sw     $ra, 0x2C($sp)
/* 0408 */ sw     $gp, 0x28($sp)
/* 040C */ sw     $a0, 0x40($sp)
/* 0410 */ sw     $a1, 0x44($sp)
/* 0414 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lhu    $t6, 0xB0($v0)
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ lbu    $t8, 0x47($sp)
/* 042C */ andi   $t7, $t6, 0x1000
/* 0430 */ bnel   $t7, $zero, .L4D0
/* 0434 */ lw     $ra, 0x2C($sp)
/* 0438 */ bnez   $t8, .L480
/* 043C */ lw     $t2, 0x40($sp)
/* 0440 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 0444 */ addiu  $t9, $zero, 0xFF
/* 0448 */ sw     $t9, 0x18($sp)
/* 044C */ lw     $t0, 0x0($t0)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ sw     $zero, 0x14($sp)
/* 0458 */ lw     $t1, 0x0($t0)
/* 045C */ addiu  $a0, $zero, 0x54
/* 0460 */ or     $a1, $zero, $zero
/* 0464 */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 0468 */ addiu  $a2, $zero, 0x3
/* 046C */ or     $a3, $zero, $zero
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ b      .L4CC
/* 047C */ lw     $gp, 0x28($sp)
.L480:
/* 0480 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 0484 */ addiu  $t3, $zero, 0x1
/* 0488 */ addiu  $t4, $sp, 0x38
/* 048C */ lw     $t6, 0x0($t6)
/* 0490 */ addiu  $t5, $zero, 0xFF
/* 0494 */ sw     $t2, 0x38($sp)
/* 0498 */ sb     $t3, 0x3C($sp)
/* 049C */ sw     $t5, 0x18($sp)
/* 04A0 */ sw     $t4, 0x10($sp)
/* 04A4 */ sw     $zero, 0x14($sp)
/* 04A8 */ lw     $t7, 0x0($t6)
/* 04AC */ addiu  $a0, $zero, 0x5A
/* 04B0 */ addiu  $a1, $zero, 0x1
/* 04B4 */ lw     $t9, 0x1C($t7)  # gDLL_camcontrol[6]
/* 04B8 */ addiu  $a2, $zero, 0x3
/* 04BC */ addiu  $a3, $zero, 0x8
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x28($sp)
.L4CC:
/* 04CC */ lw     $ra, 0x2C($sp)
.L4D0:
/* 04D0 */ addiu  $sp, $sp, 0x40
/* 04D4 */ jr     $ra
/* 04D8 */ nop
/* 04DC */ nop

dll_rodata
ro_0:
    .asciz " TIME %i "
    .balign 4
    .asciz " Chim Freed "
    .balign 4
    .word 0x00000000
