# DLL 305 (id 0x8060): PortalSpellDoor (objects: PortalSpellDoor)
# text 0x590, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   PortalSpellDoor_ctor
dll_dtor   PortalSpellDoor_dtor
dll_export PortalSpellDoor_setup  # 0
dll_export PortalSpellDoor_control  # 1
dll_export PortalSpellDoor_update  # 2
dll_export PortalSpellDoor_print  # 3
dll_export PortalSpellDoor_free  # 4
dll_export PortalSpellDoor_getModelFlags  # 5
dll_export PortalSpellDoor_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import hitLinesArePending, 0x14
got_import hitLinesEnable, 0x18
got_import objGetPlayer, 0x1C
got_import objFreeObject, 0x20
got_import bitTableSet, 0x24
got_import D_8008C950, 0x28
got_import mathSinF, 0x2C
got_import mathCosF, 0x30
got_import gDLL_animseq, 0x34
got_import objDrawModel, 0x38
got_import objNewPlacement, 0x3C
got_import objSetupObject, 0x40
dll_gp_relocs
    .word PortalSpellDoor_setup
    .word PortalSpellDoor_control
    .word PortalSpellDoor_print
    .word PortalSpellDoor_free
    .word PortalSpellDoor_createAnim
dll_data_relocs
dll_got_end

dll_text

