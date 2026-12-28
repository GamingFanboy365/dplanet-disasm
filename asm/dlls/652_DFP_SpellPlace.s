# DLL 652 (id 0x81BB): DFP_SpellPlace (objects: DFP_SpellPlace)
# text 0x480, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFP_SpellPlace_ctor
dll_dtor   DFP_SpellPlace_dtor
dll_export DFP_SpellPlace_setup  # 0
dll_export DFP_SpellPlace_control  # 1
dll_export DFP_SpellPlace_update  # 2
dll_export DFP_SpellPlace_print  # 3
dll_export DFP_SpellPlace_free  # 4
dll_export DFP_SpellPlace_getModelFlags  # 5
dll_export DFP_SpellPlace_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistance, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_expgfx, 0x20
got_import gDLL_hud, 0x24
got_import gDLL_animseq, 0x28
got_import bitTableSet, 0x2C
dll_gp_relocs
    .word DFP_SpellPlace_setup
    .word DFP_SpellPlace_control
    .word DFP_SpellPlace_free
    .word DFP_SpellPlace_checkItemAct1
    .word DFP_SpellPlace_checkItemAct2
dll_data_relocs
dll_got_end

dll_text

glabel DFP_SpellPlace_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_SpellPlace_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_SpellPlace_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(DFP_SpellPlace_emptySeqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ lh     $t9, 0x1E($a1)
/* 005C */ sh     $t9, 0x0($v1)
/* 0060 */ lh     $t0, 0x20($a1)
/* 0064 */ sh     $t0, 0x2($v1)
/* 0068 */ lw     $t9, GOT_bitTableGet($gp)
/* 006C */ lh     $a0, 0x2($v1)
/* 0070 */ sw     $a2, 0x28($sp)
/* 0074 */ jalr   $t9
/* 0078 */ sw     $v1, 0x24($sp)
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $v1, 0x24($sp)
/* 0084 */ beqz   $v0, .LBC
/* 0088 */ lw     $a2, 0x28($sp)
/* 008C */ lw     $t9, GOT_bitTableGet($gp)
/* 0090 */ lh     $a0, 0x0($v1)
/* 0094 */ sw     $a2, 0x28($sp)
/* 0098 */ jalr   $t9
/* 009C */ sw     $v1, 0x24($sp)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lw     $v1, 0x24($sp)
/* 00A8 */ beqz   $v0, .LBC
/* 00AC */ lw     $a2, 0x28($sp)
/* 00B0 */ addiu  $t1, $zero, 0x1
/* 00B4 */ b      .LC8
/* 00B8 */ sb     $t1, 0x4($v1)
.LBC:
/* 00BC */ lbu    $t2, 0xAF($a2)
/* 00C0 */ ori    $t3, $t2, 0x8
/* 00C4 */ sb     $t3, 0xAF($a2)
.LC8:
/* 00C8 */ lhu    $t4, 0xB0($a2)
/* 00CC */ ori    $t5, $t4, 0x6000
/* 00D0 */ sh     $t5, 0xB0($a2)
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ jr     $ra
/* 00DC */ addiu  $sp, $sp, 0x28

# export 1
glabel DFP_SpellPlace_control
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x20
/* 00F0 */ sw     $ra, 0x1C($sp)
/* 00F4 */ sw     $gp, 0x18($sp)
/* 00F8 */ sw     $a0, 0x20($sp)
/* 00FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ beqz   $v0, .L1B4
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0114 */ lw     $a0, 0x20($sp)
/* 0118 */ addiu  $a1, $v0, 0x18
/* 011C */ jalr   $t9
/* 0120 */ addiu  $a0, $a0, 0x18
/* 0124 */ lui    $at, 0x42C8
/* 0128 */ mtc1   $at, $f4
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ c.lt.s $f4, $f0
/* 0134 */ nop
/* 0138 */ bc1tl  .L1B8
/* 013C */ lw     $ra, 0x1C($sp)
/* 0140 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0144 */ lw     $t6, 0x20($sp)
/* 0148 */ lw     $t7, 0x0($t7)
/* 014C */ lb     $a0, 0xAC($t6)
/* 0150 */ lw     $t8, 0x0($t7)
/* 0154 */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ addiu  $at, $zero, 0x1
/* 0164 */ beq    $v0, $at, .L180
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ addiu  $at, $zero, 0x2
/* 0170 */ beq    $v0, $at, .L19C
/* 0174 */ nop
/* 0178 */ b      .L1B8
/* 017C */ lw     $ra, 0x1C($sp)
.L180:
/* 0180 */ lw     $t9, GOT_text($gp)
/* 0184 */ lw     $a0, 0x20($sp)
/* 0188 */ addiu  $t9, $t9, %lo(DFP_SpellPlace_checkItemAct1)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ b      .L1B4
/* 0198 */ lw     $gp, 0x18($sp)
.L19C:
/* 019C */ lw     $t9, GOT_text($gp)
/* 01A0 */ lw     $a0, 0x20($sp)
/* 01A4 */ addiu  $t9, $t9, %lo(DFP_SpellPlace_checkItemAct2)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x18($sp)
.L1B4:
/* 01B4 */ lw     $ra, 0x1C($sp)
.L1B8:
/* 01B8 */ addiu  $sp, $sp, 0x20
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 2
glabel DFP_SpellPlace_update
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 3
glabel DFP_SpellPlace_print
/* 01D0 */ sw     $a0, 0x0($sp)
/* 01D4 */ sw     $a1, 0x4($sp)
/* 01D8 */ sw     $a2, 0x8($sp)
/* 01DC */ sw     $a3, 0xC($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 4
glabel DFP_SpellPlace_free
/* 01E8 */ lui    $gp, 0x0
/* 01EC */ ori    $gp, $gp, 0x0
/* 01F0 */ nop
/* 01F4 */ addiu  $sp, $sp, -0x20
/* 01F8 */ sw     $ra, 0x1C($sp)
/* 01FC */ sw     $gp, 0x18($sp)
/* 0200 */ sw     $a1, 0x24($sp)
/* 0204 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0208 */ lw     $t6, 0x0($t6)
/* 020C */ lw     $t7, 0x0($t6)
/* 0210 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x18($sp)
/* 0220 */ lw     $ra, 0x1C($sp)
/* 0224 */ addiu  $sp, $sp, 0x20
/* 0228 */ jr     $ra
/* 022C */ nop

# export 5
glabel DFP_SpellPlace_getModelFlags
/* 0230 */ sw     $a0, 0x0($sp)
/* 0234 */ or     $v0, $zero, $zero
/* 0238 */ jr     $ra
/* 023C */ nop

# export 6
glabel DFP_SpellPlace_getStateSize
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ sw     $a1, 0x4($sp)
/* 0248 */ addiu  $v0, $zero, 0x6
/* 024C */ jr     $ra
/* 0250 */ nop

# act 1: item 0x2E8 used here starts sequence 0 and sets its bit
glabel DFP_SpellPlace_checkItemAct1
/* 0254 */ lui    $gp, 0x0
/* 0258 */ ori    $gp, $gp, 0x0
/* 025C */ nop
/* 0260 */ addiu  $sp, $sp, -0x30
/* 0264 */ sw     $s1, 0x1C($sp)
/* 0268 */ or     $s1, $a0, $zero
/* 026C */ sw     $ra, 0x24($sp)
/* 0270 */ sw     $gp, 0x20($sp)
/* 0274 */ sw     $s0, 0x18($sp)
/* 0278 */ lw     $t9, GOT_bitTableGet($gp)
/* 027C */ lw     $s0, 0xB8($s1)
/* 0280 */ jalr   $t9
/* 0284 */ lh     $a0, 0x2($s0)
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ lh     $a0, 0x0($s0)
/* 0290 */ sh     $v0, 0x2A($sp)
/* 0294 */ lw     $t9, GOT_bitTableGet($gp)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ sll    $t7, $v0, 16
/* 02A4 */ sra    $t8, $t7, 16
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ bnez   $t8, .L350
/* 02B0 */ lh     $v1, 0x2A($sp)
/* 02B4 */ beql   $v1, $zero, .L354
/* 02B8 */ lw     $ra, 0x24($sp)
/* 02BC */ lbu    $t9, 0x4($s0)
/* 02C0 */ bnel   $t9, $zero, .L354
/* 02C4 */ lw     $ra, 0x24($sp)
/* 02C8 */ lbu    $t0, 0xAF($s1)
/* 02CC */ andi   $t1, $t0, 0xFFF7
/* 02D0 */ beqz   $v1, .L350
/* 02D4 */ sb     $t1, 0xAF($s1)
/* 02D8 */ lw     $t2, GOT_gDLL_hud($gp)
/* 02DC */ addiu  $a0, $zero, 0x2E8
/* 02E0 */ lw     $t2, 0x0($t2)
/* 02E4 */ lw     $t3, 0x0($t2)
/* 02E8 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ beqz   $v0, .L350
/* 02F8 */ lw     $gp, 0x20($sp)
/* 02FC */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0300 */ or     $a0, $zero, $zero
/* 0304 */ or     $a1, $s1, $zero
/* 0308 */ lw     $t4, 0x0($t4)
/* 030C */ addiu  $a2, $zero, -0x1
/* 0310 */ lw     $t5, 0x0($t4)
/* 0314 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ addiu  $t6, $zero, 0x1
/* 0328 */ sb     $t6, 0x4($s0)
/* 032C */ lbu    $t7, 0xAF($s1)
/* 0330 */ addiu  $a1, $zero, 0x1
/* 0334 */ ori    $t8, $t7, 0x8
/* 0338 */ sb     $t8, 0xAF($s1)
/* 033C */ lw     $t9, GOT_bitTableSet($gp)
/* 0340 */ lh     $a0, 0x0($s0)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x20($sp)
.L350:
/* 0350 */ lw     $ra, 0x24($sp)
.L354:
/* 0354 */ lw     $s0, 0x18($sp)
/* 0358 */ lw     $s1, 0x1C($sp)
/* 035C */ jr     $ra
/* 0360 */ addiu  $sp, $sp, 0x30

# act 2: item 0x123 used here starts sequence 1; does not set the bit
glabel DFP_SpellPlace_checkItemAct2
/* 0364 */ lui    $gp, 0x0
/* 0368 */ ori    $gp, $gp, 0x0
/* 036C */ nop
/* 0370 */ addiu  $sp, $sp, -0x30
/* 0374 */ sw     $s0, 0x18($sp)
/* 0378 */ or     $s0, $a0, $zero
/* 037C */ sw     $ra, 0x24($sp)
/* 0380 */ sw     $gp, 0x20($sp)
/* 0384 */ sw     $s1, 0x1C($sp)
/* 0388 */ lw     $t9, GOT_bitTableGet($gp)
/* 038C */ lw     $s1, 0xB8($s0)
/* 0390 */ jalr   $t9
/* 0394 */ lh     $a0, 0x2($s1)
/* 0398 */ lw     $gp, 0x20($sp)
/* 039C */ lh     $a0, 0x0($s1)
/* 03A0 */ sh     $v0, 0x2A($sp)
/* 03A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ sll    $t7, $v0, 16
/* 03B4 */ sra    $t8, $t7, 16
/* 03B8 */ lw     $gp, 0x20($sp)
/* 03BC */ bnez   $t8, .L448
/* 03C0 */ lh     $v1, 0x2A($sp)
/* 03C4 */ beql   $v1, $zero, .L44C
/* 03C8 */ lw     $ra, 0x24($sp)
/* 03CC */ lbu    $t9, 0x4($s1)
/* 03D0 */ bnel   $t9, $zero, .L44C
/* 03D4 */ lw     $ra, 0x24($sp)
/* 03D8 */ lbu    $t0, 0xAF($s0)
/* 03DC */ andi   $t1, $t0, 0xFFF7
/* 03E0 */ beqz   $v1, .L448
/* 03E4 */ sb     $t1, 0xAF($s0)
/* 03E8 */ lw     $t2, GOT_gDLL_hud($gp)
/* 03EC */ addiu  $a0, $zero, 0x123
/* 03F0 */ lw     $t2, 0x0($t2)
/* 03F4 */ lw     $t3, 0x0($t2)
/* 03F8 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ beqz   $v0, .L448
/* 0408 */ lw     $gp, 0x20($sp)
/* 040C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0410 */ addiu  $a0, $zero, 0x1
/* 0414 */ or     $a1, $s0, $zero
/* 0418 */ lw     $t4, 0x0($t4)
/* 041C */ addiu  $a2, $zero, -0x1
/* 0420 */ lw     $t5, 0x0($t4)
/* 0424 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x20($sp)
/* 0434 */ addiu  $t6, $zero, 0x1
/* 0438 */ sb     $t6, 0x4($s1)
/* 043C */ lbu    $t7, 0xAF($s0)
/* 0440 */ ori    $t8, $t7, 0x8
/* 0444 */ sb     $t8, 0xAF($s0)
.L448:
/* 0448 */ lw     $ra, 0x24($sp)
.L44C:
/* 044C */ lw     $s0, 0x18($sp)
/* 0450 */ lw     $s1, 0x1C($sp)
/* 0454 */ jr     $ra
/* 0458 */ addiu  $sp, $sp, 0x30

# same code as Fall_Ladders_emptySeqCallback: sequence callback that does nothing
glabel DFP_SpellPlace_emptySeqCallback
/* 045C */ sw     $a0, 0x0($sp)
/* 0460 */ sw     $a1, 0x4($sp)
/* 0464 */ sw     $a2, 0x8($sp)
/* 0468 */ sw     $a3, 0xC($sp)
/* 046C */ or     $v0, $zero, $zero
/* 0470 */ jr     $ra
/* 0474 */ nop
/* 0478 */ nop
/* 047C */ nop
