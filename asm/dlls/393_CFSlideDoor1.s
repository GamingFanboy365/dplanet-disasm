# DLL 393 (id 0x80B8): CFSlideDoor1 (objects: CFSlideDoor1, CFMainSlideDoor)
# text 0x500, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFSlideDoor1_ctor
dll_dtor   CFSlideDoor1_dtor
dll_export CFSlideDoor1_setup  # 0
dll_export CFSlideDoor1_control  # 1
dll_export CFSlideDoor1_update  # 2
dll_export CFSlideDoor1_print  # 3
dll_export CFSlideDoor1_free  # 4
dll_export CFSlideDoor1_getModelFlags  # 5
dll_export CFSlideDoor1_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import vec3fDistanceXZ, 0x14
got_import gDLL_animseq, 0x18
got_import objDrawModel, 0x1C
got_import objGetSidekick, 0x20
got_import bitTableGet, 0x24
got_import bitTableSet, 0x28
dll_gp_relocs
    .word CFSlideDoor1_setup
    .word CFSlideDoor1_control
    .word CFSlideDoor1_print
    .word CFSlideDoor1_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFSlideDoor1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFSlideDoor1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFSlideDoor1_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $zero, 0xDC($a2)
/* 0040 */ lbu    $t6, 0x1F($a1)
/* 0044 */ lw     $t8, GOT_text($gp)
/* 0048 */ lui    $at, 0x4F80
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ addiu  $t8, $t8, %lo(CFSlideDoor1_seqCallback)
/* 0054 */ sh     $t7, 0x0($a2)
/* 0058 */ sw     $t8, 0xBC($a2)
/* 005C */ lbu    $t9, 0x21($a1)
/* 0060 */ mtc1   $t9, $f4
/* 0064 */ bgez   $t9, .L78
/* 0068 */ cvt.s.w $f6, $f4
/* 006C */ mtc1   $at, $f8
/* 0070 */ nop
/* 0074 */ add.s  $f6, $f6, $f8
.L78:
/* 0078 */ lui    $at, 0x3C80
/* 007C */ mtc1   $at, $f10
/* 0080 */ lw     $t0, 0x50($a2)
/* 0084 */ lw     $t1, 0xB8($a2)
/* 0088 */ mul.s  $f16, $f6, $f10
/* 008C */ swc1   $f16, 0x8($a2)
/* 0090 */ lwc1   $f18, 0x8($a2)
/* 0094 */ lwc1   $f4, 0x4($t0)
/* 0098 */ mul.s  $f8, $f18, $f4
/* 009C */ swc1   $f8, 0x8($a2)
/* 00A0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00A4 */ sw     $a2, 0x28($sp)
/* 00A8 */ sw     $t1, 0x24($sp)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ lw     $a2, 0x28($sp)
/* 00BC */ addiu  $a1, $v0, 0x18
/* 00C0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 00C4 */ addiu  $a0, $a2, 0x18
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lui    $at, 0x4302
/* 00D4 */ mtc1   $at, $f6
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ or     $t2, $zero, $zero
/* 00E0 */ c.lt.s $f0, $f6
/* 00E4 */ lw     $t3, 0x24($sp)
/* 00E8 */ bc1fl  .LF8
/* 00EC */ sb     $t2, 0x0($t3)
/* 00F0 */ addiu  $t2, $zero, 0x1
/* 00F4 */ sb     $t2, 0x0($t3)
.LF8:
/* 00F8 */ lw     $ra, 0x1C($sp)
/* 00FC */ addiu  $sp, $sp, 0x28
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 1
glabel CFSlideDoor1_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x28
/* 0118 */ sw     $ra, 0x1C($sp)
/* 011C */ sw     $gp, 0x18($sp)
/* 0120 */ or     $a3, $a0, $zero
/* 0124 */ lw     $t6, 0xDC($a3)
/* 0128 */ bnel   $t6, $zero, .L1C8
/* 012C */ lw     $ra, 0x1C($sp)
/* 0130 */ lw     $v0, 0x4C($a3)
/* 0134 */ lw     $v1, 0xB8($a3)
/* 0138 */ lh     $a1, 0x1C($v0)
/* 013C */ beql   $a1, $zero, .L184
/* 0140 */ lb     $a0, 0x1E($v0)
/* 0144 */ lbu    $t7, 0x0($v1)
/* 0148 */ beql   $t7, $zero, .L184
/* 014C */ lb     $a0, 0x1E($v0)
/* 0150 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0154 */ sw     $v0, 0x20($sp)
/* 0158 */ sw     $a3, 0x28($sp)
/* 015C */ lw     $t8, 0x0($t8)
/* 0160 */ or     $a0, $a3, $zero
/* 0164 */ lw     $t9, 0x0($t8)
/* 0168 */ lw     $t9, 0x54($t9)  # gDLL_animseq[20]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $v0, 0x20($sp)
/* 017C */ lw     $a3, 0x28($sp)
/* 0180 */ lb     $a0, 0x1E($v0)
.L184:
/* 0184 */ addiu  $at, $zero, -0x1
/* 0188 */ beql   $a0, $at, .L1C0
/* 018C */ addiu  $t2, $zero, 0x1
/* 0190 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0194 */ sw     $a3, 0x28($sp)
/* 0198 */ or     $a1, $a3, $zero
/* 019C */ lw     $t0, 0x0($t0)
/* 01A0 */ addiu  $a2, $zero, -0x1
/* 01A4 */ lw     $t1, 0x0($t0)
/* 01A8 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ lw     $a3, 0x28($sp)
/* 01BC */ addiu  $t2, $zero, 0x1
.L1C0:
/* 01C0 */ sw     $t2, 0xDC($a3)
/* 01C4 */ lw     $ra, 0x1C($sp)
.L1C8:
/* 01C8 */ addiu  $sp, $sp, 0x28
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 2
glabel CFSlideDoor1_update
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ jr     $ra
/* 01DC */ nop

# export 3
glabel CFSlideDoor1_print
/* 01E0 */ lui    $gp, 0x0
/* 01E4 */ ori    $gp, $gp, 0x0
/* 01E8 */ nop
/* 01EC */ addiu  $sp, $sp, -0x28
/* 01F0 */ sw     $ra, 0x24($sp)
/* 01F4 */ sw     $gp, 0x20($sp)
/* 01F8 */ lb     $t6, 0x3F($sp)
/* 01FC */ lw     $t7, 0x38($sp)
/* 0200 */ lui    $at, 0x3F80
/* 0204 */ beql   $t6, $zero, .L228
/* 0208 */ lw     $ra, 0x24($sp)
/* 020C */ lw     $t9, GOT_objDrawModel($gp)
/* 0210 */ mtc1   $at, $f18
/* 0214 */ sw     $t7, 0x10($sp)
/* 0218 */ jalr   $t9
/* 021C */ swc1   $f18, 0x14($sp)
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ lw     $ra, 0x24($sp)
.L228:
/* 0228 */ addiu  $sp, $sp, 0x28
/* 022C */ jr     $ra
/* 0230 */ nop

# export 4
glabel CFSlideDoor1_free
/* 0234 */ sw     $a0, 0x0($sp)
/* 0238 */ sw     $a1, 0x4($sp)
/* 023C */ jr     $ra
/* 0240 */ nop

# export 5
glabel CFSlideDoor1_getModelFlags
/* 0244 */ sw     $a0, 0x0($sp)
/* 0248 */ or     $v0, $zero, $zero
/* 024C */ jr     $ra
/* 0250 */ nop

# export 6
glabel CFSlideDoor1_getStateSize
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ sw     $a1, 0x4($sp)
/* 025C */ addiu  $v0, $zero, 0x1
/* 0260 */ jr     $ra
/* 0264 */ nop

