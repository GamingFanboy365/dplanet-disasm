# DLL 449 (id 0x80F0): CClightfoot (objects: CClightfoot)
# text 0x370, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CClightfoot_ctor
dll_dtor   CClightfoot_dtor
dll_export CClightfoot_setup  # 0
dll_export CClightfoot_control  # 1
dll_export CClightfoot_update  # 2
dll_export CClightfoot_print  # 3
dll_export CClightfoot_free  # 4
dll_export CClightfoot_getModelFlags  # 5
dll_export CClightfoot_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import objGetPlayer, 0x18
got_import objLookUpdate, 0x1C
got_import objBlinkEyes, 0x20
got_import objSetAnim, 0x24
got_import D_8008C958, 0x28
got_import objAdvanceAnim, 0x2C
got_import bitTableSet, 0x30
got_import objDrawModel, 0x34
got_import objFreeObjectType, 0x38
got_import gDLL_animseq, 0x3C
dll_gp_relocs
    .word CClightfoot_setup
    .word CClightfoot_control
    .word CClightfoot_print
    .word CClightfoot_free
    .word CClightfoot_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CClightfoot_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CClightfoot_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CClightfoot_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ lw     $t6, 0xB8($a2)
/* 0044 */ lw     $t7, GOT_text($gp)
/* 0048 */ addiu  $a0, $zero, 0x3B0
/* 004C */ sw     $t6, 0x24($sp)
/* 0050 */ addiu  $t7, $t7, %lo(CClightfoot_seqCallback)
/* 0054 */ sw     $t7, 0xBC($a2)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ sw     $a2, 0x28($sp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $t8, 0x24($sp)
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $a0, 0x28($sp)
/* 0074 */ sb     $v0, 0x0($t8)
/* 0078 */ lw     $t9, 0x2C($sp)
/* 007C */ addiu  $a1, $zero, 0x28
/* 0080 */ lbu    $t0, 0x1A($t9)
/* 0084 */ sll    $t1, $t0, 8
/* 0088 */ sh     $t1, 0x0($a0)
/* 008C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ addiu  $sp, $sp, 0x28
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 1
glabel CClightfoot_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x38
/* 00BC */ sw     $s0, 0x18($sp)
/* 00C0 */ or     $s0, $a0, $zero
/* 00C4 */ sw     $ra, 0x24($sp)
/* 00C8 */ sw     $gp, 0x20($sp)
/* 00CC */ sw     $s1, 0x1C($sp)
/* 00D0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00D4 */ lw     $s1, 0xB8($s0)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lbu    $t6, 0x0($s1)
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ bnel   $t6, $zero, .L1E4
/* 00EC */ lw     $ra, 0x24($sp)
/* 00F0 */ lwc1   $f4, 0xC($v0)
/* 00F4 */ addiu  $t7, $zero, 0x1
/* 00F8 */ addiu  $a1, $s1, 0x4
/* 00FC */ swc1   $f4, 0x8($s1)
/* 0100 */ lwc1   $f6, 0x10($v0)
/* 0104 */ or     $a0, $s0, $zero
/* 0108 */ addiu  $a2, $zero, 0x0
/* 010C */ swc1   $f6, 0xC($s1)
/* 0110 */ lwc1   $f8, 0x14($v0)
/* 0114 */ sb     $t7, 0x4($s1)
/* 0118 */ swc1   $f8, 0x10($s1)
/* 011C */ lw     $t9, GOT_objLookUpdate($gp)
/* 0120 */ sw     $a1, 0x2C($sp)
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ lw     $a1, 0x2C($sp)
/* 0134 */ or     $a0, $s0, $zero
/* 0138 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lh     $t8, 0xA0($s0)
/* 0148 */ addiu  $at, $zero, 0xA
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ beq    $t8, $at, .L170
/* 0154 */ or     $a0, $s0, $zero
/* 0158 */ lw     $t9, GOT_objSetAnim($gp)
/* 015C */ addiu  $a1, $zero, 0xA
/* 0160 */ addiu  $a2, $zero, 0x0
/* 0164 */ jalr   $t9
/* 0168 */ or     $a3, $zero, $zero
/* 016C */ lw     $gp, 0x20($sp)
.L170:
/* 0170 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0174 */ lw     $a2, GOT_D_8008C958($gp)
/* 0178 */ lui    $a1, 0x3BA3
/* 017C */ ori    $a1, $a1, 0xD70A
/* 0180 */ or     $a0, $s0, $zero
/* 0184 */ or     $a3, $zero, $zero
/* 0188 */ jalr   $t9
/* 018C */ lw     $a2, 0x0($a2)
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ addiu  $a0, $zero, 0x3C3
/* 0198 */ lw     $t9, GOT_bitTableGet($gp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ beqz   $v0, .L1E0
/* 01A8 */ lw     $gp, 0x20($sp)
/* 01AC */ lbu    $t9, 0xAF($s0)
/* 01B0 */ andi   $t1, $t9, 0xFFF7
/* 01B4 */ andi   $t2, $t1, 0x1
/* 01B8 */ beqz   $t2, .L1E0
/* 01BC */ sb     $t1, 0xAF($s0)
/* 01C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01C4 */ addiu  $a0, $zero, 0x3B0
/* 01C8 */ addiu  $a1, $zero, 0x1
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ addiu  $t3, $zero, 0x1
/* 01DC */ sb     $t3, 0x0($s1)
.L1E0:
/* 01E0 */ lw     $ra, 0x24($sp)
.L1E4:
/* 01E4 */ lw     $s0, 0x18($sp)
/* 01E8 */ lw     $s1, 0x1C($sp)
/* 01EC */ jr     $ra
/* 01F0 */ addiu  $sp, $sp, 0x38

# export 2
glabel CClightfoot_update
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 3
glabel CClightfoot_print
/* 0200 */ lui    $gp, 0x0
/* 0204 */ ori    $gp, $gp, 0x0
/* 0208 */ nop
/* 020C */ addiu  $sp, $sp, -0x28
/* 0210 */ sw     $ra, 0x24($sp)
/* 0214 */ sw     $gp, 0x20($sp)
/* 0218 */ lb     $t6, 0x3F($sp)
/* 021C */ lw     $t7, 0x38($sp)
/* 0220 */ lui    $at, 0x3F80
/* 0224 */ beql   $t6, $zero, .L248
/* 0228 */ lw     $ra, 0x24($sp)
/* 022C */ lw     $t9, GOT_objDrawModel($gp)
/* 0230 */ mtc1   $at, $f18
/* 0234 */ sw     $t7, 0x10($sp)
/* 0238 */ jalr   $t9
/* 023C */ swc1   $f18, 0x14($sp)
/* 0240 */ lw     $gp, 0x20($sp)
/* 0244 */ lw     $ra, 0x24($sp)
.L248:
/* 0248 */ addiu  $sp, $sp, 0x28
/* 024C */ jr     $ra
/* 0250 */ nop

# export 4
glabel CClightfoot_free
/* 0254 */ lui    $gp, 0x0
/* 0258 */ ori    $gp, $gp, 0x0
/* 025C */ nop
/* 0260 */ addiu  $sp, $sp, -0x20
/* 0264 */ sw     $ra, 0x1C($sp)
/* 0268 */ sw     $gp, 0x18($sp)
/* 026C */ sw     $a1, 0x24($sp)
/* 0270 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0274 */ addiu  $a1, $zero, 0x28
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ lw     $ra, 0x1C($sp)
/* 0288 */ addiu  $sp, $sp, 0x20
/* 028C */ jr     $ra
/* 0290 */ nop

# export 5
glabel CClightfoot_getModelFlags
/* 0294 */ sw     $a0, 0x0($sp)
/* 0298 */ or     $v0, $zero, $zero
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 6
glabel CClightfoot_getStateSize
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ sw     $a1, 0x4($sp)
/* 02AC */ addiu  $v0, $zero, 0x28
/* 02B0 */ jr     $ra
/* 02B4 */ nop

# When spoken to, stops the sequence and sets bits 0x3B0 and 0x1D7.
glabel CClightfoot_seqCallback
/* 02B8 */ lui    $gp, 0x0
/* 02BC */ ori    $gp, $gp, 0x0
/* 02C0 */ nop
/* 02C4 */ addiu  $sp, $sp, -0x28
/* 02C8 */ sw     $ra, 0x1C($sp)
/* 02CC */ sw     $gp, 0x18($sp)
/* 02D0 */ sw     $a1, 0x2C($sp)
/* 02D4 */ lw     $t6, 0xB8($a0)
/* 02D8 */ sw     $t6, 0x24($sp)
/* 02DC */ lbu    $v0, 0xAF($a0)
/* 02E0 */ andi   $t7, $v0, 0x1
/* 02E4 */ beqz   $t7, .L34C
/* 02E8 */ andi   $t2, $v0, 0xFFFE
/* 02EC */ lw     $t8, GOT_gDLL_animseq($gp)
/* 02F0 */ lb     $a0, 0x63($a2)
/* 02F4 */ lw     $t8, 0x0($t8)
/* 02F8 */ lw     $t9, 0x0($t8)
/* 02FC */ lw     $t9, 0x4C($t9)  # gDLL_animseq[18]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x18($sp)
/* 030C */ addiu  $a0, $zero, 0x3B0
/* 0310 */ addiu  $a1, $zero, 0x1
/* 0314 */ lw     $t9, GOT_bitTableSet($gp)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x18($sp)
/* 0324 */ addiu  $a0, $zero, 0x1D7
/* 0328 */ addiu  $a1, $zero, 0x1
/* 032C */ lw     $t9, GOT_bitTableSet($gp)
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $t1, 0x24($sp)
/* 033C */ lw     $gp, 0x18($sp)
/* 0340 */ addiu  $t0, $zero, 0x1
/* 0344 */ b      .L350
/* 0348 */ sb     $t0, 0x0($t1)
.L34C:
/* 034C */ sb     $t2, 0xAF($a0)
.L350:
/* 0350 */ or     $v0, $zero, $zero
/* 0354 */ lw     $ra, 0x1C($sp)
/* 0358 */ addiu  $sp, $sp, 0x28
/* 035C */ jr     $ra
/* 0360 */ nop
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop
