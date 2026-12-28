# DLL 654 (id 0x81BD): KP_textblock_fi (objects: KP_textblock_fi, KP_textblock_ea, KP_textblock_wa, KP_textblock_ma, DFP_Textblock)
# text 0x4A0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   KP_textblock_fi_ctor
dll_dtor   KP_textblock_fi_dtor
dll_export KP_textblock_fi_setup  # 0
dll_export KP_textblock_fi_control  # 1
dll_export KP_textblock_fi_update  # 2
dll_export KP_textblock_fi_print  # 3
dll_export KP_textblock_fi_free  # 4
dll_export KP_textblock_fi_getModelFlags  # 5
dll_export KP_textblock_fi_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import dllFree, 0x14
got_import gDLL_expgfx, 0x18
got_import bitTableGet, 0x1C
got_import objFindTexture, 0x20
got_import D_8008C958, 0x24
got_import gDLL_hud, 0x28
got_import gDLL_animseq, 0x2C
got_import bitTableSet, 0x30
got_import gDLL_subtitles, 0x34
dll_gp_relocs
    .word KP_textblock_fi_setup
    .word KP_textblock_fi_control
    .word KP_textblock_fi_free
    .word KP_textblock_fi_checkItem
    .word KP_textblock_fi_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel KP_textblock_fi_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KP_textblock_fi_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KP_textblock_fi_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lb     $t6, 0x18($a2)