# Opens when its bits are set and the player or sidekick is within 130 units, closes when both left.
glabel CFSlideDoor1_seqCallback
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x38
/* 0278 */ sw     $ra, 0x1C($sp)
/* 027C */ sw     $gp, 0x18($sp)
/* 0280 */ sw     $a0, 0x38($sp)
/* 0284 */ sw     $a1, 0x3C($sp)
/* 0288 */ sw     $a2, 0x40($sp)
/* 028C */ sw     $a3, 0x44($sp)
/* 0290 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x18($sp)
/* 02A0 */ sw     $v0, 0x2C($sp)
/* 02A4 */ lw     $t9, GOT_objGetSidekick($gp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $v1, 0x2C($sp)
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ or     $a2, $v0, $zero
/* 02BC */ beqz   $v1, .L304
/* 02C0 */ lw     $a0, 0x38($sp)
/* 02C4 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 02C8 */ addiu  $a0, $a0, 0x18
/* 02CC */ addiu  $a1, $v1, 0x18
/* 02D0 */ jalr   $t9
/* 02D4 */ sw     $v0, 0x28($sp)
/* 02D8 */ lui    $at, 0x4302
/* 02DC */ mtc1   $at, $f4
/* 02E0 */ lw     $gp, 0x18($sp)
/* 02E4 */ lw     $a2, 0x28($sp)
/* 02E8 */ c.lt.s $f0, $f4
/* 02EC */ or     $t6, $zero, $zero
/* 02F0 */ bc1f   .L2FC
/* 02F4 */ nop
/* 02F8 */ addiu  $t6, $zero, 0x1
.L2FC:
/* 02FC */ b      .L308
/* 0300 */ sw     $t6, 0x24($sp)
.L304:
/* 0304 */ sw     $zero, 0x24($sp)
.L308:
/* 0308 */ beql   $a2, $zero, .L354
/* 030C */ sw     $zero, 0x20($sp)
/* 0310 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0314 */ lw     $a0, 0x38($sp)
/* 0318 */ addiu  $a1, $a2, 0x18
/* 031C */ jalr   $t9
/* 0320 */ addiu  $a0, $a0, 0x18
/* 0324 */ lui    $at, 0x4302
/* 0328 */ mtc1   $at, $f6
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ or     $t7, $zero, $zero
/* 0334 */ c.lt.s $f0, $f6
/* 0338 */ nop
/* 033C */ bc1f   .L348
/* 0340 */ nop
/* 0344 */ addiu  $t7, $zero, 0x1
.L348:
/* 0348 */ b      .L354
/* 034C */ sw     $t7, 0x20($sp)
/* 0350 */ sw     $zero, 0x20($sp)
.L354:
/* 0354 */ lw     $t8, 0x38($sp)
/* 0358 */ addiu  $at, $zero, 0x1
/* 035C */ lw     $a3, 0xB8($t8)
/* 0360 */ lw     $a2, 0x4C($t8)
/* 0364 */ lbu    $v1, 0x0($a3)
/* 0368 */ bnez   $v1, .L400
/* 036C */ nop
/* 0370 */ lw     $t9, GOT_bitTableGet($gp)
/* 0374 */ lh     $a0, 0x18($a2)
/* 0378 */ sw     $a3, 0x34($sp)
/* 037C */ jalr   $t9
/* 0380 */ sw     $a2, 0x30($sp)
/* 0384 */ lw     $gp, 0x18($sp)
/* 0388 */ lw     $a2, 0x30($sp)
/* 038C */ beqz   $v0, .L474
/* 0390 */ lw     $a3, 0x34($sp)
/* 0394 */ lh     $a0, 0x22($a2)
/* 0398 */ addiu  $at, $zero, -0x1
/* 039C */ beq    $a0, $at, .L3C8
/* 03A0 */ nop
/* 03A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03A8 */ sw     $a2, 0x30($sp)
/* 03AC */ sw     $a3, 0x34($sp)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x18($sp)
/* 03BC */ lw     $a2, 0x30($sp)
/* 03C0 */ beqz   $v0, .L474
/* 03C4 */ lw     $a3, 0x34($sp)
.L3C8:
/* 03C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03CC */ lh     $a0, 0x1A($a2)
/* 03D0 */ sw     $a3, 0x34($sp)
/* 03D4 */ jalr   $t9
/* 03D8 */ addiu  $a1, $zero, 0x1
/* 03DC */ lw     $t9, 0x24($sp)
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ lw     $a3, 0x34($sp)
/* 03E8 */ bnez   $t9, .L3F4
/* 03EC */ lw     $t0, 0x20($sp)
/* 03F0 */ beqz   $t0, .L474
.L3F4:
/* 03F4 */ addiu  $t1, $zero, 0x2
/* 03F8 */ b      .L474
/* 03FC */ sb     $t1, 0x0($a3)
.L400:
/* 0400 */ bnel   $v1, $at, .L478
/* 0404 */ lbu    $v1, 0x0($a3)
/* 0408 */ lw     $t9, GOT_bitTableGet($gp)
/* 040C */ lh     $a0, 0x18($a2)
/* 0410 */ sw     $a3, 0x34($sp)
/* 0414 */ jalr   $t9
/* 0418 */ sw     $a2, 0x30($sp)
/* 041C */ lw     $gp, 0x18($sp)
/* 0420 */ lw     $a2, 0x30($sp)
/* 0424 */ bnez   $v0, .L458
/* 0428 */ lw     $a3, 0x34($sp)
/* 042C */ lh     $a0, 0x22($a2)
/* 0430 */ addiu  $at, $zero, -0x1
/* 0434 */ beql   $a0, $at, .L478
/* 0438 */ lbu    $v1, 0x0($a3)
/* 043C */ lw     $t9, GOT_bitTableGet($gp)
/* 0440 */ sw     $a3, 0x34($sp)
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x18($sp)
/* 0450 */ beqz   $v0, .L474
/* 0454 */ lw     $a3, 0x34($sp)
.L458:
/* 0458 */ lw     $t2, 0x24($sp)
/* 045C */ lw     $t3, 0x20($sp)
/* 0460 */ bnel   $t2, $zero, .L478
/* 0464 */ lbu    $v1, 0x0($a3)
/* 0468 */ bnez   $t3, .L474
/* 046C */ addiu  $t4, $zero, 0x3
/* 0470 */ sb     $t4, 0x0($a3)
.L474:
/* 0474 */ lbu    $v1, 0x0($a3)
.L478:
/* 0478 */ addiu  $v0, $zero, 0x2
/* 047C */ lw     $t5, 0x40($sp)
/* 0480 */ xor    $a0, $v0, $v1
/* 0484 */ sltiu  $a0, $a0, 0x1
/* 0488 */ beqz   $a0, .L4B4
/* 048C */ addiu  $at, $zero, 0x3
/* 0490 */ lbu    $t6, 0x8D($t5)
/* 0494 */ addiu  $t7, $zero, 0x1
/* 0498 */ bnel   $v0, $t6, .L4E0
/* 049C */ sltiu  $v0, $a0, 0x1
/* 04A0 */ andi   $v1, $t7, 0xFF
/* 04A4 */ xori   $a0, $v1, 0x2
/* 04A8 */ sltiu  $a0, $a0, 0x1
/* 04AC */ b      .L4DC
/* 04B0 */ sb     $t7, 0x0($a3)
.L4B4:
/* 04B4 */ bne    $v1, $at, .L4DC
/* 04B8 */ lw     $t8, 0x40($sp)
/* 04BC */ lbu    $t9, 0x8D($t8)
/* 04C0 */ addiu  $at, $zero, 0x1
/* 04C4 */ bnel   $t9, $at, .L4E0
/* 04C8 */ sltiu  $v0, $a0, 0x1
/* 04CC */ andi   $v1, $zero, 0xFF
/* 04D0 */ xori   $a0, $v1, 0x2
/* 04D4 */ sltiu  $a0, $a0, 0x1
/* 04D8 */ sb     $zero, 0x0($a3)
.L4DC:
/* 04DC */ sltiu  $v0, $a0, 0x1
.L4E0:
/* 04E0 */ beqz   $v0, .L4F4
/* 04E4 */ lw     $ra, 0x1C($sp)
/* 04E8 */ xori   $v0, $v1, 0x3
/* 04EC */ sltiu  $v0, $v0, 0x1
/* 04F0 */ sltiu  $v0, $v0, 0x1
.L4F4:
/* 04F4 */ jr     $ra
/* 04F8 */ addiu  $sp, $sp, 0x38
/* 04FC */ nop
