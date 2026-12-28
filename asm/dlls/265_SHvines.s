# DLL 265 (id 0x8038): SHvines (objects: SHvines)
# text 0x4F0, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHvines_ctor
dll_dtor   SHvines_dtor
dll_export SHvines_setup  # 0
dll_export SHvines_control  # 1
dll_export SHvines_update  # 2
dll_export SHvines_print  # 3
dll_export SHvines_free  # 4
dll_export SHvines_getModelFlags  # 5
dll_export SHvines_getStateSize  # 6
dll_header_end

dll_got
got_import func_80030EF0, 0x10
got_import func_800147EC, 0x14
got_import func_80022274, 0x18
got_import func_800267A4, 0x1C
got_import menuSet, 0x20
got_import func_8002394C, 0x24
got_import func_80023914, 0x28
got_import func_8001625C, 0x2C
got_import D_8008C950, 0x30
got_import func_80025F40, 0x34
got_import func_80014670, 0x38
got_import func_80035000, 0x3C
got_import D_8008CA24, 0x40
got_import D_8008C9C4, 0x44
got_import func_800155C4, 0x48
got_import func_80031080, 0x4C
got_import func_80014A80, 0x50
dll_gp_relocs
    .word SHvines_setup
    .word SHvines_control
    .word SHvines_update
    .word SHvines_print
    .word SHvines_free
dll_data_relocs
dll_got_end

dll_text

