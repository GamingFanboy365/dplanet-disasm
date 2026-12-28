# DLL 766 (id 0x822D): DR_BarrelPositi (objects: DR_BarrelPositi)
# text 0x500, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_BarrelPositi_ctor
dll_dtor   DR_BarrelPositi_dtor
dll_export DR_BarrelPositi_setup  # 0
dll_export DR_BarrelPositi_control  # 1
dll_export DR_BarrelPositi_update  # 2
dll_export DR_BarrelPositi_print  # 3
dll_export DR_BarrelPositi_free  # 4
dll_export DR_BarrelPositi_getModelFlags  # 5
dll_export DR_BarrelPositi_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import objGetPlayer, 0x18
got_import gDLL_hud, 0x1C
got_import gDLL_animseq, 0x20
got_import bitTableSet, 0x24
got_import objUpdateDefPoints, 0x28
got_import objDrawModel, 0x2C
got_import objFreeObjectType, 0x30
dll_gp_relocs
    .word DR_BarrelPositi_setup
    .word DR_BarrelPositi_control
    .word DR_BarrelPositi_update
    .word DR_BarrelPositi_print
    .word DR_BarrelPositi_free
    .word DR_BarrelPositi_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DR_BarrelPositi_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_BarrelPositi_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_BarrelPositi_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lbu    $t6, 0x18($a1)
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(DR_BarrelPositi_seqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ lh     $a0, 0x1C($a1)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ sw     $a1, 0x2C($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ lw     $a1, 0x2C($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $a2, 0x28($sp)
/* 0080 */ sb     $v0, 0x0($v1)
/* 0084 */ lbu    $t9, 0x1B($a1)
/* 0088 */ andi   $t1, $v0, 0xFF
/* 008C */ andi   $t0, $t9, 0x1
/* 0090 */ beqz   $t0, .LA4
/* 0094 */ nop
/* 0098 */ beqz   $t1, .LA4
/* 009C */ nop
/* 00A0 */ sb     $zero, 0x36($a2)
.LA4:
/* 00A4 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00A8 */ or     $a0, $a2, $zero
/* 00AC */ addiu  $a1, $zero, 0x3C
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x28
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel DR_BarrelPositi_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x40
/* 00DC */ sw     $s0, 0x18($sp)
/* 00E0 */ or     $s0, $a0, $zero
/* 00E4 */ sw     $ra, 0x24($sp)
/* 00E8 */ sw     $gp, 0x20($sp)
/* 00EC */ sw     $s1, 0x1C($sp)
/* 00F0 */ lw     $t6, 0xB8($s0)
/* 00F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00F8 */ sw     $t6, 0x3C($sp)
/* 00FC */ lw     $s1, 0x4C($s0)
/* 0100 */ jalr   $t9
/* 0104 */ lh     $a0, 0x1C($s1)
/* 0108 */ lw     $t7, 0x3C($sp)
/* 010C */ lw     $gp, 0x20($sp)
/* 0110 */ sb     $v0, 0x0($t7)
/* 0114 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ sw     $v0, 0x34($sp)
/* 0124 */ lw     $t8, 0x68($v0)
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ or     $a0, $v0, $zero
/* 0130 */ lw     $t9, 0x0($t8)
/* 0134 */ addiu  $a1, $sp, 0x30
/* 0138 */ lw     $t9, 0x2C($t9)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $t0, 0x3C($sp)
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ lw     $t2, 0x30($sp)
/* 0150 */ lbu    $t1, 0x0($t0)
/* 0154 */ bnel   $t1, $zero, .L300
/* 0158 */ lbu    $t3, 0xAF($s0)
/* 015C */ beql   $t2, $zero, .L300
/* 0160 */ lbu    $t3, 0xAF($s0)
/* 0164 */ lbu    $t3, 0xAF($s0)
/* 0168 */ addiu  $at, $zero, -0x1
/* 016C */ andi   $t4, $t3, 0xFFF7
/* 0170 */ sb     $t4, 0xAF($s0)
/* 0174 */ lh     $a0, 0x22($s1)
/* 0178 */ beql   $a0, $at, .L1D0
/* 017C */ lbu    $t3, 0xAF($s0)
/* 0180 */ lw     $t9, GOT_bitTableGet($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ beqz   $v0, .L1A4
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ lbu    $t5, 0xAF($s0)
/* 0198 */ andi   $t6, $t5, 0xFFEF
/* 019C */ b      .L1D8
/* 01A0 */ sb     $t6, 0xAF($s0)
.L1A4:
/* 01A4 */ lbu    $t7, 0xAF($s0)
/* 01A8 */ ori    $t8, $t7, 0x10
/* 01AC */ sb     $t8, 0xAF($s0)
/* 01B0 */ lbu    $t9, 0x1B($s1)
/* 01B4 */ ori    $t2, $t8, 0x8
/* 01B8 */ andi   $t0, $t9, 0x10
/* 01BC */ beql   $t0, $zero, .L1DC
/* 01C0 */ lbu    $t5, 0xAF($s0)
/* 01C4 */ b      .L1D8
/* 01C8 */ sb     $t2, 0xAF($s0)
/* 01CC */ lbu    $t3, 0xAF($s0)
.L1D0:
/* 01D0 */ andi   $t4, $t3, 0xFFEF
/* 01D4 */ sb     $t4, 0xAF($s0)
.L1D8:
/* 01D8 */ lbu    $t5, 0xAF($s0)
.L1DC:
/* 01DC */ andi   $t6, $t5, 0x1
/* 01E0 */ beql   $t6, $zero, .L30C
/* 01E4 */ lw     $ra, 0x24($sp)
/* 01E8 */ lh     $a0, 0x1E($s1)
/* 01EC */ addiu  $at, $zero, -0x1
/* 01F0 */ beql   $a0, $at, .L21C
/* 01F4 */ lb     $t0, 0x20($s1)
/* 01F8 */ lw     $t7, GOT_gDLL_hud($gp)
/* 01FC */ lw     $t7, 0x0($t7)
/* 0200 */ lw     $t8, 0x0($t7)
/* 0204 */ lw     $t9, 0x20($t8)  # gDLL_hud[7]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ beqz   $v0, .L308
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ lb     $t0, 0x20($s1)
.L21C:
/* 021C */ addiu  $at, $zero, -0x1
/* 0220 */ lw     $a0, 0x34($sp)
/* 0224 */ beql   $t0, $at, .L298
/* 0228 */ lbu    $v0, 0x1B($s1)
/* 022C */ lw     $t1, 0x68($a0)
/* 0230 */ or     $a1, $zero, $zero
/* 0234 */ lw     $t2, 0x0($t1)
/* 0238 */ lw     $t9, 0x30($t2)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ or     $a0, $s0, $zero
/* 024C */ or     $a1, $zero, $zero
/* 0250 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0254 */ lw     $t3, 0x0($t3)
/* 0258 */ lw     $t4, 0x0($t3)
/* 025C */ lw     $t9, 0x84($t4)  # gDLL_animseq[32]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x20($sp)
/* 026C */ lb     $a0, 0x20($s1)
/* 0270 */ or     $a1, $s0, $zero
/* 0274 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0278 */ addiu  $a2, $zero, -0x1
/* 027C */ lw     $t5, 0x0($t5)
/* 0280 */ lw     $t6, 0x0($t5)
/* 0284 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ lbu    $v0, 0x1B($s1)
.L298:
/* 0298 */ andi   $t7, $v0, 0x4
/* 029C */ bnel   $t7, $zero, .L2C4
/* 02A0 */ andi   $t8, $v0, 0x8
/* 02A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A8 */ lh     $a0, 0x1C($s1)
/* 02AC */ addiu  $a1, $zero, 0x1
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ lbu    $v0, 0x1B($s1)
/* 02C0 */ andi   $t8, $v0, 0x8
.L2C4:
/* 02C4 */ beqz   $t8, .L2E8
/* 02C8 */ lw     $t1, 0x3C($sp)
/* 02CC */ lw     $t9, GOT_bitTableSet($gp)
/* 02D0 */ lh     $a0, 0x22($s1)
/* 02D4 */ or     $a1, $zero, $zero
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ b      .L308
/* 02E4 */ lw     $gp, 0x20($sp)
.L2E8:
/* 02E8 */ addiu  $t0, $zero, 0x1
/* 02EC */ sb     $t0, 0x0($t1)
/* 02F0 */ addiu  $t2, $zero, 0x1
/* 02F4 */ b      .L308
/* 02F8 */ sw     $t2, 0xDC($s0)
/* 02FC */ lbu    $t3, 0xAF($s0)
.L300:
/* 0300 */ ori    $t4, $t3, 0x8
/* 0304 */ sb     $t4, 0xAF($s0)
.L308:
/* 0308 */ lw     $ra, 0x24($sp)
.L30C:
/* 030C */ lw     $s0, 0x18($sp)
/* 0310 */ lw     $s1, 0x1C($sp)
/* 0314 */ jr     $ra
/* 0318 */ addiu  $sp, $sp, 0x40

# export 2
glabel DR_BarrelPositi_update
/* 031C */ lui    $gp, 0x0
/* 0320 */ ori    $gp, $gp, 0x0
/* 0324 */ nop
/* 0328 */ addiu  $sp, $sp, -0x20
/* 032C */ sw     $ra, 0x1C($sp)
/* 0330 */ sw     $gp, 0x18($sp)
/* 0334 */ lw     $t6, 0x50($a0)
/* 0338 */ lw     $t7, 0x44($t6)
/* 033C */ andi   $t8, $t7, 0x1
/* 0340 */ beql   $t8, $zero, .L368
/* 0344 */ lw     $ra, 0x1C($sp)
/* 0348 */ lw     $t9, 0x74($a0)
/* 034C */ beql   $t9, $zero, .L368
/* 0350 */ lw     $ra, 0x1C($sp)
/* 0354 */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x18($sp)
/* 0364 */ lw     $ra, 0x1C($sp)
.L368:
/* 0368 */ addiu  $sp, $sp, 0x20
/* 036C */ jr     $ra
/* 0370 */ nop

# export 3
glabel DR_BarrelPositi_print
/* 0374 */ lui    $gp, 0x0
/* 0378 */ ori    $gp, $gp, 0x0
/* 037C */ nop
/* 0380 */ addiu  $sp, $sp, -0x28
/* 0384 */ sw     $ra, 0x24($sp)
/* 0388 */ sw     $gp, 0x20($sp)
/* 038C */ lb     $t6, 0x3F($sp)
/* 0390 */ lw     $t7, 0x38($sp)
/* 0394 */ lui    $at, 0x3F80
/* 0398 */ beql   $t6, $zero, .L3BC
/* 039C */ lw     $ra, 0x24($sp)
/* 03A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03A4 */ mtc1   $at, $f18
/* 03A8 */ sw     $t7, 0x10($sp)
/* 03AC */ jalr   $t9
/* 03B0 */ swc1   $f18, 0x14($sp)
/* 03B4 */ lw     $gp, 0x20($sp)
/* 03B8 */ lw     $ra, 0x24($sp)
.L3BC:
/* 03BC */ addiu  $sp, $sp, 0x28
/* 03C0 */ jr     $ra
/* 03C4 */ nop

# export 4
glabel DR_BarrelPositi_free
/* 03C8 */ lui    $gp, 0x0
/* 03CC */ ori    $gp, $gp, 0x0
/* 03D0 */ nop
/* 03D4 */ addiu  $sp, $sp, -0x20
/* 03D8 */ sw     $ra, 0x1C($sp)
/* 03DC */ sw     $gp, 0x18($sp)
/* 03E0 */ sw     $a1, 0x24($sp)
/* 03E4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 03E8 */ addiu  $a1, $zero, 0x3C
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x18($sp)
/* 03F8 */ lw     $ra, 0x1C($sp)
/* 03FC */ addiu  $sp, $sp, 0x20
/* 0400 */ jr     $ra
/* 0404 */ nop

# export 5
glabel DR_BarrelPositi_getModelFlags
/* 0408 */ sw     $a0, 0x0($sp)
/* 040C */ or     $v0, $zero, $zero
/* 0410 */ jr     $ra
/* 0414 */ nop

# export 6
glabel DR_BarrelPositi_getStateSize
/* 0418 */ sw     $a0, 0x0($sp)
/* 041C */ sw     $a1, 0x4($sp)
/* 0420 */ addiu  $v0, $zero, 0x1
/* 0424 */ jr     $ra
/* 0428 */ nop

# command 1 sets its bit, 2 jumps to another place in the sequence
glabel DR_BarrelPositi_seqCallback
/* 042C */ lui    $gp, 0x0
/* 0430 */ ori    $gp, $gp, 0x0
/* 0434 */ nop
/* 0438 */ addiu  $sp, $sp, -0x28
/* 043C */ sw     $ra, 0x1C($sp)
/* 0440 */ sw     $gp, 0x18($sp)
/* 0444 */ sw     $a1, 0x2C($sp)
/* 0448 */ sw     $a3, 0x34($sp)
/* 044C */ lbu    $t6, 0xAF($a0)
/* 0450 */ lw     $v1, 0x4C($a0)
/* 0454 */ ori    $t7, $t6, 0x8
/* 0458 */ sb     $t7, 0xAF($a0)
/* 045C */ lbu    $v0, 0x8D($a2)
/* 0460 */ beql   $v0, $zero, .L4F0
/* 0464 */ or     $v0, $zero, $zero
/* 0468 */ lbu    $t8, 0x1B($v1)
/* 046C */ addiu  $at, $zero, 0x1
/* 0470 */ andi   $t9, $t8, 0x4
/* 0474 */ beql   $t9, $zero, .L4AC
/* 0478 */ addiu  $at, $zero, 0x2
/* 047C */ bne    $v0, $at, .L4A8
/* 0480 */ addiu  $a1, $zero, 0x1
/* 0484 */ lw     $t9, GOT_bitTableSet($gp)
/* 0488 */ lh     $a0, 0x1C($v1)
/* 048C */ sw     $a2, 0x30($sp)
/* 0490 */ jalr   $t9
/* 0494 */ sw     $v1, 0x24($sp)
/* 0498 */ lw     $a2, 0x30($sp)
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ lw     $v1, 0x24($sp)
/* 04A4 */ lbu    $v0, 0x8D($a2)
.L4A8:
/* 04A8 */ addiu  $at, $zero, 0x2
.L4AC:
/* 04AC */ bnel   $v0, $at, .L4EC
/* 04B0 */ sb     $zero, 0x8D($a2)
/* 04B4 */ lh     $a1, 0x24($v1)
/* 04B8 */ beql   $a1, $zero, .L4EC
/* 04BC */ sb     $zero, 0x8D($a2)
/* 04C0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 04C4 */ sw     $a2, 0x30($sp)
/* 04C8 */ or     $a0, $a2, $zero
/* 04CC */ lw     $t0, 0x0($t0)
/* 04D0 */ lw     $t1, 0x0($t0)
/* 04D4 */ lw     $t9, 0x58($t1)  # gDLL_animseq[21]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x18($sp)
/* 04E4 */ lw     $a2, 0x30($sp)
/* 04E8 */ sb     $zero, 0x8D($a2)
.L4EC:
/* 04EC */ or     $v0, $zero, $zero
.L4F0:
/* 04F0 */ lw     $ra, 0x1C($sp)
/* 04F4 */ addiu  $sp, $sp, 0x28
/* 04F8 */ jr     $ra
/* 04FC */ nop

dll_rodata
ro_0:
    .asciz "starting sequence %d\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
