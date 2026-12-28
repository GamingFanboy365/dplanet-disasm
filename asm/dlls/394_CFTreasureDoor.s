# DLL 394 (id 0x80B9): CFTreasureDoor (objects: CFTreasureDoor)
# text 0x520, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFTreasureDoor_ctor
dll_dtor   CFTreasureDoor_dtor
dll_export CFTreasureDoor_setup  # 0
dll_export CFTreasureDoor_control  # 1
dll_export CFTreasureDoor_update  # 2
dll_export CFTreasureDoor_print  # 3
dll_export CFTreasureDoor_free  # 4
dll_export CFTreasureDoor_getModelFlags  # 5
dll_export CFTreasureDoor_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800348A0, 0x14
got_import gDLL_animseq, 0x18
got_import func_800323C4, 0x1C
got_import func_80014670, 0x20
got_import D_8008C950, 0x24
got_import func_80010D50, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word CFTreasureDoor_setup
    .word CFTreasureDoor_control
    .word CFTreasureDoor_print
dll_data_relocs
dll_got_end

dll_text

glabel CFTreasureDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFTreasureDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFTreasureDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0xB8($s0)
/* 0040 */ lw     $t9, GOT_func_800147EC($gp)
/* 0044 */ sw     $t6, 0x24($sp)
/* 0048 */ lh     $a0, 0x1A($a1)
/* 004C */ jalr   $t9
/* 0050 */ sw     $a1, 0x2C($sp)
/* 0054 */ lw     $t7, 0x24($sp)
/* 0058 */ lw     $a1, 0x2C($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ sb     $v0, 0x1($t7)
/* 0064 */ lbu    $t8, 0x1F($a1)
/* 0068 */ addiu  $t0, $zero, 0x40
/* 006C */ lui    $at, 0x4F80
/* 0070 */ sll    $t9, $t8, 8
/* 0074 */ sh     $t9, 0x0($s0)
/* 0078 */ lbu    $v1, 0x21($a1)
/* 007C */ bnel   $v1, $zero, .L90
/* 0080 */ mtc1   $v1, $f4
/* 0084 */ sb     $t0, 0x21($a1)
/* 0088 */ andi   $v1, $t0, 0xFF
/* 008C */ mtc1   $v1, $f4
.L90:
/* 0090 */ bgez   $v1, .LA4
/* 0094 */ cvt.s.w $f6, $f4
/* 0098 */ mtc1   $at, $f8
/* 009C */ nop
/* 00A0 */ add.s  $f6, $f6, $f8
.LA4:
/* 00A4 */ lui    $at, 0x3C80
/* 00A8 */ mtc1   $at, $f10
/* 00AC */ mtc1   $zero, $f18
/* 00B0 */ lui    $at, 0x3F80
/* 00B4 */ mul.s  $f16, $f6, $f10
/* 00B8 */ swc1   $f16, 0x8($s0)
/* 00BC */ lwc1   $f0, 0x8($s0)
/* 00C0 */ c.eq.s $f18, $f0
/* 00C4 */ nop
/* 00C8 */ bc1fl  .LE4
/* 00CC */ lw     $t1, 0x50($s0)
/* 00D0 */ mtc1   $at, $f4
/* 00D4 */ nop
/* 00D8 */ swc1   $f4, 0x8($s0)
/* 00DC */ lwc1   $f0, 0x8($s0)
/* 00E0 */ lw     $t1, 0x50($s0)
.LE4:
/* 00E4 */ addiu  $a0, $zero, 0x477
/* 00E8 */ lwc1   $f8, 0x4($t1)
/* 00EC */ mul.s  $f6, $f0, $f8
/* 00F0 */ swc1   $f6, 0x8($s0)
/* 00F4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $t2, 0x24($sp)
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ or     $a0, $s0, $zero
/* 010C */ sb     $v0, 0x0($t2)
/* 0110 */ lw     $t9, GOT_func_800348A0($gp)
/* 0114 */ or     $a1, $zero, $zero
/* 0118 */ or     $a2, $zero, $zero
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ beqz   $v0, .L130
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ sw     $zero, 0x0($v0)
.L130:
/* 0130 */ lw     $t3, 0x24($sp)
/* 0134 */ sw     $zero, 0x4($t3)
/* 0138 */ sw     $zero, 0xE0($s0)
/* 013C */ sw     $zero, 0xDC($s0)
/* 0140 */ lw     $ra, 0x1C($sp)
/* 0144 */ lw     $s0, 0x14($sp)
/* 0148 */ jr     $ra
/* 014C */ addiu  $sp, $sp, 0x28

# export 1
glabel CFTreasureDoor_control
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x40
/* 0160 */ sw     $s0, 0x14($sp)
/* 0164 */ or     $s0, $a0, $zero
/* 0168 */ sw     $ra, 0x1C($sp)
/* 016C */ sw     $gp, 0x18($sp)
/* 0170 */ lw     $at, GOT_ro($gp)
/* 0174 */ lw     $t6, 0xB8($s0)
/* 0178 */ sw     $zero, 0x2C($sp)
/* 017C */ lwc1   $f4, %lo(ro_0)($at)
/* 0180 */ sw     $t6, 0x3C($sp)
/* 0184 */ addiu  $at, $zero, 0x2
/* 0188 */ swc1   $f4, 0x28($sp)
/* 018C */ lbu    $v0, 0x0($t6)
/* 0190 */ beq    $v0, $at, .L46C
/* 0194 */ addiu  $at, $zero, 0x1
/* 0198 */ bnel   $v0, $at, .L200
/* 019C */ lw     $t4, 0xDC($s0)
/* 01A0 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 01A4 */ or     $a0, $s0, $zero
/* 01A8 */ addiu  $a1, $zero, 0x55
/* 01AC */ lw     $t8, 0x0($t8)
/* 01B0 */ lw     $t9, 0x0($t8)
/* 01B4 */ lw     $t9, 0x54($t9)  # gDLL_animseq[20]
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x18($sp)
/* 01C4 */ or     $a0, $zero, $zero
/* 01C8 */ or     $a1, $s0, $zero
/* 01CC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 01D0 */ addiu  $a2, $zero, 0x1
/* 01D4 */ lw     $t0, 0x0($t0)
/* 01D8 */ lw     $t1, 0x0($t0)
/* 01DC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $t3, 0x3C($sp)
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ addiu  $t2, $zero, 0x2
/* 01F4 */ b      .L46C
/* 01F8 */ sb     $t2, 0x0($t3)
/* 01FC */ lw     $t4, 0xDC($s0)
.L200:
/* 0200 */ addiu  $t5, $zero, 0x1
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ beql   $t4, $zero, .L21C
/* 020C */ lw     $t6, 0xE0($s0)
/* 0210 */ sw     $zero, 0xDC($s0)
/* 0214 */ sw     $t5, 0xE0($s0)
/* 0218 */ lw     $t6, 0xE0($s0)
.L21C:
/* 021C */ beql   $t6, $zero, .L274
/* 0220 */ lw     $t8, 0x3C($sp)
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lw     $t9, GOT_func_800323C4($gp)
/* 022C */ addiu  $a1, $zero, 0xE6
/* 0230 */ lwc1   $f6, %lo(ro_4)($at)
/* 0234 */ addiu  $a2, $sp, 0x28
/* 0238 */ jalr   $t9
/* 023C */ swc1   $f6, 0x28($sp)
/* 0240 */ beqz   $v0, .L270
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ lw     $t7, 0xE0($v0)
/* 024C */ beql   $t7, $zero, .L274
/* 0250 */ lw     $t8, 0x3C($sp)
/* 0254 */ lw     $t9, GOT_func_80014670($gp)
/* 0258 */ addiu  $a0, $zero, 0x477
/* 025C */ addiu  $a1, $zero, 0x1
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x18($sp)
/* 026C */ sw     $zero, 0xE0($s0)
.L270:
/* 0270 */ lw     $t8, 0x3C($sp)
.L274:
/* 0274 */ lw     $t1, GOT_D_8008C950($gp)
/* 0278 */ addiu  $a0, $zero, 0x30A
/* 027C */ lw     $t0, 0x4($t8)
/* 0280 */ lbu    $t1, 0x0($t1)
/* 0284 */ addu   $t9, $t0, $t1
/* 0288 */ sw     $t9, 0x4($t8)
/* 028C */ lw     $t9, GOT_func_800147EC($gp)
/* 0290 */ sw     $zero, 0x30($sp)
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ beqz   $v0, .L2DC
/* 02A0 */ lw     $gp, 0x18($sp)
/* 02A4 */ lw     $t2, 0x3C($sp)
/* 02A8 */ addiu  $at, $zero, 0x4F
/* 02AC */ addiu  $t6, $zero, 0x5
/* 02B0 */ lw     $t3, 0x4($t2)
/* 02B4 */ div    $zero, $t3, $at
/* 02B8 */ mfhi   $t4
/* 02BC */ addiu  $at, $zero, 0x14
/* 02C0 */ nop
/* 02C4 */ div    $zero, $t4, $at
/* 02C8 */ mflo   $t5
/* 02CC */ beqz   $t5, .L338
/* 02D0 */ nop
/* 02D4 */ b      .L338
/* 02D8 */ sw     $t6, 0x30($sp)
.L2DC:
/* 02DC */ lw     $t7, 0x3C($sp)
/* 02E0 */ addiu  $at, $zero, 0x4F
/* 02E4 */ lw     $t2, GOT_data($gp)
/* 02E8 */ lw     $t0, 0x4($t7)
/* 02EC */ addiu  $t2, $t2, %lo(data_0)
/* 02F0 */ div    $zero, $t0, $at
/* 02F4 */ mfhi   $t1
/* 02F8 */ addiu  $at, $zero, 0x14
/* 02FC */ nop
/* 0300 */ div    $zero, $t1, $at
/* 0304 */ mflo   $t9
/* 0308 */ sw     $t9, 0x2C($sp)
/* 030C */ sll    $t8, $t9, 1
/* 0310 */ lw     $t9, GOT_func_800147EC($gp)
/* 0314 */ addu   $t3, $t8, $t2
/* 0318 */ lh     $a0, 0x0($t3)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L338
/* 0328 */ lw     $gp, 0x18($sp)
/* 032C */ lw     $t4, 0x2C($sp)
/* 0330 */ addiu  $t5, $t4, 0x1
/* 0334 */ sw     $t5, 0x30($sp)
.L338:
/* 0338 */ lw     $t9, GOT_func_80010D50($gp)
/* 033C */ or     $a0, $zero, $zero
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ andi   $t6, $v0, 0x4000
/* 034C */ beqz   $t6, .L380
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ lw     $t7, 0x2C($sp)
/* 0358 */ lw     $t1, GOT_data($gp)
/* 035C */ addiu  $a1, $zero, 0x1
/* 0360 */ sll    $t0, $t7, 1
/* 0364 */ addiu  $t1, $t1, %lo(data_0)
/* 0368 */ addu   $t9, $t0, $t1
/* 036C */ lh     $a0, 0x0($t9)
/* 0370 */ lw     $t9, GOT_func_80014670($gp)
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x18($sp)
.L380:
/* 0380 */ lw     $t8, 0x3C($sp)
/* 0384 */ addiu  $at, $zero, 0x2
/* 0388 */ lbu    $t2, 0x1($t8)
/* 038C */ beql   $t2, $at, .L470
/* 0390 */ lw     $ra, 0x1C($sp)
/* 0394 */ lw     $t9, GOT_func_800348A0($gp)
/* 0398 */ or     $a0, $s0, $zero
/* 039C */ or     $a1, $zero, $zero
/* 03A0 */ jalr   $t9
/* 03A4 */ or     $a2, $zero, $zero
/* 03A8 */ beqz   $v0, .L3BC
/* 03AC */ lw     $gp, 0x18($sp)
/* 03B0 */ lw     $t3, 0x30($sp)
/* 03B4 */ sll    $t4, $t3, 8
/* 03B8 */ sw     $t4, 0x0($v0)
.L3BC:
/* 03BC */ lw     $t9, GOT_func_800147EC($gp)
/* 03C0 */ addiu  $a0, $zero, 0x30A
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ beqz   $v0, .L3E0
/* 03D0 */ lw     $gp, 0x18($sp)
/* 03D4 */ lw     $t6, 0x3C($sp)
/* 03D8 */ addiu  $t5, $zero, 0x1
/* 03DC */ sb     $t5, 0x1($t6)
.L3E0:
/* 03E0 */ lw     $t7, 0x3C($sp)
/* 03E4 */ addiu  $at, $zero, 0x1
/* 03E8 */ or     $a0, $s0, $zero
/* 03EC */ lbu    $t0, 0x1($t7)
/* 03F0 */ bnel   $t0, $at, .L470
/* 03F4 */ lw     $ra, 0x1C($sp)
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ lw     $t9, GOT_func_800323C4($gp)
/* 0400 */ addiu  $a1, $zero, 0xE6
/* 0404 */ lwc1   $f8, %lo(ro_8)($at)
/* 0408 */ addiu  $a2, $sp, 0x28
/* 040C */ jalr   $t9
/* 0410 */ swc1   $f8, 0x28($sp)
/* 0414 */ beqz   $v0, .L428
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ lw     $t1, 0xDC($v0)
/* 0420 */ beqz   $t1, .L430
/* 0424 */ nop
.L428:
/* 0428 */ bnel   $v0, $zero, .L470
/* 042C */ lw     $ra, 0x1C($sp)
.L430:
/* 0430 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0434 */ addiu  $t9, $zero, 0x1
/* 0438 */ sw     $t9, 0xDC($s0)
/* 043C */ lw     $t8, 0x0($t8)
/* 0440 */ or     $a0, $zero, $zero
/* 0444 */ or     $a1, $s0, $zero
/* 0448 */ lw     $t2, 0x0($t8)
/* 044C */ addiu  $a2, $zero, -0x1
/* 0450 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $t4, 0x3C($sp)
/* 0460 */ lw     $gp, 0x18($sp)
/* 0464 */ addiu  $t3, $zero, 0x2
/* 0468 */ sb     $t3, 0x1($t4)
.L46C:
/* 046C */ lw     $ra, 0x1C($sp)
.L470:
/* 0470 */ lw     $s0, 0x14($sp)
/* 0474 */ addiu  $sp, $sp, 0x40
/* 0478 */ jr     $ra
/* 047C */ nop

# export 2
glabel CFTreasureDoor_update
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ jr     $ra
/* 0488 */ nop

# export 3
glabel CFTreasureDoor_print
/* 048C */ lui    $gp, 0x0
/* 0490 */ ori    $gp, $gp, 0x0
/* 0494 */ nop
/* 0498 */ addiu  $sp, $sp, -0x28
/* 049C */ sw     $ra, 0x24($sp)
/* 04A0 */ sw     $gp, 0x20($sp)
/* 04A4 */ lb     $t6, 0x3F($sp)
/* 04A8 */ lw     $t7, 0x38($sp)
/* 04AC */ lui    $at, 0x3F80
/* 04B0 */ beql   $t6, $zero, .L4D4
/* 04B4 */ lw     $ra, 0x24($sp)
/* 04B8 */ lw     $t9, GOT_func_80035000($gp)
/* 04BC */ mtc1   $at, $f18
/* 04C0 */ sw     $t7, 0x10($sp)
/* 04C4 */ jalr   $t9
/* 04C8 */ swc1   $f18, 0x14($sp)
/* 04CC */ lw     $gp, 0x20($sp)
/* 04D0 */ lw     $ra, 0x24($sp)
.L4D4:
/* 04D4 */ addiu  $sp, $sp, 0x28
/* 04D8 */ jr     $ra
/* 04DC */ nop

# export 4
glabel CFTreasureDoor_free
/* 04E0 */ sw     $a0, 0x0($sp)
/* 04E4 */ sw     $a1, 0x4($sp)
/* 04E8 */ jr     $ra
/* 04EC */ nop

# export 5
glabel CFTreasureDoor_getModelFlags
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ or     $v0, $zero, $zero
/* 04F8 */ jr     $ra
/* 04FC */ nop

# export 6
glabel CFTreasureDoor_getStateSize
/* 0500 */ sw     $a0, 0x0($sp)
/* 0504 */ sw     $a1, 0x4($sp)
/* 0508 */ addiu  $v0, $zero, 0x8
/* 050C */ jr     $ra
/* 0510 */ nop
/* 0514 */ nop
/* 0518 */ nop
/* 051C */ nop

dll_rodata
ro_0:
    .word 0x45BB8000  # 6000f
ro_4:
    .word 0x479C4000  # 80000f
ro_8:
    .word 0x479C4000  # 80000f
    .word 0x00000000

dll_data
data_0:
    .word 0x02FC02FD
    .word 0x02FE02FF
    .word 0x00000000
    .word 0x00000000
