# DLL 637 (id 0x81AC): VFP_SpellPlace (objects: VFP_SpellPlace)
# text 0x3C0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_SpellPlace_ctor
dll_dtor   VFP_SpellPlace_dtor
dll_export VFP_SpellPlace_setup  # 0
dll_export VFP_SpellPlace_control  # 1
dll_export VFP_SpellPlace_update  # 2
dll_export VFP_SpellPlace_print  # 3
dll_export VFP_SpellPlace_free  # 4
dll_export VFP_SpellPlace_getModelFlags  # 5
dll_export VFP_SpellPlace_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistance, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_hud, 0x20
got_import bitTableSet, 0x24
dll_gp_relocs
    .word VFP_SpellPlace_setup
    .word VFP_SpellPlace_control
    .word VFP_SpellPlace_checkItemAct1
    .word VFP_SpellPlace_checkItemAct2
dll_data_relocs
dll_got_end

dll_text

glabel VFP_SpellPlace_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_SpellPlace_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_SpellPlace_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $v1, 0xB8($a2)
/* 0040 */ lh     $t6, 0x1E($a1)
/* 0044 */ sh     $t6, 0x0($v1)
/* 0048 */ lh     $t7, 0x20($a1)
/* 004C */ sh     $t7, 0x2($v1)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ lh     $a0, 0x2($v1)
/* 0058 */ sw     $a2, 0x28($sp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $v1, 0x24($sp)
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lw     $v1, 0x24($sp)
/* 006C */ bnez   $v0, .L98
/* 0070 */ lw     $a2, 0x28($sp)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ lh     $a0, 0x0($v1)
/* 007C */ sw     $a2, 0x28($sp)
/* 0080 */ jalr   $t9
/* 0084 */ sw     $v1, 0x24($sp)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $v1, 0x24($sp)
/* 0090 */ beqz   $v0, .LA4
/* 0094 */ lw     $a2, 0x28($sp)
.L98:
/* 0098 */ addiu  $t8, $zero, 0x1
/* 009C */ b      .LB0
/* 00A0 */ sb     $t8, 0x4($v1)
.LA4:
/* 00A4 */ lbu    $t9, 0xAF($a2)
/* 00A8 */ ori    $t0, $t9, 0x8
/* 00AC */ sb     $t0, 0xAF($a2)
.LB0:
/* 00B0 */ lhu    $t1, 0xB0($a2)
/* 00B4 */ ori    $t2, $t1, 0x6000
/* 00B8 */ sh     $t2, 0xB0($a2)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ jr     $ra
/* 00C4 */ addiu  $sp, $sp, 0x28

# export 1
glabel VFP_SpellPlace_control
/* 00C8 */ lui    $gp, 0x0
/* 00CC */ ori    $gp, $gp, 0x0
/* 00D0 */ nop
/* 00D4 */ addiu  $sp, $sp, -0x20
/* 00D8 */ sw     $ra, 0x1C($sp)
/* 00DC */ sw     $gp, 0x18($sp)
/* 00E0 */ sw     $a0, 0x20($sp)
/* 00E4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ beqz   $v0, .L19C
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ lw     $t9, GOT_vec3fDistance($gp)
/* 00FC */ lw     $a0, 0x20($sp)
/* 0100 */ addiu  $a1, $v0, 0x18
/* 0104 */ jalr   $t9
/* 0108 */ addiu  $a0, $a0, 0x18
/* 010C */ lui    $at, 0x42C8
/* 0110 */ mtc1   $at, $f4
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ c.lt.s $f4, $f0
/* 011C */ nop
/* 0120 */ bc1tl  .L1A0
/* 0124 */ lw     $ra, 0x1C($sp)
/* 0128 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 012C */ lw     $t6, 0x20($sp)
/* 0130 */ lw     $t7, 0x0($t7)
/* 0134 */ lb     $a0, 0xAC($t6)
/* 0138 */ lw     $t8, 0x0($t7)
/* 013C */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ addiu  $at, $zero, 0x1
/* 014C */ beq    $v0, $at, .L168
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ addiu  $at, $zero, 0x2
/* 0158 */ beq    $v0, $at, .L184
/* 015C */ nop
/* 0160 */ b      .L1A0
/* 0164 */ lw     $ra, 0x1C($sp)
.L168:
/* 0168 */ lw     $t9, GOT_text($gp)
/* 016C */ lw     $a0, 0x20($sp)
/* 0170 */ addiu  $t9, $t9, %lo(VFP_SpellPlace_checkItemAct1)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ b      .L19C
/* 0180 */ lw     $gp, 0x18($sp)
.L184:
/* 0184 */ lw     $t9, GOT_text($gp)
/* 0188 */ lw     $a0, 0x20($sp)
/* 018C */ addiu  $t9, $t9, %lo(VFP_SpellPlace_checkItemAct2)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
.L19C:
/* 019C */ lw     $ra, 0x1C($sp)
.L1A0:
/* 01A0 */ addiu  $sp, $sp, 0x20
/* 01A4 */ jr     $ra
/* 01A8 */ nop

# export 2
glabel VFP_SpellPlace_update
/* 01AC */ sw     $a0, 0x0($sp)
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# export 3
glabel VFP_SpellPlace_print
/* 01B8 */ sw     $a0, 0x0($sp)
/* 01BC */ sw     $a1, 0x4($sp)
/* 01C0 */ sw     $a2, 0x8($sp)
/* 01C4 */ sw     $a3, 0xC($sp)
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 4
glabel VFP_SpellPlace_free
/* 01D0 */ sw     $a0, 0x0($sp)
/* 01D4 */ sw     $a1, 0x4($sp)
/* 01D8 */ jr     $ra
/* 01DC */ nop

# export 5
glabel VFP_SpellPlace_getModelFlags
/* 01E0 */ sw     $a0, 0x0($sp)
/* 01E4 */ or     $v0, $zero, $zero
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 6
glabel VFP_SpellPlace_getStateSize
/* 01F0 */ sw     $a0, 0x0($sp)
/* 01F4 */ sw     $a1, 0x4($sp)
/* 01F8 */ addiu  $v0, $zero, 0x6
/* 01FC */ jr     $ra
/* 0200 */ nop

# act 1: item 0x123 used here sets its bit
glabel VFP_SpellPlace_checkItemAct1
/* 0204 */ lui    $gp, 0x0
/* 0208 */ ori    $gp, $gp, 0x0
/* 020C */ nop
/* 0210 */ addiu  $sp, $sp, -0x30
/* 0214 */ sw     $s1, 0x1C($sp)
/* 0218 */ or     $s1, $a0, $zero
/* 021C */ sw     $ra, 0x24($sp)
/* 0220 */ sw     $gp, 0x20($sp)
/* 0224 */ sw     $s0, 0x18($sp)
/* 0228 */ lw     $t9, GOT_bitTableGet($gp)
/* 022C */ lw     $s0, 0xB8($s1)
/* 0230 */ jalr   $t9
/* 0234 */ lh     $a0, 0x2($s0)
/* 0238 */ lw     $gp, 0x20($sp)
/* 023C */ lh     $a0, 0x0($s0)
/* 0240 */ sh     $v0, 0x2A($sp)
/* 0244 */ lw     $t9, GOT_bitTableGet($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ sll    $t7, $v0, 16
/* 0254 */ sra    $t8, $t7, 16
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ bnez   $t8, .L2CC
/* 0260 */ lh     $v1, 0x2A($sp)
/* 0264 */ beql   $v1, $zero, .L2D0
/* 0268 */ lw     $ra, 0x24($sp)
/* 026C */ lbu    $t9, 0xAF($s1)
/* 0270 */ andi   $t0, $t9, 0xFFF7
/* 0274 */ beqz   $v1, .L2CC
/* 0278 */ sb     $t0, 0xAF($s1)
/* 027C */ lw     $t1, GOT_gDLL_hud($gp)
/* 0280 */ addiu  $a0, $zero, 0x123
/* 0284 */ lw     $t1, 0x0($t1)
/* 0288 */ lw     $t2, 0x0($t1)
/* 028C */ lw     $t9, 0x20($t2)  # gDLL_hud[7]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ beqz   $v0, .L2CC
/* 029C */ lw     $gp, 0x20($sp)
/* 02A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A4 */ lh     $a0, 0x0($s0)
/* 02A8 */ addiu  $a1, $zero, 0x1
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ addiu  $t3, $zero, 0x1
/* 02BC */ sb     $t3, 0x4($s0)
/* 02C0 */ lbu    $t4, 0xAF($s1)
/* 02C4 */ ori    $t5, $t4, 0x8
/* 02C8 */ sb     $t5, 0xAF($s1)
.L2CC:
/* 02CC */ lw     $ra, 0x24($sp)
.L2D0:
/* 02D0 */ lw     $s0, 0x18($sp)
/* 02D4 */ lw     $s1, 0x1C($sp)
/* 02D8 */ jr     $ra
/* 02DC */ addiu  $sp, $sp, 0x30

# act 2: item 0x83B used here sets its bit
glabel VFP_SpellPlace_checkItemAct2
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ addiu  $sp, $sp, -0x30
/* 02F0 */ sw     $s1, 0x1C($sp)
/* 02F4 */ or     $s1, $a0, $zero
/* 02F8 */ sw     $ra, 0x24($sp)
/* 02FC */ sw     $gp, 0x20($sp)
/* 0300 */ sw     $s0, 0x18($sp)
/* 0304 */ lw     $t9, GOT_bitTableGet($gp)
/* 0308 */ lw     $s0, 0xB8($s1)
/* 030C */ jalr   $t9
/* 0310 */ lh     $a0, 0x2($s0)
/* 0314 */ lw     $gp, 0x20($sp)
/* 0318 */ lh     $a0, 0x0($s0)
/* 031C */ sh     $v0, 0x2A($sp)
/* 0320 */ lw     $t9, GOT_bitTableGet($gp)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ sll    $t7, $v0, 16
/* 0330 */ sra    $t8, $t7, 16
/* 0334 */ lw     $gp, 0x20($sp)
/* 0338 */ bnez   $t8, .L3A8
/* 033C */ lh     $v1, 0x2A($sp)
/* 0340 */ beql   $v1, $zero, .L3AC
/* 0344 */ lw     $ra, 0x24($sp)
/* 0348 */ lbu    $t9, 0xAF($s1)
/* 034C */ andi   $t0, $t9, 0xFFF7
/* 0350 */ beqz   $v1, .L3A8
/* 0354 */ sb     $t0, 0xAF($s1)
/* 0358 */ lw     $t1, GOT_gDLL_hud($gp)
/* 035C */ addiu  $a0, $zero, 0x83B
/* 0360 */ lw     $t1, 0x0($t1)
/* 0364 */ lw     $t2, 0x0($t1)
/* 0368 */ lw     $t9, 0x20($t2)  # gDLL_hud[7]
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ beqz   $v0, .L3A8
/* 0378 */ lw     $gp, 0x20($sp)
/* 037C */ lw     $t9, GOT_bitTableSet($gp)
/* 0380 */ lh     $a0, 0x0($s0)
/* 0384 */ addiu  $a1, $zero, 0x1
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x20($sp)
/* 0394 */ addiu  $t3, $zero, 0x1
/* 0398 */ sb     $t3, 0x4($s0)
/* 039C */ lbu    $t4, 0xAF($s1)
/* 03A0 */ ori    $t5, $t4, 0x8
/* 03A4 */ sb     $t5, 0xAF($s1)
.L3A8:
/* 03A8 */ lw     $ra, 0x24($sp)
.L3AC:
/* 03AC */ lw     $s0, 0x18($sp)
/* 03B0 */ lw     $s1, 0x1C($sp)
/* 03B4 */ jr     $ra
/* 03B8 */ addiu  $sp, $sp, 0x30
/* 03BC */ nop