glabel PortalSpellDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel PortalSpellDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel PortalSpellDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ or     $a3, $a1, $zero
/* 003C */ lb     $t6, 0x18($a3)
/* 0040 */ lw     $t0, 0xB8($s0)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($s0)
/* 004C */ lh     $t8, 0x1C($a3)
/* 0050 */ sll    $t9, $t8, 8
/* 0054 */ sh     $t9, 0x2($s0)
/* 0058 */ lh     $v1, 0x1A($a3)
/* 005C */ beql   $v1, $zero, .L104
/* 0060 */ lui    $at, 0x3F00
/* 0064 */ bnez   $a2, .LDC
/* 0068 */ lui    $at, 0x3C80
/* 006C */ mtc1   $v1, $f4
/* 0070 */ lw     $v0, 0x50($s0)
/* 0074 */ lui    $at, 0x3C80
/* 0078 */ cvt.s.w $f6, $f4
/* 007C */ lwc1   $f8, 0x4($v0)
/* 0080 */ mtc1   $at, $f0
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ mul.s  $f10, $f6, $f8
/* 008C */ nop
/* 0090 */ mul.s  $f16, $f10, $f0
/* 0094 */ swc1   $f16, 0x8($s0)
/* 0098 */ lh     $t1, 0x1A($a3)
/* 009C */ lwc1   $f6, %lo(ro_8)($at)
/* 00A0 */ lui    $at, 0x4280
/* 00A4 */ mtc1   $t1, $f18
/* 00A8 */ nop
/* 00AC */ cvt.s.w $f4, $f18
/* 00B0 */ mul.s  $f8, $f4, $f6
/* 00B4 */ mtc1   $at, $f4
/* 00B8 */ mul.s  $f10, $f8, $f0
/* 00BC */ swc1   $f10, 0x8($s0)
/* 00C0 */ lwc1   $f16, 0x8($s0)
/* 00C4 */ swc1   $f16, 0x4($v0)
/* 00C8 */ lw     $t2, 0x50($s0)
/* 00CC */ lwc1   $f18, 0x4($t2)
/* 00D0 */ mul.s  $f6, $f18, $f4
/* 00D4 */ b      .L100
/* 00D8 */ swc1   $f6, 0xA8($s0)
.LDC:
/* 00DC */ mtc1   $v1, $f8
/* 00E0 */ mtc1   $at, $f0
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ cvt.s.w $f10, $f8
/* 00EC */ lwc1   $f16, %lo(ro_C)($at)
/* 00F0 */ mul.s  $f18, $f10, $f16
/* 00F4 */ nop
/* 00F8 */ mul.s  $f4, $f18, $f0
/* 00FC */ swc1   $f4, 0x8($s0)
.L100:
/* 0100 */ lui    $at, 0x3F00
.L104:
/* 0104 */ mtc1   $at, $f8
/* 0108 */ lwc1   $f6, 0xA8($s0)
/* 010C */ mul.s  $f10, $f6, $f8
/* 0110 */ swc1   $f10, 0x4($t0)
/* 0114 */ lw     $t9, GOT_bitTableGet($gp)
/* 0118 */ lh     $a0, 0x1E($a3)
/* 011C */ sw     $t0, 0x24($sp)
/* 0120 */ jalr   $t9
/* 0124 */ sw     $a3, 0x2C($sp)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ beqz   $v0, .L18C
/* 0130 */ lw     $a3, 0x2C($sp)
/* 0134 */ lb     $t3, 0x19($a3)
/* 0138 */ beql   $t3, $zero, .L178
/* 013C */ lh     $t4, 0x6($s0)
/* 0140 */ lw     $t9, GOT_hitLinesArePending($gp)
/* 0144 */ sw     $a3, 0x2C($sp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ bnez   $v0, .L174
/* 0158 */ lw     $a3, 0x2C($sp)
/* 015C */ lw     $t9, GOT_hitLinesEnable($gp)
/* 0160 */ lb     $a0, 0x19($a3)
/* 0164 */ lw     $a1, 0x30($s0)
/* 0168 */ jalr   $t9
/* 016C */ or     $a2, $zero, $zero
/* 0170 */ lw     $gp, 0x18($sp)
.L174:
/* 0174 */ lh     $t4, 0x6($s0)
.L178:
/* 0178 */ lhu    $t6, 0xB0($s0)
/* 017C */ ori    $t5, $t4, 0x4000
/* 0180 */ ori    $t7, $t6, 0xE000
/* 0184 */ sh     $t5, 0x6($s0)
/* 0188 */ sh     $t7, 0xB0($s0)
.L18C:
/* 018C */ lw     $t9, 0x24($sp)
/* 0190 */ addiu  $t8, $zero, -0x1
/* 0194 */ sw     $t8, 0x8($t9)
/* 0198 */ lw     $ra, 0x1C($sp)
/* 019C */ lw     $s0, 0x14($sp)
/* 01A0 */ jr     $ra
/* 01A4 */ addiu  $sp, $sp, 0x28

# export 1
glabel PortalSpellDoor_control
/* 01A8 */ lui    $gp, 0x0
/* 01AC */ ori    $gp, $gp, 0x0
/* 01B0 */ nop
/* 01B4 */ addiu  $sp, $sp, -0x40
/* 01B8 */ sw     $s1, 0x1C($sp)
/* 01BC */ or     $s1, $a0, $zero
/* 01C0 */ sw     $ra, 0x24($sp)
/* 01C4 */ sw     $gp, 0x20($sp)
/* 01C8 */ sw     $s0, 0x18($sp)
/* 01CC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $t6, 0x4C($s1)
/* 01DC */ lw     $s0, 0xB8($s1)
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ sw     $t6, 0x34($sp)
/* 01E8 */ lw     $t7, 0xC($s0)
/* 01EC */ or     $a2, $v0, $zero
/* 01F0 */ srl    $t8, $t7, 31
/* 01F4 */ beql   $t8, $zero, .L2B4
/* 01F8 */ lw     $t7, 0x68($a2)
/* 01FC */ lh     $t9, 0x6($s1)
/* 0200 */ ori    $t0, $t9, 0x4000
/* 0204 */ sh     $t0, 0x6($s1)
/* 0208 */ lw     $a0, 0x0($s0)
/* 020C */ beql   $a0, $zero, .L234
/* 0210 */ lw     $t1, 0x68($a2)
/* 0214 */ lw     $t9, GOT_objFreeObject($gp)
/* 0218 */ sw     $v0, 0x3C($sp)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x20($sp)
/* 0228 */ lw     $a2, 0x3C($sp)
/* 022C */ sw     $zero, 0x0($s0)
/* 0230 */ lw     $t1, 0x68($a2)
.L234:
/* 0234 */ or     $a0, $a2, $zero
/* 0238 */ addiu  $a1, $zero, -0x1
/* 023C */ lw     $t2, 0x0($t1)
/* 0240 */ lw     $t9, 0xD0($t2)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x20($sp)
/* 0250 */ lw     $t3, 0x34($sp)
/* 0254 */ addiu  $a1, $zero, 0x1
/* 0258 */ lw     $t9, GOT_bitTableSet($gp)
/* 025C */ lh     $a0, 0x1E($t3)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $t4, 0x34($sp)
/* 026C */ lw     $gp, 0x20($sp)
/* 0270 */ lb     $t5, 0x19($t4)
/* 0274 */ beql   $t5, $zero, .L2F0
/* 0278 */ lw     $v0, 0x8($s0)
/* 027C */ lw     $t9, GOT_hitLinesArePending($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ bnez   $v0, .L2EC
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 0294 */ lw     $t6, 0x34($sp)
/* 0298 */ lw     $a1, 0x30($s1)
/* 029C */ or     $a2, $zero, $zero
/* 02A0 */ jalr   $t9
/* 02A4 */ lb     $a0, 0x19($t6)
/* 02A8 */ b      .L2EC
/* 02AC */ lw     $gp, 0x20($sp)
/* 02B0 */ lw     $t7, 0x68($a2)
.L2B4:
/* 02B4 */ or     $a0, $a2, $zero
/* 02B8 */ lw     $t8, 0x0($t7)
/* 02BC */ lw     $t9, 0xCC($t8)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ addiu  $at, $zero, 0x5BD
/* 02CC */ bne    $v0, $at, .L2EC
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $t0, 0x8($s0)
/* 02D8 */ addiu  $at, $zero, -0x1
/* 02DC */ addiu  $t1, $zero, 0x9D
/* 02E0 */ bnel   $t0, $at, .L2F0
/* 02E4 */ lw     $v0, 0x8($s0)
/* 02E8 */ sw     $t1, 0x8($s0)
.L2EC:
/* 02EC */ lw     $v0, 0x8($s0)
.L2F0:
/* 02F0 */ addiu  $at, $zero, -0x1
/* 02F4 */ beql   $v0, $at, .L3EC
/* 02F8 */ lw     $ra, 0x24($sp)
/* 02FC */ lw     $t2, GOT_D_8008C950($gp)
/* 0300 */ lui    $at, 0x3F00
/* 0304 */ lbu    $t2, 0x0($t2)
/* 0308 */ subu   $t3, $v0, $t2
/* 030C */ bgez   $t3, .L3E8
/* 0310 */ sw     $t3, 0x8($s0)
/* 0314 */ lbu    $t5, 0xAF($s1)
/* 0318 */ lw     $v0, 0x50($s1)
/* 031C */ mtc1   $at, $f6
/* 0320 */ ori    $t6, $t5, 0x8
/* 0324 */ sb     $t6, 0xAF($s1)
/* 0328 */ lwc1   $f4, 0x4($v0)
/* 032C */ lw     $t9, GOT_text($gp)
/* 0330 */ or     $a0, $s1, $zero
/* 0334 */ mul.s  $f8, $f4, $f6
/* 0338 */ addiu  $t9, $t9, %lo(PortalSpellDoor_createAnim)
/* 033C */ jalr   $t9
/* 0340 */ swc1   $f8, 0x4($v0)
/* 0344 */ lw     $gp, 0x20($sp)
/* 0348 */ sw     $v0, 0x0($s0)
/* 034C */ lh     $a0, 0x0($s1)
/* 0350 */ lw     $t9, GOT_mathSinF($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x20($sp)
/* 0360 */ swc1   $f0, 0x2C($sp)
/* 0364 */ lh     $a0, 0x0($s1)
/* 0368 */ lw     $t9, GOT_mathCosF($gp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x20($sp)
/* 0378 */ lwc1   $f2, 0x4($s0)
/* 037C */ lwc1   $f10, 0x2C($sp)
/* 0380 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0384 */ mtc1   $zero, $f14
/* 0388 */ mul.s  $f12, $f10, $f2
/* 038C */ lw     $t7, 0x0($t7)
/* 0390 */ mul.s  $f16, $f0, $f2
/* 0394 */ lw     $t8, 0x0($t7)
/* 0398 */ lw     $t9, 0x80($t8)  # gDLL_animseq[31]
/* 039C */ mfc1   $a2, $f16
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x20($sp)
/* 03AC */ or     $a0, $zero, $zero
/* 03B0 */ or     $a1, $s1, $zero
/* 03B4 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 03B8 */ addiu  $a2, $zero, -0x1
/* 03BC */ lw     $t0, 0x0($t0)
/* 03C0 */ lw     $t1, 0x0($t0)
/* 03C4 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lbu    $t3, 0xC($s0)
/* 03D4 */ lw     $gp, 0x20($sp)
/* 03D8 */ addiu  $t5, $zero, -0x1
/* 03DC */ ori    $t4, $t3, 0x80
/* 03E0 */ sb     $t4, 0xC($s0)
/* 03E4 */ sw     $t5, 0x8($s0)
.L3E8:
/* 03E8 */ lw     $ra, 0x24($sp)
.L3EC:
/* 03EC */ lw     $s0, 0x18($sp)
/* 03F0 */ lw     $s1, 0x1C($sp)
/* 03F4 */ jr     $ra
/* 03F8 */ addiu  $sp, $sp, 0x40

# export 2
glabel PortalSpellDoor_update
/* 03FC */ sw     $a0, 0x0($sp)
/* 0400 */ jr     $ra
/* 0404 */ nop

# export 3
glabel PortalSpellDoor_print
/* 0408 */ lui    $gp, 0x0
/* 040C */ ori    $gp, $gp, 0x0
/* 0410 */ nop
/* 0414 */ addiu  $sp, $sp, -0x28
/* 0418 */ sw     $ra, 0x24($sp)
/* 041C */ sw     $gp, 0x20($sp)
/* 0420 */ lb     $t6, 0x3F($sp)
/* 0424 */ lw     $t7, 0x38($sp)
/* 0428 */ lui    $at, 0x3F80
/* 042C */ beql   $t6, $zero, .L450
/* 0430 */ lw     $ra, 0x24($sp)
/* 0434 */ lw     $t9, GOT_objDrawModel($gp)
/* 0438 */ mtc1   $at, $f18
/* 043C */ sw     $t7, 0x10($sp)
/* 0440 */ jalr   $t9
/* 0444 */ swc1   $f18, 0x14($sp)
/* 0448 */ lw     $gp, 0x20($sp)
/* 044C */ lw     $ra, 0x24($sp)
.L450:
/* 0450 */ addiu  $sp, $sp, 0x28
/* 0454 */ jr     $ra
/* 0458 */ nop

# export 4
glabel PortalSpellDoor_free
/* 045C */ lui    $gp, 0x0
/* 0460 */ ori    $gp, $gp, 0x0
/* 0464 */ nop
/* 0468 */ addiu  $sp, $sp, -0x20
/* 046C */ sw     $ra, 0x1C($sp)
/* 0470 */ sw     $gp, 0x18($sp)
/* 0474 */ lw     $v0, 0xB8($a0)
/* 0478 */ lw     $a2, 0x0($v0)
/* 047C */ beql   $a2, $zero, .L4A4
/* 0480 */ lw     $ra, 0x1C($sp)
/* 0484 */ bnel   $a1, $zero, .L4A4
/* 0488 */ lw     $ra, 0x1C($sp)
/* 048C */ lw     $t9, GOT_objFreeObject($gp)
/* 0490 */ or     $a0, $a2, $zero
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ lw     $ra, 0x1C($sp)
.L4A4:
/* 04A4 */ addiu  $sp, $sp, 0x20
/* 04A8 */ jr     $ra
/* 04AC */ nop

# export 5
glabel PortalSpellDoor_getModelFlags
/* 04B0 */ sw     $a0, 0x0($sp)
/* 04B4 */ or     $v0, $zero, $zero
/* 04B8 */ jr     $ra
/* 04BC */ nop

# export 6
glabel PortalSpellDoor_getStateSize
/* 04C0 */ sw     $a0, 0x0($sp)
/* 04C4 */ sw     $a1, 0x4($sp)
/* 04C8 */ addiu  $v0, $zero, 0x10
/* 04CC */ jr     $ra
/* 04D0 */ nop

# creates the PortalDoorAnim object (0x479) at the door
glabel PortalSpellDoor_createAnim
/* 04D4 */ lui    $gp, 0x0
/* 04D8 */ ori    $gp, $gp, 0x0
/* 04DC */ nop
/* 04E0 */ addiu  $sp, $sp, -0x28
/* 04E4 */ sw     $s0, 0x1C($sp)
/* 04E8 */ or     $s0, $a0, $zero
/* 04EC */ sw     $ra, 0x24($sp)
/* 04F0 */ sw     $gp, 0x20($sp)
/* 04F4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 04F8 */ addiu  $a0, $zero, 0x18
/* 04FC */ addiu  $a1, $zero, 0x479
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x20($sp)
/* 050C */ addiu  $t6, $zero, 0x2
/* 0510 */ addiu  $t7, $zero, 0x1
/* 0514 */ sb     $t6, 0x4($v0)
/* 0518 */ sb     $t7, 0x5($v0)
/* 051C */ lwc1   $f4, 0xC($s0)
/* 0520 */ or     $a0, $v0, $zero
/* 0524 */ addiu  $a1, $zero, 0x5
/* 0528 */ swc1   $f4, 0x8($v0)
/* 052C */ lwc1   $f6, 0x10($s0)
/* 0530 */ addiu  $a2, $zero, -0x1
/* 0534 */ addiu  $a3, $zero, -0x1
/* 0538 */ swc1   $f6, 0xC($v0)
/* 053C */ lwc1   $f8, 0x14($s0)
/* 0540 */ swc1   $f8, 0x10($v0)
/* 0544 */ lw     $t9, GOT_objSetupObject($gp)
/* 0548 */ lw     $t8, 0x30($s0)
/* 054C */ jalr   $t9
/* 0550 */ sw     $t8, 0x10($sp)
/* 0554 */ lw     $t9, 0x50($s0)
/* 0558 */ lw     $t0, 0x50($v0)
/* 055C */ lui    $at, 0x3F80
/* 0560 */ lwc1   $f10, 0x4($t9)
/* 0564 */ mtc1   $at, $f16
/* 0568 */ lw     $gp, 0x20($sp)
/* 056C */ swc1   $f10, 0x4($t0)
/* 0570 */ swc1   $f16, 0x8($v0)
/* 0574 */ lw     $ra, 0x24($sp)
/* 0578 */ lw     $s0, 0x1C($sp)
/* 057C */ addiu  $sp, $sp, 0x28
/* 0580 */ jr     $ra
/* 0584 */ nop
/* 0588 */ nop
/* 058C */ nop

dll_rodata
ro_0:
    .asciz " t %i "
    .balign 4
ro_8:
    .word 0x3EB33333  # 0.35f
ro_C:
    .word 0x3EB33333  # 0.35f