/* 0044 */ lw     $t8, GOT_text($gp)
/* 0048 */ lw     $v0, 0xB8($a3)
/* 004C */ lwc1   $f4, 0x10($a3)
/* 0050 */ sll    $t7, $t6, 8
/* 0054 */ addiu  $t8, $t8, %lo(KP_textblock_fi_seqCallback)
/* 0058 */ sh     $t7, 0x0($a3)
/* 005C */ sw     $t8, 0xBC($a3)
/* 0060 */ swc1   $f4, 0x0($v0)
/* 0064 */ lb     $t9, 0x19($a2)
/* 0068 */ addiu  $t3, $zero, 0x4
/* 006C */ addiu  $a0, $zero, 0x1003
/* 0070 */ sb     $t9, 0xD($v0)
/* 0074 */ lh     $t0, 0x1A($a2)
/* 0078 */ addiu  $a1, $zero, 0x1
/* 007C */ sh     $t0, 0x8($v0)
/* 0080 */ lh     $t1, 0x1E($a2)
/* 0084 */ sh     $t1, 0x4($v0)
/* 0088 */ lh     $t2, 0x20($a2)
/* 008C */ sh     $zero, 0xA($v0)
/* 0090 */ sb     $t3, 0xE($v0)
/* 0094 */ sh     $t2, 0x6($v0)
/* 0098 */ lw     $t9, GOT_dllLoad($gp)
/* 009C */ sw     $a3, 0x20($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $a3, 0x20($sp)
/* 00B0 */ lw     $at, GOT_data($gp)
/* 00B4 */ sw     $v0, %lo(data_0)($at)
/* 00B8 */ lhu    $t4, 0xB0($a3)
/* 00BC */ ori    $t5, $t4, 0x6000
/* 00C0 */ sh     $t5, 0xB0($a3)
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ jr     $ra
/* 00CC */ addiu  $sp, $sp, 0x20

# export 1
glabel KP_textblock_fi_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x20
/* 00E0 */ sw     $ra, 0x1C($sp)
/* 00E4 */ sw     $gp, 0x18($sp)
/* 00E8 */ lbu    $t6, 0xAF($a0)
/* 00EC */ lw     $t9, GOT_text($gp)
/* 00F0 */ ori    $t7, $t6, 0x8
/* 00F4 */ addiu  $t9, $t9, %lo(KP_textblock_fi_checkItem)
/* 00F8 */ jalr   $t9
/* 00FC */ sb     $t7, 0xAF($a0)
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ addiu  $sp, $sp, 0x20
/* 010C */ jr     $ra
/* 0110 */ nop

# export 2
glabel KP_textblock_fi_update
/* 0114 */ sw     $a0, 0x0($sp)
/* 0118 */ jr     $ra
/* 011C */ nop

# export 3
glabel KP_textblock_fi_print
/* 0120 */ sw     $a0, 0x0($sp)
/* 0124 */ sw     $a1, 0x4($sp)
/* 0128 */ sw     $a2, 0x8($sp)
/* 012C */ sw     $a3, 0xC($sp)
/* 0130 */ jr     $ra
/* 0134 */ nop

# export 4
glabel KP_textblock_fi_free
/* 0138 */ lui    $gp, 0x0
/* 013C */ ori    $gp, $gp, 0x0
/* 0140 */ nop
/* 0144 */ addiu  $sp, $sp, -0x20
/* 0148 */ sw     $ra, 0x1C($sp)
/* 014C */ sw     $gp, 0x18($sp)
/* 0150 */ sw     $a0, 0x20($sp)
/* 0154 */ sw     $a1, 0x24($sp)
/* 0158 */ lw     $a1, GOT_data($gp)
/* 015C */ lw     $a1, %lo(data_0)($a1)
/* 0160 */ beqz   $a1, .L17C
/* 0164 */ nop
/* 0168 */ lw     $t9, GOT_dllFree($gp)
/* 016C */ or     $a0, $a1, $zero
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x18($sp)
.L17C:
/* 017C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0180 */ lw     $a0, 0x20($sp)
/* 0184 */ lw     $t6, 0x0($t6)
/* 0188 */ lw     $t7, 0x0($t6)
/* 018C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ addiu  $sp, $sp, 0x20
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 5
glabel KP_textblock_fi_getModelFlags
/* 01AC */ sw     $a0, 0x0($sp)
/* 01B0 */ or     $v0, $zero, $zero
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 6
glabel KP_textblock_fi_getStateSize
/* 01BC */ sw     $a0, 0x0($sp)
/* 01C0 */ sw     $a1, 0x4($sp)
/* 01C4 */ addiu  $v0, $zero, 0x10
/* 01C8 */ jr     $ra
/* 01CC */ nop

# pulses; item 0x7BF used here starts its sequence and sets its bit
glabel KP_textblock_fi_checkItem
/* 01D0 */ lui    $gp, 0x0
/* 01D4 */ ori    $gp, $gp, 0x0
/* 01D8 */ nop
/* 01DC */ addiu  $sp, $sp, -0x28
/* 01E0 */ sw     $ra, 0x1C($sp)
/* 01E4 */ sw     $gp, 0x18($sp)
/* 01E8 */ sw     $s0, 0x14($sp)
/* 01EC */ sw     $a0, 0x28($sp)
/* 01F0 */ lw     $t6, 0x28($sp)
/* 01F4 */ addiu  $at, $zero, -0x1
/* 01F8 */ addiu  $v1, $zero, 0x1
/* 01FC */ lw     $s0, 0xB8($t6)
/* 0200 */ lh     $a1, 0x6($s0)
/* 0204 */ beq    $a1, $at, .L22C
/* 0208 */ nop
/* 020C */ lw     $t9, GOT_bitTableGet($gp)
/* 0210 */ or     $a0, $a1, $zero
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ sll    $v1, $v0, 16
/* 0220 */ sra    $t7, $v1, 16
/* 0224 */ or     $v1, $t7, $zero
/* 0228 */ lw     $gp, 0x18($sp)
.L22C:
/* 022C */ lw     $t9, GOT_bitTableGet($gp)
/* 0230 */ lh     $a0, 0x4($s0)
/* 0234 */ sh     $v1, 0x22($sp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ sll    $t8, $v0, 16
/* 0244 */ sra    $t9, $t8, 16
/* 0248 */ lw     $gp, 0x18($sp)
/* 024C */ bnez   $t9, .L38C
/* 0250 */ lh     $v1, 0x22($sp)
/* 0254 */ beqz   $v1, .L38C
/* 0258 */ lw     $a0, 0x28($sp)
/* 025C */ lbu    $t0, 0xAF($a0)
/* 0260 */ or     $a1, $zero, $zero
/* 0264 */ or     $a2, $zero, $zero
/* 0268 */ andi   $t1, $t0, 0xFFF7
/* 026C */ sb     $t1, 0xAF($a0)
/* 0270 */ lw     $t9, GOT_objFindTexture($gp)
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ beqz   $v0, .L2F8
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ lw     $at, GOT_D_8008C958($gp)
/* 0288 */ lb     $a0, 0xE($s0)
/* 028C */ lh     $t2, 0xA($s0)
/* 0290 */ lwc1   $f4, 0x0($at)
/* 0294 */ addiu  $t9, $zero, 0xFF
/* 0298 */ negu   $t0, $a0
/* 029C */ trunc.w.s $f6, $f4
/* 02A0 */ mfc1   $t4, $f6
/* 02A4 */ nop
/* 02A8 */ sll    $t5, $t4, 16
/* 02AC */ sra    $t6, $t5, 16
/* 02B0 */ multu  $a0, $t6
/* 02B4 */ mflo   $t7
/* 02B8 */ addu   $t8, $t2, $t7
/* 02BC */ sh     $t8, 0xA($s0)
/* 02C0 */ lh     $v1, 0xA($s0)
/* 02C4 */ slti   $at, $v1, 0x100
/* 02C8 */ bnez   $at, .L2E0
/* 02CC */ nop
/* 02D0 */ sh     $t9, 0xA($s0)
/* 02D4 */ lh     $v1, 0xA($s0)
/* 02D8 */ b      .L2F4
/* 02DC */ sb     $t0, 0xE($s0)
.L2E0:
/* 02E0 */ bgez   $v1, .L2F4
/* 02E4 */ negu   $t1, $a0
/* 02E8 */ sh     $zero, 0xA($s0)
/* 02EC */ lh     $v1, 0xA($s0)
/* 02F0 */ sb     $t1, 0xE($s0)
.L2F4:
/* 02F4 */ sw     $v1, 0x0($v0)
.L2F8:
/* 02F8 */ lw     $t3, GOT_gDLL_hud($gp)
/* 02FC */ addiu  $a0, $zero, 0x7BF
/* 0300 */ lw     $t3, 0x0($t3)
/* 0304 */ lw     $t4, 0x0($t3)
/* 0308 */ lw     $t9, 0x20($t4)  # gDLL_hud[7]
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ beqz   $v0, .L350
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0320 */ lbu    $a0, 0xD($s0)
/* 0324 */ lw     $a1, 0x28($sp)
/* 0328 */ lw     $t5, 0x0($t5)
/* 032C */ addiu  $a2, $zero, -0x1
/* 0330 */ lw     $t6, 0x0($t5)
/* 0334 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x18($sp)
/* 0344 */ addiu  $t2, $zero, 0x1
/* 0348 */ b      .L38C
/* 034C */ sb     $t2, 0xC($s0)
.L350:
/* 0350 */ lbu    $t7, 0xC($s0)
/* 0354 */ beql   $t7, $zero, .L390
/* 0358 */ lw     $ra, 0x1C($sp)
/* 035C */ lw     $t9, GOT_bitTableGet($gp)
/* 0360 */ lh     $a0, 0x4($s0)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ bnez   $v0, .L38C
/* 0370 */ lw     $gp, 0x18($sp)
/* 0374 */ lw     $t9, GOT_bitTableSet($gp)
/* 0378 */ lh     $a0, 0x4($s0)
/* 037C */ addiu  $a1, $zero, 0x1
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x18($sp)
.L38C:
/* 038C */ lw     $ra, 0x1C($sp)
.L390:
/* 0390 */ lw     $s0, 0x14($sp)
/* 0394 */ addiu  $sp, $sp, 0x28
/* 0398 */ jr     $ra
/* 039C */ nop

# sequence callback; event 1 shows its text, event 2 takes it away
glabel KP_textblock_fi_seqCallback
/* 03A0 */ lui    $gp, 0x0
/* 03A4 */ ori    $gp, $gp, 0x0
/* 03A8 */ nop
/* 03AC */ addiu  $sp, $sp, -0x38
/* 03B0 */ sw     $s3, 0x20($sp)
/* 03B4 */ or     $s3, $a2, $zero
/* 03B8 */ sw     $ra, 0x34($sp)
/* 03BC */ sw     $gp, 0x30($sp)
/* 03C0 */ sw     $s6, 0x2C($sp)
/* 03C4 */ sw     $s5, 0x28($sp)
/* 03C8 */ sw     $s4, 0x24($sp)
/* 03CC */ sw     $s2, 0x1C($sp)
/* 03D0 */ sw     $s1, 0x18($sp)
/* 03D4 */ sw     $s0, 0x14($sp)
/* 03D8 */ sw     $a1, 0x3C($sp)
/* 03DC */ sw     $a3, 0x44($sp)
/* 03E0 */ lbu    $v1, 0x98($s3)
/* 03E4 */ lw     $s4, 0xB8($a0)
/* 03E8 */ or     $s1, $zero, $zero
/* 03EC */ blez   $v1, .L474
/* 03F0 */ or     $s0, $s3, $zero
/* 03F4 */ addiu  $s6, $zero, 0x2
/* 03F8 */ addiu  $s5, $zero, 0x1
/* 03FC */ lw     $s2, GOT_gDLL_subtitles($gp)
.L400:
/* 0400 */ lbu    $v0, 0x8E($s0)
/* 0404 */ beql   $v0, $zero, .L468
/* 0408 */ addiu  $s1, $s1, 0x1
/* 040C */ beql   $v0, $s5, .L428
/* 0410 */ lw     $t6, 0x0($s2)
/* 0414 */ beql   $v0, $s6, .L448
/* 0418 */ lw     $t8, 0x0($s2)
/* 041C */ b      .L460
/* 0420 */ sb     $zero, 0x8E($s0)
/* 0424 */ lw     $t6, 0x0($s2)
.L428:
/* 0428 */ lhu    $a0, 0x8($s4)
/* 042C */ lw     $t7, 0x0($t6)
/* 0430 */ lw     $t9, 0x10($t7)  # gDLL_subtitles[3]
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ b      .L45C
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ lw     $t8, 0x0($s2)
.L448:
/* 0448 */ lw     $t0, 0x0($t8)
/* 044C */ lw     $t9, 0x14($t0)  # gDLL_subtitles[4]
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x30($sp)
.L45C:
/* 045C */ sb     $zero, 0x8E($s0)
.L460:
/* 0460 */ lbu    $v1, 0x98($s3)
/* 0464 */ addiu  $s1, $s1, 0x1
.L468:
/* 0468 */ slt    $at, $s1, $v1
/* 046C */ bnez   $at, .L400
/* 0470 */ addiu  $s0, $s0, 0x1
.L474:
/* 0474 */ or     $v0, $zero, $zero
/* 0478 */ lw     $ra, 0x34($sp)
/* 047C */ lw     $s0, 0x14($sp)
/* 0480 */ lw     $s1, 0x18($sp)
/* 0484 */ lw     $s2, 0x1C($sp)
/* 0488 */ lw     $s3, 0x20($sp)
/* 048C */ lw     $s4, 0x24($sp)
/* 0490 */ lw     $s5, 0x28($sp)
/* 0494 */ lw     $s6, 0x2C($sp)
/* 0498 */ jr     $ra
/* 049C */ addiu  $sp, $sp, 0x38

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
