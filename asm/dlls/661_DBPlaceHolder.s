# DLL 661 (id 0x81C4): DBPlaceHolder (objects: DBPlaceHolder)
# text 0x490, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBPlaceHolder_ctor
dll_dtor   DBPlaceHolder_dtor
dll_export DBPlaceHolder_setup  # 0
dll_export DBPlaceHolder_control  # 1
dll_export DBPlaceHolder_update  # 2
dll_export DBPlaceHolder_print  # 3
dll_export DBPlaceHolder_free  # 4
dll_export DBPlaceHolder_getModelFlags  # 5
dll_export DBPlaceHolder_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import bitTableSet, 0x18
got_import objGetPlayer, 0x1C
got_import atan2s, 0x20
got_import gDLL_animseq, 0x24
got_import objDrawModel, 0x28
got_import objFreeObjectType, 0x2C
dll_gp_relocs
    .word DBPlaceHolder_setup
    .word DBPlaceHolder_control
    .word DBPlaceHolder_print
    .word DBPlaceHolder_free
    .word DBPlaceHolder_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DBPlaceHolder_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBPlaceHolder_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBPlaceHolder_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lbu    $t6, 0x1C($a1)
/* 003C */ lw     $t8, GOT_text($gp)
/* 0040 */ lw     $v1, 0xB8($a3)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ addiu  $t8, $t8, %lo(DBPlaceHolder_seqCallback)
/* 004C */ sh     $t7, 0x0($a3)
/* 0050 */ sw     $t8, 0xBC($a3)
/* 0054 */ sb     $zero, 0x0($v1)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ lh     $a0, 0x18($a1)
/* 0060 */ sw     $a3, 0x28($sp)
/* 0064 */ sw     $a1, 0x2C($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $v1, 0x24($sp)
/* 0078 */ lw     $a1, 0x2C($sp)
/* 007C */ beqz   $v0, .LB0
/* 0080 */ lw     $a3, 0x28($sp)
/* 0084 */ lbu    $t9, 0xAF($a3)
/* 0088 */ ori    $t0, $t9, 0x8
/* 008C */ sb     $t0, 0xAF($a3)
/* 0090 */ lbu    $t1, 0x0($v1)
/* 0094 */ ori    $t2, $t1, 0x1
/* 0098 */ sb     $t2, 0x0($v1)
/* 009C */ lh     $t3, 0x20($a1)
/* 00A0 */ ori    $t5, $t2, 0x10
/* 00A4 */ beql   $t3, $zero, .LB4
/* 00A8 */ lw     $t6, 0x30($sp)
/* 00AC */ sb     $t5, 0x0($v1)
.LB0:
/* 00B0 */ lw     $t6, 0x30($sp)
.LB4:
/* 00B4 */ beql   $t6, $zero, .LCC
/* 00B8 */ lw     $ra, 0x1C($sp)
/* 00BC */ lbu    $t7, 0x0($v1)
/* 00C0 */ ori    $t8, $t7, 0x8
/* 00C4 */ sb     $t8, 0x0($v1)
/* 00C8 */ lw     $ra, 0x1C($sp)
.LCC:
/* 00CC */ addiu  $sp, $sp, 0x28
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 1
glabel DBPlaceHolder_control
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x28
/* 00E8 */ sw     $s0, 0x14($sp)
/* 00EC */ or     $s0, $a0, $zero
/* 00F0 */ sw     $ra, 0x24($sp)
/* 00F4 */ sw     $gp, 0x20($sp)
/* 00F8 */ sw     $s2, 0x1C($sp)
/* 00FC */ sw     $s1, 0x18($sp)
/* 0100 */ lw     $s2, 0x4C($s0)
/* 0104 */ addiu  $at, $zero, 0x1
/* 0108 */ lw     $s1, 0xB8($s0)
/* 010C */ lb     $t6, 0x1F($s2)
/* 0110 */ bnel   $t6, $at, .L168
/* 0114 */ lbu    $v0, 0x0($s1)
/* 0118 */ lbu    $t7, 0x0($s1)
/* 011C */ andi   $t8, $t7, 0x4
/* 0120 */ bnel   $t8, $zero, .L168
/* 0124 */ lbu    $v0, 0x0($s1)
/* 0128 */ lw     $t9, GOT_bitTableGet($gp)
/* 012C */ lh     $a0, 0x1A($s2)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ beqz   $v0, .L164
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0144 */ or     $a0, $s0, $zero
/* 0148 */ addiu  $a1, $zero, 0x27
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lbu    $t9, 0x0($s1)
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ ori    $t0, $t9, 0x4
/* 0160 */ sb     $t0, 0x0($s1)
.L164:
/* 0164 */ lbu    $v0, 0x0($s1)
.L168:
/* 0168 */ andi   $t1, $v0, 0x2
/* 016C */ beql   $t1, $zero, .L1B4
/* 0170 */ andi   $t8, $v0, 0x1
/* 0174 */ lw     $t9, GOT_bitTableSet($gp)
/* 0178 */ lh     $a0, 0x18($s2)
/* 017C */ addiu  $a1, $zero, 0x1
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lbu    $t2, 0xAF($s0)
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ ori    $t3, $t2, 0x8
/* 0194 */ sb     $t3, 0xAF($s0)
/* 0198 */ lbu    $t4, 0x0($s1)
/* 019C */ andi   $t6, $t4, 0xFFFD
/* 01A0 */ ori    $t7, $t6, 0x1
/* 01A4 */ sb     $t6, 0x0($s1)
/* 01A8 */ sb     $t7, 0x0($s1)
/* 01AC */ andi   $v0, $t7, 0xFF
/* 01B0 */ andi   $t8, $v0, 0x1
.L1B4:
/* 01B4 */ bnel   $t8, $zero, .L274
/* 01B8 */ lbu    $v0, 0x0($s1)
/* 01BC */ lbu    $t9, 0xAF($s0)
/* 01C0 */ andi   $t0, $t9, 0x1
/* 01C4 */ beql   $t0, $zero, .L274
/* 01C8 */ lbu    $v0, 0x0($s1)
/* 01CC */ lw     $t9, GOT_bitTableGet($gp)
/* 01D0 */ lh     $a0, 0x1A($s2)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ beqz   $v0, .L270
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lwc1   $f4, 0xC($v0)
/* 01F4 */ lwc1   $f6, 0xC($s0)
/* 01F8 */ lwc1   $f8, 0x14($v0)
/* 01FC */ lwc1   $f10, 0x14($s0)
/* 0200 */ sub.s  $f0, $f4, $f6
/* 0204 */ lw     $gp, 0x20($sp)
/* 0208 */ sub.s  $f2, $f8, $f10
/* 020C */ lw     $t9, GOT_atan2s($gp)
/* 0210 */ trunc.w.s $f16, $f0
/* 0214 */ trunc.w.s $f18, $f2
/* 0218 */ mfc1   $a0, $f16
/* 021C */ mfc1   $a1, $f18
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lbu    $t3, 0xAF($s0)
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ sh     $v0, 0x0($s0)
/* 0234 */ ori    $t4, $t3, 0x8
/* 0238 */ sb     $t4, 0xAF($s0)
/* 023C */ lbu    $t5, 0x0($s1)
/* 0240 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0244 */ or     $a1, $s0, $zero
/* 0248 */ ori    $t6, $t5, 0x2
/* 024C */ sb     $t6, 0x0($s1)
/* 0250 */ lw     $t7, 0x0($t7)
/* 0254 */ lb     $a0, 0x1E($s2)
/* 0258 */ addiu  $a2, $zero, -0x1
/* 025C */ lw     $t8, 0x0($t7)
/* 0260 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x20($sp)
.L270:
/* 0270 */ lbu    $v0, 0x0($s1)
.L274:
/* 0274 */ andi   $t0, $v0, 0x10
/* 0278 */ beql   $t0, $zero, .L31C
/* 027C */ andi   $t2, $v0, 0xFFF7
/* 0280 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0284 */ or     $a0, $s0, $zero
/* 0288 */ lh     $a1, 0x20($s2)
/* 028C */ lw     $t1, 0x0($t1)
/* 0290 */ lw     $t2, 0x0($t1)
/* 0294 */ lw     $t9, 0x54($t2)  # gDLL_animseq[20]
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lbu    $t3, 0x1D($s2)
/* 02A4 */ lw     $gp, 0x20($sp)
/* 02A8 */ andi   $t4, $t3, 0x10
/* 02AC */ beqz   $t4, .L2E0
/* 02B0 */ nop
/* 02B4 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 02B8 */ lb     $a0, 0x1E($s2)
/* 02BC */ or     $a1, $s0, $zero
/* 02C0 */ lw     $t5, 0x0($t5)
/* 02C4 */ lhu    $a2, 0x22($s2)
/* 02C8 */ lw     $t6, 0x0($t5)
/* 02CC */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ b      .L308
/* 02DC */ lw     $gp, 0x20($sp)
.L2E0:
/* 02E0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 02E4 */ lb     $a0, 0x1E($s2)
/* 02E8 */ or     $a1, $s0, $zero
/* 02EC */ lw     $t7, 0x0($t7)
/* 02F0 */ addiu  $a2, $zero, 0x1
/* 02F4 */ lw     $t8, 0x0($t7)
/* 02F8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x20($sp)
.L308:
/* 0308 */ lbu    $t0, 0x0($s1)
/* 030C */ andi   $t1, $t0, 0xFFEF
/* 0310 */ sb     $t1, 0x0($s1)
/* 0314 */ andi   $v0, $t1, 0xFF
/* 0318 */ andi   $t2, $v0, 0xFFF7
.L31C:
/* 031C */ sb     $t2, 0x0($s1)
/* 0320 */ lw     $ra, 0x24($sp)
/* 0324 */ lw     $s0, 0x14($sp)
/* 0328 */ lw     $s1, 0x18($sp)
/* 032C */ lw     $s2, 0x1C($sp)
/* 0330 */ jr     $ra
/* 0334 */ addiu  $sp, $sp, 0x28

# export 2
glabel DBPlaceHolder_update
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ jr     $ra
/* 0340 */ nop

# export 3
glabel DBPlaceHolder_print
/* 0344 */ lui    $gp, 0x0
/* 0348 */ ori    $gp, $gp, 0x0
/* 034C */ nop
/* 0350 */ addiu  $sp, $sp, -0x28
/* 0354 */ sw     $ra, 0x24($sp)
/* 0358 */ sw     $gp, 0x20($sp)
/* 035C */ lb     $t6, 0x3F($sp)
/* 0360 */ lw     $v0, 0xB8($a0)
/* 0364 */ beql   $t6, $zero, .L3C0
/* 0368 */ lw     $ra, 0x24($sp)
/* 036C */ lbu    $t7, 0x0($v0)
/* 0370 */ lui    $at, 0x3F80
/* 0374 */ andi   $t8, $t7, 0x8
/* 0378 */ beqz   $t8, .L38C
/* 037C */ nop
/* 0380 */ mtc1   $at, $f4
/* 0384 */ b      .L398
/* 0388 */ swc1   $f4, 0x8($a0)
.L38C:
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ lwc1   $f6, %lo(ro_0)($at)
/* 0394 */ swc1   $f6, 0x8($a0)
.L398:
/* 0398 */ lw     $t9, 0x38($sp)
/* 039C */ lui    $at, 0x3F80
/* 03A0 */ mtc1   $at, $f8
/* 03A4 */ sw     $t9, 0x10($sp)
/* 03A8 */ lw     $t9, GOT_objDrawModel($gp)
/* 03AC */ swc1   $f8, 0x14($sp)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x20($sp)
/* 03BC */ lw     $ra, 0x24($sp)
.L3C0:
/* 03C0 */ addiu  $sp, $sp, 0x28
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 4
glabel DBPlaceHolder_free
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x20
/* 03DC */ sw     $ra, 0x1C($sp)
/* 03E0 */ sw     $gp, 0x18($sp)
/* 03E4 */ sw     $a1, 0x24($sp)
/* 03E8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 03EC */ addiu  $a1, $zero, 0x27
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ lw     $ra, 0x1C($sp)
/* 0400 */ addiu  $sp, $sp, 0x20
/* 0404 */ jr     $ra
/* 0408 */ nop

# export 5
glabel DBPlaceHolder_getModelFlags
/* 040C */ sw     $a0, 0x0($sp)
/* 0410 */ or     $v0, $zero, $zero
/* 0414 */ jr     $ra
/* 0418 */ nop

# export 6
glabel DBPlaceHolder_getStateSize
/* 041C */ sw     $a0, 0x0($sp)
/* 0420 */ sw     $a1, 0x4($sp)
/* 0424 */ addiu  $v0, $zero, 0x1
/* 0428 */ jr     $ra
/* 042C */ nop

# sequence callback; sets its bit when the sequence record's command is 2
glabel DBPlaceHolder_seqCallback
/* 0430 */ lui    $gp, 0x0
/* 0434 */ ori    $gp, $gp, 0x0
/* 0438 */ nop
/* 043C */ addiu  $sp, $sp, -0x20
/* 0440 */ sw     $ra, 0x1C($sp)
/* 0444 */ sw     $gp, 0x18($sp)
/* 0448 */ sw     $a1, 0x24($sp)
/* 044C */ sw     $a3, 0x2C($sp)
/* 0450 */ lbu    $t6, 0x8D($a2)
/* 0454 */ addiu  $at, $zero, 0x2
/* 0458 */ lw     $v0, 0x4C($a0)
/* 045C */ bnel   $t6, $at, .L480
/* 0460 */ or     $v0, $zero, $zero
/* 0464 */ lw     $t9, GOT_bitTableSet($gp)
/* 0468 */ lh     $a0, 0x18($v0)
/* 046C */ addiu  $a1, $zero, 0x1
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x18($sp)
/* 047C */ or     $v0, $zero, $zero
.L480:
/* 0480 */ lw     $ra, 0x1C($sp)
/* 0484 */ addiu  $sp, $sp, 0x20
/* 0488 */ jr     $ra
/* 048C */ nop

dll_rodata
ro_0:
    .word 0x3727C5AC  # 1e-05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
