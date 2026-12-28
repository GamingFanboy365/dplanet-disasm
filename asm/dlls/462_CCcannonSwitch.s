# DLL 462 (id 0x80FD): CCcannonSwitch (objects: CCcannonSwitch)
# text 0x370, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCcannonSwitch_ctor
dll_dtor   CCcannonSwitch_dtor
dll_export CCcannonSwitch_setup  # 0
dll_export CCcannonSwitch_control  # 1
dll_export CCcannonSwitch_update  # 2
dll_export CCcannonSwitch_print  # 3
dll_export CCcannonSwitch_free  # 4
dll_export CCcannonSwitch_getModelFlags  # 5
dll_export CCcannonSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import func_80014670, 0x10
got_import func_800147EC, 0x14
got_import gDLL_gameplay, 0x18
got_import func_80032538, 0x1C
got_import gDLL_animseq, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word CCcannonSwitch_setup
    .word CCcannonSwitch_control
    .word CCcannonSwitch_print
dll_data_relocs
dll_got_end

dll_text

glabel CCcannonSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCcannonSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCcannonSwitch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t6, 0xB8($a2)
/* 0044 */ addiu  $a0, $zero, 0x22
/* 0048 */ or     $a1, $zero, $zero
/* 004C */ sw     $t6, 0x24($sp)
/* 0050 */ lbu    $t7, 0x1A($a3)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x0($a2)
/* 005C */ lw     $t9, GOT_func_80014670($gp)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ addiu  $a0, $zero, 0x621
/* 0074 */ or     $a1, $zero, $zero
/* 0078 */ lw     $t9, GOT_func_80014670($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ addiu  $a0, $zero, 0x61F
/* 008C */ lw     $t9, GOT_func_800147EC($gp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ beqz   $v0, .LAC
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $t0, 0x24($sp)
/* 00A4 */ addiu  $t9, $zero, 0x4
/* 00A8 */ sb     $t9, 0x0($t0)
.LAC:
/* 00AC */ lw     $v0, 0x28($sp)
/* 00B0 */ lbu    $t1, 0xAF($v0)
/* 00B4 */ ori    $t2, $t1, 0x8
/* 00B8 */ sb     $t2, 0xAF($v0)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ jr     $ra
/* 00C4 */ addiu  $sp, $sp, 0x28

# export 1
glabel CCcannonSwitch_control
/* 00C8 */ lui    $gp, 0x0
/* 00CC */ ori    $gp, $gp, 0x0
/* 00D0 */ nop
/* 00D4 */ addiu  $sp, $sp, -0x28
/* 00D8 */ sw     $s0, 0x14($sp)
/* 00DC */ or     $s0, $a0, $zero
/* 00E0 */ sw     $ra, 0x1C($sp)
/* 00E4 */ sw     $gp, 0x18($sp)
/* 00E8 */ lw     $t6, 0xB8($s0)
/* 00EC */ sw     $t6, 0x24($sp)
/* 00F0 */ lbu    $t8, 0x0($t6)
/* 00F4 */ sltiu  $at, $t8, 0x5
/* 00F8 */ beql   $at, $zero, .L2C4
/* 00FC */ lw     $ra, 0x1C($sp)
/* 0100 */ lw     $at, GOT_ro($gp)
/* 0104 */ sll    $t8, $t8, 2
/* 0108 */ addu   $at, $at, $t8
/* 010C */ lw     $t8, %lo(jtbl_14)($at)
/* 0110 */ addu   $t8, $t8, $gp
/* 0114 */ jr     $t8
/* 0118 */ nop
.L11C:
/* 011C */ lw     $t9, GOT_func_800147EC($gp)
/* 0120 */ addiu  $a0, $zero, 0x22
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ beqz   $v0, .L2C0
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0138 */ lb     $a0, 0xAC($s0)
/* 013C */ addiu  $a1, $zero, 0x11
/* 0140 */ lw     $t9, 0x0($t9)
/* 0144 */ or     $a2, $zero, $zero
/* 0148 */ lw     $t0, 0x0($t9)
/* 014C */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $t2, 0x24($sp)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ addiu  $t1, $zero, 0x1
/* 0164 */ b      .L2C0
/* 0168 */ sb     $t1, 0x0($t2)
.L16C:
/* 016C */ lw     $t9, GOT_func_800147EC($gp)
/* 0170 */ addiu  $a0, $zero, 0x621
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ beqz   $v0, .L2C0
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ lw     $t9, GOT_func_80014670($gp)
/* 0188 */ addiu  $a0, $zero, 0x61E
/* 018C */ addiu  $a1, $zero, 0x1
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ addiu  $a0, $zero, 0x622
/* 01A0 */ or     $a1, $zero, $zero
/* 01A4 */ lw     $t9, GOT_func_80014670($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x18($sp)
/* 01B4 */ addiu  $a0, $zero, 0x623
/* 01B8 */ or     $a1, $zero, $zero
/* 01BC */ lw     $t9, GOT_func_80014670($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ lb     $a0, 0xAC($s0)
/* 01D0 */ addiu  $a1, $zero, 0x11
/* 01D4 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 01D8 */ addiu  $a2, $zero, 0x1
/* 01DC */ lw     $t3, 0x0($t3)
/* 01E0 */ lw     $t4, 0x0($t3)
/* 01E4 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $t6, 0x24($sp)
/* 01F4 */ lw     $gp, 0x18($sp)
/* 01F8 */ addiu  $t5, $zero, 0x2
/* 01FC */ b      .L2C0
/* 0200 */ sb     $t5, 0x0($t6)
.L204:
/* 0204 */ lw     $t9, GOT_func_800147EC($gp)
/* 0208 */ addiu  $a0, $zero, 0x622
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ beqz   $v0, .L2C0
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ lw     $t9, GOT_func_800147EC($gp)
/* 0220 */ addiu  $a0, $zero, 0x623
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ beqz   $v0, .L2C0
/* 0230 */ lw     $gp, 0x18($sp)
/* 0234 */ lbu    $t7, 0xAF($s0)
/* 0238 */ addiu  $t0, $zero, 0x3
/* 023C */ andi   $t8, $t7, 0xFFF7
/* 0240 */ sb     $t8, 0xAF($s0)
/* 0244 */ lw     $t1, 0x24($sp)
/* 0248 */ b      .L2C0
/* 024C */ sb     $t0, 0x0($t1)
.L250:
/* 0250 */ lw     $t9, GOT_func_80032538($gp)
/* 0254 */ or     $a0, $s0, $zero
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ beqz   $v0, .L2C0
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 026C */ or     $a0, $zero, $zero
/* 0270 */ or     $a1, $s0, $zero
/* 0274 */ lw     $t2, 0x0($t2)
/* 0278 */ addiu  $a2, $zero, -0x1
/* 027C */ lw     $t3, 0x0($t2)
/* 0280 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lbu    $t4, 0xAF($s0)
/* 0290 */ lw     $gp, 0x18($sp)
/* 0294 */ addiu  $t6, $zero, 0x4
/* 0298 */ ori    $t5, $t4, 0x8
/* 029C */ sb     $t5, 0xAF($s0)
/* 02A0 */ lw     $t7, 0x24($sp)
/* 02A4 */ addiu  $a0, $zero, 0x61F
/* 02A8 */ addiu  $a1, $zero, 0x1
/* 02AC */ sb     $t6, 0x0($t7)
/* 02B0 */ lw     $t9, GOT_func_80014670($gp)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x18($sp)
.L2C0:
/* 02C0 */ lw     $ra, 0x1C($sp)
.L2C4:
/* 02C4 */ lw     $s0, 0x14($sp)
/* 02C8 */ addiu  $sp, $sp, 0x28
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 2
glabel CCcannonSwitch_update
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 3
glabel CCcannonSwitch_print
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ addiu  $sp, $sp, -0x28
/* 02F0 */ sw     $ra, 0x24($sp)
/* 02F4 */ sw     $gp, 0x20($sp)
/* 02F8 */ lb     $t6, 0x3F($sp)
/* 02FC */ lw     $t7, 0x38($sp)
/* 0300 */ lui    $at, 0x3F80
/* 0304 */ beql   $t6, $zero, .L328
/* 0308 */ lw     $ra, 0x24($sp)
/* 030C */ lw     $t9, GOT_func_80035000($gp)
/* 0310 */ mtc1   $at, $f18
/* 0314 */ sw     $t7, 0x10($sp)
/* 0318 */ jalr   $t9
/* 031C */ swc1   $f18, 0x14($sp)
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $ra, 0x24($sp)
.L328:
/* 0328 */ addiu  $sp, $sp, 0x28
/* 032C */ jr     $ra
/* 0330 */ nop

# export 4
glabel CCcannonSwitch_free
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ sw     $a1, 0x4($sp)
/* 033C */ jr     $ra
/* 0340 */ nop

# export 5
glabel CCcannonSwitch_getModelFlags
/* 0344 */ sw     $a0, 0x0($sp)
/* 0348 */ or     $v0, $zero, $zero
/* 034C */ jr     $ra
/* 0350 */ nop

# export 6
glabel CCcannonSwitch_getStateSize
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ sw     $a1, 0x4($sp)
/* 035C */ addiu  $v0, $zero, 0x1
/* 0360 */ jr     $ra
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .asciz "obj mapno is %d\n"
    .balign 4
jtbl_14:
    .gpword .L11C
    .gpword .L16C
    .gpword .L204
    .gpword .L250
    .gpword .L2C0
    .word 0x00000000
    .word 0x00000000