glabel SHvines_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHvines_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHvines_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_func_80030EF0($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ addiu  $a1, $zero, 0x33
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t6, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $t7, 0x2C($sp)
/* 0060 */ lw     $t9, GOT_func_800147EC($gp)
/* 0064 */ lh     $a0, 0x1E($t7)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ beqz   $v0, .LAC
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lh     $t8, 0x6($s0)
/* 007C */ or     $a0, $s0, $zero
/* 0080 */ ori    $t9, $t8, 0x4000
/* 0084 */ sh     $t9, 0x6($s0)
/* 0088 */ lw     $t9, GOT_func_80022274($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ or     $a0, $s0, $zero
/* 009C */ lw     $t9, GOT_func_800267A4($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
.LAC:
/* 00AC */ lw     $t0, 0x2C($sp)
/* 00B0 */ addiu  $a0, $zero, 0x35
/* 00B4 */ lb     $t1, 0x18($t0)
/* 00B8 */ sll    $t2, $t1, 8
/* 00BC */ sh     $t2, 0x0($s0)
/* 00C0 */ lw     $t9, GOT_menuSet($gp)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lb     $t4, 0xAD($s0)
/* 00D0 */ lw     $t3, 0x7C($s0)
/* 00D4 */ lw     $t8, 0x24($sp)
/* 00D8 */ sll    $t5, $t4, 2
/* 00DC */ addu   $t6, $t3, $t5
/* 00E0 */ lw     $v1, 0x0($t6)
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $a0, 0x0($v1)
/* 00EC */ lh     $t7, 0x62($a0)
/* 00F0 */ sw     $t7, 0x0($t8)
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ lw     $s0, 0x14($sp)
/* 00FC */ jr     $ra
/* 0100 */ addiu  $sp, $sp, 0x28

# export 1
glabel SHvines_control
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x28
/* 0114 */ sw     $s0, 0x14($sp)
/* 0118 */ or     $s0, $a0, $zero
/* 011C */ sw     $ra, 0x1C($sp)
/* 0120 */ sw     $gp, 0x18($sp)
/* 0124 */ lw     $t9, GOT_func_8002394C($gp)
/* 0128 */ lw     $t6, 0x4C($s0)
/* 012C */ jalr   $t9
/* 0130 */ sw     $t6, 0x24($sp)
/* 0134 */ beqz   $v0, .L1B8
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lw     $t9, GOT_func_80023914($gp)
/* 0140 */ sw     $v0, 0x20($sp)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ addiu  $a0, $s0, 0x18
/* 0154 */ addiu  $a1, $v0, 0x18
/* 0158 */ lw     $t9, GOT_func_8001625C($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $t7, 0x24($sp)
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ lw     $a2, 0x20($sp)
/* 0170 */ lh     $v0, 0x1C($t7)
/* 0174 */ multu  $v0, $v0
/* 0178 */ mflo   $t8
/* 017C */ mtc1   $t8, $f4
/* 0180 */ nop
/* 0184 */ cvt.s.w $f6, $f4
/* 0188 */ c.le.s $f0, $f6
/* 018C */ nop
/* 0190 */ bc1fl  .L1BC
/* 0194 */ lbu    $v0, 0x36($s0)
/* 0198 */ lw     $t9, 0x68($a2)
/* 019C */ or     $a0, $a2, $zero
/* 01A0 */ addiu  $a1, $zero, 0x4
/* 01A4 */ lw     $t0, 0x0($t9)
/* 01A8 */ lw     $t9, 0x3C($t0)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x18($sp)
.L1B8:
/* 01B8 */ lbu    $v0, 0x36($s0)
.L1BC:
/* 01BC */ slti   $at, $v0, 0xFF
/* 01C0 */ beql   $at, $zero, .L21C
/* 01C4 */ lw     $ra, 0x1C($sp)
/* 01C8 */ lw     $v1, GOT_D_8008C950($gp)
/* 01CC */ lbu    $v1, 0x0($v1)
/* 01D0 */ slt    $at, $v0, $v1
/* 01D4 */ beqz   $at, .L214
/* 01D8 */ subu   $t3, $v0, $v1
/* 01DC */ lw     $t9, GOT_func_80022274($gp)
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lh     $t1, 0x6($s0)
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ or     $a0, $s0, $zero
/* 01F8 */ ori    $t2, $t1, 0x4000
/* 01FC */ sh     $t2, 0x6($s0)
/* 0200 */ lw     $t9, GOT_func_800267A4($gp)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ b      .L218
/* 0210 */ lw     $gp, 0x18($sp)
.L214:
/* 0214 */ sb     $t3, 0x36($s0)
.L218:
/* 0218 */ lw     $ra, 0x1C($sp)
.L21C:
/* 021C */ lw     $s0, 0x14($sp)
/* 0220 */ addiu  $sp, $sp, 0x28
/* 0224 */ jr     $ra
/* 0228 */ nop

# export 2
glabel SHvines_update
/* 022C */ lui    $gp, 0x0
/* 0230 */ ori    $gp, $gp, 0x0
/* 0234 */ nop
/* 0238 */ addiu  $sp, $sp, -0x30
/* 023C */ sw     $ra, 0x1C($sp)
/* 0240 */ sw     $gp, 0x18($sp)
/* 0244 */ lw     $t9, GOT_func_80025F40($gp)
/* 0248 */ lw     $t6, 0x4C($a0)
/* 024C */ sw     $a0, 0x30($sp)
/* 0250 */ or     $a1, $zero, $zero
/* 0254 */ or     $a2, $zero, $zero
/* 0258 */ addiu  $a3, $sp, 0x28
/* 025C */ jalr   $t9
/* 0260 */ sw     $t6, 0x24($sp)
/* 0264 */ addiu  $at, $zero, 0x1A
/* 0268 */ bne    $v0, $at, .L294
/* 026C */ lw     $gp, 0x18($sp)
/* 0270 */ lw     $t9, GOT_func_80014670($gp)
/* 0274 */ lw     $t7, 0x24($sp)
/* 0278 */ addiu  $a1, $zero, 0x1
/* 027C */ jalr   $t9
/* 0280 */ lh     $a0, 0x1E($t7)
/* 0284 */ lw     $t9, 0x30($sp)
/* 0288 */ lw     $gp, 0x18($sp)
/* 028C */ addiu  $t8, $zero, 0xFD
/* 0290 */ sb     $t8, 0x36($t9)
.L294:
/* 0294 */ lw     $ra, 0x1C($sp)
/* 0298 */ addiu  $sp, $sp, 0x30
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 3
glabel SHvines_print
/* 02A4 */ lui    $gp, 0x0
/* 02A8 */ ori    $gp, $gp, 0x0
/* 02AC */ nop
/* 02B0 */ addiu  $sp, $sp, -0x70
/* 02B4 */ sw     $s0, 0x1C($sp)
/* 02B8 */ or     $s0, $a0, $zero
/* 02BC */ sw     $ra, 0x44($sp)
/* 02C0 */ sw     $fp, 0x40($sp)
/* 02C4 */ sw     $gp, 0x3C($sp)
/* 02C8 */ sw     $s7, 0x38($sp)
/* 02CC */ sw     $s6, 0x34($sp)
/* 02D0 */ sw     $s5, 0x30($sp)
/* 02D4 */ sw     $s4, 0x2C($sp)
/* 02D8 */ sw     $s3, 0x28($sp)
/* 02DC */ sw     $s2, 0x24($sp)
/* 02E0 */ sw     $s1, 0x20($sp)
/* 02E4 */ lb     $t6, 0x87($sp)
/* 02E8 */ lw     $fp, 0xB8($s0)
/* 02EC */ lw     $t7, 0x80($sp)
/* 02F0 */ beqz   $t6, .L440
/* 02F4 */ lui    $at, 0x3F80
/* 02F8 */ lw     $t9, GOT_func_80035000($gp)
/* 02FC */ mtc1   $at, $f4
/* 0300 */ or     $a0, $s0, $zero
/* 0304 */ sw     $t7, 0x10($sp)
/* 0308 */ jalr   $t9
/* 030C */ swc1   $f4, 0x14($sp)
/* 0310 */ lbu    $t8, 0x36($s0)
/* 0314 */ lw     $gp, 0x3C($sp)
/* 0318 */ slti   $at, $t8, 0xFF
/* 031C */ beql   $at, $zero, .L444
/* 0320 */ lw     $ra, 0x44($sp)
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ lwc1   $f6, 0xA8($s0)
/* 032C */ lw     $s5, GOT_D_8008C950($gp)
/* 0330 */ lwc1   $f8, %lo(ro_30)($at)
/* 0334 */ lui    $s3, 0x20
/* 0338 */ lbu    $t9, 0x0($s5)
/* 033C */ mul.s  $f10, $f6, $f8
/* 0340 */ ori    $s3, $s3, 0x1
/* 0344 */ or     $s1, $zero, $zero
/* 0348 */ addiu  $s6, $sp, 0x60
/* 034C */ addiu  $s2, $sp, 0x54
/* 0350 */ blez   $t9, .L440
/* 0354 */ swc1   $f10, 0x5C($sp)
/* 0358 */ lw     $s7, GOT_D_8008CA24($gp)
/* 035C */ lw     $s4, GOT_D_8008C9C4($gp)
.L360:
/* 0360 */ lw     $t9, GOT_func_800155C4($gp)
/* 0364 */ lw     $a1, 0x0($fp)
/* 0368 */ or     $a0, $zero, $zero
/* 036C */ jalr   $t9
/* 0370 */ addiu  $a1, $a1, -0x1
/* 0374 */ lw     $t0, 0x4($s7)
/* 0378 */ lw     $gp, 0x3C($sp)
/* 037C */ or     $a0, $s0, $zero
/* 0380 */ lw     $t1, 0x0($t0)
/* 0384 */ or     $a1, $v0, $zero
/* 0388 */ or     $a2, $s6, $zero
/* 038C */ lw     $t9, 0x34($t1)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $t3, 0x0($s4)
/* 039C */ addiu  $t2, $zero, -0x1
/* 03A0 */ sw     $t2, 0x10($sp)
/* 03A4 */ sw     $zero, 0x14($sp)
/* 03A8 */ lw     $t4, 0x0($t3)
/* 03AC */ lw     $gp, 0x3C($sp)
/* 03B0 */ or     $a0, $s0, $zero
/* 03B4 */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 03B8 */ addiu  $a1, $zero, 0x672
/* 03BC */ or     $a2, $s2, $zero
/* 03C0 */ jalr   $t9
/* 03C4 */ or     $a3, $s3, $zero
/* 03C8 */ lw     $t6, 0x0($s4)
/* 03CC */ addiu  $t5, $zero, -0x1
/* 03D0 */ sw     $t5, 0x10($sp)
/* 03D4 */ sw     $zero, 0x14($sp)
/* 03D8 */ lw     $t7, 0x0($t6)
/* 03DC */ lw     $gp, 0x3C($sp)
/* 03E0 */ or     $a0, $s0, $zero
/* 03E4 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 03E8 */ addiu  $a1, $zero, 0x673
/* 03EC */ or     $a2, $s2, $zero
/* 03F0 */ jalr   $t9
/* 03F4 */ or     $a3, $s3, $zero
/* 03F8 */ lw     $t0, 0x0($s4)
/* 03FC */ addiu  $t8, $zero, -0x1
/* 0400 */ sw     $t8, 0x10($sp)
/* 0404 */ sw     $zero, 0x14($sp)
/* 0408 */ lw     $t1, 0x0($t0)
/* 040C */ lw     $gp, 0x3C($sp)
/* 0410 */ or     $a0, $s0, $zero
/* 0414 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 0418 */ addiu  $a1, $zero, 0x674
/* 041C */ or     $a2, $s2, $zero
/* 0420 */ jalr   $t9
/* 0424 */ or     $a3, $s3, $zero
/* 0428 */ lbu    $t2, 0x0($s5)
/* 042C */ addiu  $s1, $s1, 0x1
/* 0430 */ lw     $gp, 0x3C($sp)
/* 0434 */ slt    $at, $s1, $t2
/* 0438 */ bnez   $at, .L360
/* 043C */ nop
.L440:
/* 0440 */ lw     $ra, 0x44($sp)
.L444:
/* 0444 */ lw     $s0, 0x1C($sp)
/* 0448 */ lw     $s1, 0x20($sp)
/* 044C */ lw     $s2, 0x24($sp)
/* 0450 */ lw     $s3, 0x28($sp)
/* 0454 */ lw     $s4, 0x2C($sp)
/* 0458 */ lw     $s5, 0x30($sp)
/* 045C */ lw     $s6, 0x34($sp)
/* 0460 */ lw     $s7, 0x38($sp)
/* 0464 */ lw     $fp, 0x40($sp)
/* 0468 */ jr     $ra
/* 046C */ addiu  $sp, $sp, 0x70

# export 4
glabel SHvines_free
/* 0470 */ lui    $gp, 0x0
/* 0474 */ ori    $gp, $gp, 0x0
/* 0478 */ nop
/* 047C */ addiu  $sp, $sp, -0x20
/* 0480 */ sw     $ra, 0x1C($sp)
/* 0484 */ sw     $gp, 0x18($sp)
/* 0488 */ sw     $a1, 0x24($sp)
/* 048C */ lw     $t9, GOT_func_80031080($gp)
/* 0490 */ addiu  $a1, $zero, 0x33
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ addiu  $a0, $zero, 0x35
/* 04A4 */ lw     $t9, GOT_func_80014A80($gp)
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x18($sp)
/* 04B4 */ lw     $ra, 0x1C($sp)
/* 04B8 */ addiu  $sp, $sp, 0x20
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 5
glabel SHvines_getModelFlags
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ or     $v0, $zero, $zero
/* 04CC */ jr     $ra
/* 04D0 */ nop

# export 6
glabel SHvines_getStateSize
/* 04D4 */ sw     $a0, 0x0($sp)
/* 04D8 */ sw     $a1, 0x4($sp)
/* 04DC */ addiu  $v0, $zero, 0x4
/* 04E0 */ jr     $ra
/* 04E4 */ nop
/* 04E8 */ nop
/* 04EC */ nop

dll_rodata
ro_0:
    .asciz "\n HIT HIT HIT HIT Hit by Booldy Side Kick \n\n\n"
    .balign 4
ro_30:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
