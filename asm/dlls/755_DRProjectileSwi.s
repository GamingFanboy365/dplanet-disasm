# DLL 755 (id 0x8222): DRProjectileSwi (objects: DRProjectileSwi)
# text 0x4A0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DRProjectileSwi_ctor
dll_dtor   DRProjectileSwi_dtor
dll_export DRProjectileSwi_setup  # 0
dll_export DRProjectileSwi_control  # 1
dll_export DRProjectileSwi_update  # 2
dll_export DRProjectileSwi_print  # 3
dll_export DRProjectileSwi_free  # 4
dll_export DRProjectileSwi_getModelFlags  # 5
dll_export DRProjectileSwi_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetHit, 0x14
got_import bitTableSet, 0x18
got_import mathRnd, 0x1C
got_import objDrawModel, 0x20
got_import gDLL_amsfx, 0x24
got_import objFindTexture, 0x28
got_import func_80060B20, 0x2C
dll_gp_relocs
    .word DRProjectileSwi_setup
    .word DRProjectileSwi_control
    .word DRProjectileSwi_print
    .word DRProjectileSwi_showPosition
dll_data_relocs
dll_got_end

dll_text

glabel DRProjectileSwi_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DRProjectileSwi_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DRProjectileSwi_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lb     $t6, 0x18($a3)
/* 0044 */ lhu    $t1, 0xB0($s0)
/* 0048 */ lw     $v1, 0xB8($s0)
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ sh     $t7, 0x0($s0)
/* 0054 */ lh     $t8, 0x1A($a3)
/* 0058 */ ori    $t2, $t1, 0x2000
/* 005C */ sh     $t2, 0xB0($s0)
/* 0060 */ sll    $t9, $t8, 8
/* 0064 */ sh     $t9, 0x2($s0)
/* 0068 */ lh     $a2, 0x1C($a3)
/* 006C */ addiu  $t3, $zero, 0x40
/* 0070 */ addiu  $t1, $zero, 0x1
/* 0074 */ bnel   $a2, $zero, .L88
/* 0078 */ mtc1   $a2, $f4
/* 007C */ sh     $t3, 0x1C($a3)
/* 0080 */ lh     $a2, 0x1C($a3)
/* 0084 */ mtc1   $a2, $f4
.L88:
/* 0088 */ lw     $v0, 0x50($s0)
/* 008C */ lui    $at, 0x3C80
/* 0090 */ cvt.s.w $f6, $f4
/* 0094 */ lwc1   $f8, 0x4($v0)
/* 0098 */ mtc1   $at, $f16
/* 009C */ lw     $t8, 0x54($s0)
/* 00A0 */ mul.s  $f10, $f6, $f8
/* 00A4 */ nop
/* 00A8 */ mul.s  $f18, $f10, $f16
/* 00AC */ swc1   $f18, 0x8($s0)
/* 00B0 */ lh     $t4, 0x1C($a3)
/* 00B4 */ lbu    $t5, 0x90($v0)
/* 00B8 */ multu  $t4, $t5
/* 00BC */ mflo   $t6
/* 00C0 */ bgez   $t6, .LD0
/* 00C4 */ sra    $t7, $t6, 6
/* 00C8 */ addiu  $at, $t6, 0x3F
/* 00CC */ sra    $t7, $at, 6
.LD0:
/* 00D0 */ sh     $t7, 0x52($t8)
/* 00D4 */ lb     $t9, 0x19($a3)
/* 00D8 */ slti   $at, $t9, 0x2
/* 00DC */ bnez   $at, .LE8
/* 00E0 */ nop
/* 00E4 */ sb     $t1, 0x19($a3)
.LE8:
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ lh     $a0, 0x1E($a3)
/* 00F0 */ sw     $a3, 0x2C($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ sw     $v1, 0x24($sp)
/* 00FC */ lw     $v1, 0x24($sp)
/* 0100 */ sll    $t3, $v0, 6
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lbu    $t5, 0x0($v1)
/* 010C */ andi   $t4, $t3, 0x40
/* 0110 */ lw     $a3, 0x2C($sp)
/* 0114 */ andi   $t6, $t5, 0xFFBF
/* 0118 */ or     $t7, $t4, $t6
/* 011C */ sb     $t7, 0x0($v1)
/* 0120 */ lw     $t9, GOT_bitTableGet($gp)
/* 0124 */ lh     $a0, 0x20($a3)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $v1, 0x24($sp)
/* 0134 */ sll    $t1, $v0, 7
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lbu    $t2, 0x0($v1)
/* 0140 */ lw     $a3, 0x2C($sp)
/* 0144 */ andi   $t3, $t2, 0xFF7F
/* 0148 */ or     $t5, $t1, $t3
/* 014C */ sb     $t5, 0x0($v1)
/* 0150 */ lhu    $t0, 0x0($v1)
/* 0154 */ sll    $t6, $t0, 17
/* 0158 */ bgez   $t6, .L198
/* 015C */ nop
/* 0160 */ lb     $t8, 0x19($a3)
/* 0164 */ srl    $t7, $t0, 15
/* 0168 */ or     $a0, $s0, $zero
/* 016C */ xor    $a1, $t7, $t8
/* 0170 */ addiu  $a1, $a1, 0x1
/* 0174 */ andi   $t9, $a1, 0x1
/* 0178 */ or     $a1, $t9, $zero
/* 017C */ lw     $t9, GOT_text($gp)
/* 0180 */ or     $a2, $zero, $zero
/* 0184 */ addiu  $t9, $t9, %lo(DRProjectileSwi_showPosition)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ b      .L1B4
/* 0194 */ lw     $gp, 0x18($sp)
.L198:
/* 0198 */ lw     $t9, GOT_text($gp)
/* 019C */ or     $a0, $s0, $zero
/* 01A0 */ or     $a1, $zero, $zero
/* 01A4 */ addiu  $t9, $t9, %lo(DRProjectileSwi_showPosition)
/* 01A8 */ jalr   $t9
/* 01AC */ or     $a2, $zero, $zero
/* 01B0 */ lw     $gp, 0x18($sp)
.L1B4:
/* 01B4 */ lw     $ra, 0x1C($sp)
/* 01B8 */ lw     $s0, 0x14($sp)
/* 01BC */ addiu  $sp, $sp, 0x28
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# export 1
glabel DRProjectileSwi_control
/* 01C8 */ lui    $gp, 0x0
/* 01CC */ ori    $gp, $gp, 0x0
/* 01D0 */ nop
/* 01D4 */ addiu  $sp, $sp, -0x38
/* 01D8 */ sw     $s2, 0x1C($sp)
/* 01DC */ or     $s2, $a0, $zero
/* 01E0 */ sw     $ra, 0x24($sp)
/* 01E4 */ sw     $gp, 0x20($sp)
/* 01E8 */ sw     $s1, 0x18($sp)
/* 01EC */ sw     $s0, 0x14($sp)
/* 01F0 */ lw     $s0, 0xB8($s2)
/* 01F4 */ lw     $s1, 0x4C($s2)
/* 01F8 */ sb     $zero, 0x2B($sp)
/* 01FC */ lhu    $t6, 0x0($s0)
/* 0200 */ or     $a0, $s2, $zero
/* 0204 */ sll    $t8, $t6, 17
/* 0208 */ bltz   $t8, .L244
/* 020C */ nop
/* 0210 */ lw     $t9, GOT_bitTableGet($gp)
/* 0214 */ lh     $a0, 0x1E($s1)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lbu    $t2, 0x0($s0)
/* 0224 */ andi   $t9, $v0, 0x1
/* 0228 */ sll    $t0, $t9, 6
/* 022C */ andi   $t1, $t0, 0x40
/* 0230 */ andi   $t3, $t2, 0xFFBF
/* 0234 */ or     $t4, $t1, $t3
/* 0238 */ lw     $gp, 0x20($sp)
/* 023C */ b      .L330
/* 0240 */ sb     $t4, 0x0($s0)
.L244:
/* 0244 */ lw     $t9, GOT_objGetHit($gp)
/* 0248 */ or     $a1, $zero, $zero
/* 024C */ or     $a2, $zero, $zero
/* 0250 */ jalr   $t9
/* 0254 */ or     $a3, $zero, $zero
/* 0258 */ addiu  $at, $zero, 0xF
/* 025C */ bne    $v0, $at, .L280
/* 0260 */ lw     $gp, 0x20($sp)
/* 0264 */ lhu    $a1, 0x0($s0)
/* 0268 */ lw     $t9, GOT_bitTableSet($gp)
/* 026C */ lh     $a0, 0x20($s1)
/* 0270 */ srl    $t5, $a1, 15
/* 0274 */ jalr   $t9
/* 0278 */ xori   $a1, $t5, 0x1
/* 027C */ lw     $gp, 0x20($sp)
.L280:
/* 0280 */ lw     $t9, GOT_bitTableGet($gp)
/* 0284 */ lh     $a0, 0x20($s1)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lhu    $v1, 0x0($s0)
/* 0294 */ lw     $gp, 0x20($sp)
/* 0298 */ srl    $t7, $v1, 15
/* 029C */ beq    $v0, $t7, .L2C0
/* 02A0 */ xori   $t9, $t7, 0x1
/* 02A4 */ lbu    $t1, 0x0($s0)
/* 02A8 */ sll    $t2, $t9, 7
/* 02AC */ addiu  $t5, $zero, 0x1
/* 02B0 */ andi   $t3, $t1, 0xFF7F
/* 02B4 */ or     $t4, $t2, $t3
/* 02B8 */ sb     $t4, 0x0($s0)
/* 02BC */ sb     $t5, 0x2B($sp)
.L2C0:
/* 02C0 */ lw     $t9, GOT_mathRnd($gp)
/* 02C4 */ or     $a0, $zero, $zero
/* 02C8 */ addiu  $a1, $zero, 0x6
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ bnez   $v0, .L2FC
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ lw     $t9, GOT_text($gp)
/* 02E0 */ or     $a0, $s2, $zero
/* 02E4 */ or     $a1, $zero, $zero
/* 02E8 */ addiu  $t9, $t9, %lo(DRProjectileSwi_showPosition)
/* 02EC */ jalr   $t9
/* 02F0 */ or     $a2, $zero, $zero
/* 02F4 */ b      .L330
/* 02F8 */ lw     $gp, 0x20($sp)
.L2FC:
/* 02FC */ lhu    $t6, 0x0($s0)
/* 0300 */ lb     $t8, 0x19($s1)
/* 0304 */ or     $a0, $s2, $zero
/* 0308 */ srl    $t7, $t6, 15
/* 030C */ xor    $a1, $t7, $t8
/* 0310 */ andi   $t9, $a1, 0x1
/* 0314 */ addiu  $a1, $t9, 0x1
/* 0318 */ lw     $t9, GOT_text($gp)
/* 031C */ lbu    $a2, 0x2B($sp)
/* 0320 */ addiu  $t9, $t9, %lo(DRProjectileSwi_showPosition)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x20($sp)
.L330:
/* 0330 */ lw     $ra, 0x24($sp)
/* 0334 */ lw     $s0, 0x14($sp)
/* 0338 */ lw     $s1, 0x18($sp)
/* 033C */ lw     $s2, 0x1C($sp)
/* 0340 */ jr     $ra
/* 0344 */ addiu  $sp, $sp, 0x38

# export 2
glabel DRProjectileSwi_update
/* 0348 */ sw     $a0, 0x0($sp)
/* 034C */ jr     $ra
/* 0350 */ nop

# export 3
glabel DRProjectileSwi_print
/* 0354 */ lui    $gp, 0x0
/* 0358 */ ori    $gp, $gp, 0x0
/* 035C */ nop
/* 0360 */ addiu  $sp, $sp, -0x28
/* 0364 */ sw     $ra, 0x24($sp)
/* 0368 */ sw     $gp, 0x20($sp)
/* 036C */ lb     $t6, 0x3F($sp)
/* 0370 */ lw     $t7, 0x38($sp)
/* 0374 */ lui    $at, 0x3F80
/* 0378 */ beql   $t6, $zero, .L39C
/* 037C */ lw     $ra, 0x24($sp)
/* 0380 */ lw     $t9, GOT_objDrawModel($gp)
/* 0384 */ mtc1   $at, $f18
/* 0388 */ sw     $t7, 0x10($sp)
/* 038C */ jalr   $t9
/* 0390 */ swc1   $f18, 0x14($sp)
/* 0394 */ lw     $gp, 0x20($sp)
/* 0398 */ lw     $ra, 0x24($sp)
.L39C:
/* 039C */ addiu  $sp, $sp, 0x28
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# export 4
glabel DRProjectileSwi_free
/* 03A8 */ sw     $a0, 0x0($sp)
/* 03AC */ sw     $a1, 0x4($sp)
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 5
glabel DRProjectileSwi_getModelFlags
/* 03B8 */ sw     $a0, 0x0($sp)
/* 03BC */ or     $v0, $zero, $zero
/* 03C0 */ jr     $ra
/* 03C4 */ nop

# export 6
glabel DRProjectileSwi_getStateSize
/* 03C8 */ sw     $a0, 0x0($sp)
/* 03CC */ sw     $a1, 0x4($sp)
/* 03D0 */ addiu  $v0, $zero, 0x4
/* 03D4 */ jr     $ra
/* 03D8 */ nop

# texture frame and sound for switch on or off
glabel DRProjectileSwi_showPosition
/* 03DC */ lui    $gp, 0x0
/* 03E0 */ ori    $gp, $gp, 0x0
/* 03E4 */ nop
/* 03E8 */ addiu  $sp, $sp, -0x30
/* 03EC */ sw     $ra, 0x2C($sp)
/* 03F0 */ sw     $gp, 0x28($sp)
/* 03F4 */ sw     $a0, 0x30($sp)
/* 03F8 */ sw     $a1, 0x34($sp)
/* 03FC */ beqz   $a2, .L44C
/* 0400 */ lw     $t6, 0x34($sp)
/* 0404 */ beqz   $t6, .L414
/* 0408 */ addiu  $v0, $zero, 0x9F7
/* 040C */ b      .L414
/* 0410 */ addiu  $v0, $zero, 0x9F6
.L414:
/* 0414 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0418 */ sw     $zero, 0x10($sp)
/* 041C */ sw     $zero, 0x14($sp)
/* 0420 */ lw     $t7, 0x0($t7)
/* 0424 */ sw     $zero, 0x18($sp)
/* 0428 */ lw     $a0, 0x30($sp)
/* 042C */ lw     $t8, 0x0($t7)
/* 0430 */ andi   $a1, $v0, 0xFFFF
/* 0434 */ addiu  $a2, $zero, 0x7F
/* 0438 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x28($sp)
.L44C:
/* 044C */ lw     $t9, GOT_objFindTexture($gp)
/* 0450 */ lw     $a0, 0x30($sp)
/* 0454 */ or     $a1, $zero, $zero
/* 0458 */ jalr   $t9
/* 045C */ or     $a2, $zero, $zero
/* 0460 */ beqz   $v0, .L474
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ lw     $t0, 0x34($sp)
/* 046C */ sll    $t1, $t0, 8
/* 0470 */ sw     $t1, 0x0($v0)
.L474:
/* 0474 */ lw     $t9, GOT_func_80060B20($gp)
/* 0478 */ lw     $a0, GOT_ro($gp)
/* 047C */ lw     $a1, 0x34($sp)
/* 0480 */ jalr   $t9
/* 0484 */ addiu  $a0, $a0, %lo(ro_18)
/* 0488 */ lw     $gp, 0x28($sp)
/* 048C */ lw     $ra, 0x2C($sp)
/* 0490 */ addiu  $sp, $sp, 0x30
/* 0494 */ jr     $ra
/* 0498 */ nop
/* 049C */ nop

dll_rodata
ro_0:
    .asciz " HIT BY THING %i %i "
    .balign 4
ro_18:
    .asciz " pos %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
