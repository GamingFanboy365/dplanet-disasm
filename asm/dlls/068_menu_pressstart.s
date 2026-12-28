# DLL 68 (id 0x44): menu_pressstart (menu 11: text 5 "PRESS START" blinks over screen 2, then menu 13 (level select); nothing asks for it)
# text 0x290, rodata 0x0, data 0xF0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_pressstart_ctor
dll_dtor   menu_pressstart_dtor
dll_export menuPressstartEmptyUpdate  # 0
dll_export menuPressstartEmptyExport1  # 1
dll_export menuPressstartDraw  # 2
dll_header_end

dll_got
got_import gDLL_gametext, 0x10
got_import menuSetFieldC888, 0x14
got_import mmFree, 0x18
got_import D_8008C8B4, 0x1C
got_import D_8008C950, 0x20
got_import gDLL_screen, 0x24
got_import mainDelayPause, 0x28
got_import dllMissingImport_321, 0x2C
got_import menuRequest, 0x30
got_import fontDrawWindow, 0x34
dll_gp_relocs
    .word menu_pressstart_ctor
    .word menu_pressstart_dtor
    .word menuPressstartDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_pressstart_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t6, GOT_gDLL_gametext($gp)
/* 0020 */ addiu  $a0, $zero, 0x5
/* 0024 */ lw     $t6, 0x0($t6)
/* 0028 */ lw     $t7, 0x0($t6)
/* 002C */ lw     $t9, 0x14($t7)  # gDLL_gametext[4]
/* 0030 */ jalr   $t9
/* 0034 */ nop
/* 0038 */ lw     $gp, 0x18($sp)
/* 003C */ addiu  $a0, $zero, 0x2
/* 0040 */ lw     $at, GOT_bss($gp)
/* 0044 */ lw     $t9, GOT_menuSetFieldC888($gp)
/* 0048 */ sw     $v0, %lo(bss_0)($at)
/* 004C */ lw     $at, GOT_bss($gp)
/* 0050 */ sw     $zero, %lo(bss_4)($at)
/* 0054 */ lw     $at, GOT_bss($gp)
/* 0058 */ sw     $zero, %lo(bss_8)($at)
/* 005C */ lw     $at, GOT_bss($gp)
/* 0060 */ sw     $zero, %lo(bss_C)($at)
/* 0064 */ lw     $at, GOT_bss($gp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $zero, %lo(bss_10)($at)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ addiu  $sp, $sp, 0x20
/* 007C */ jr     $ra
/* 0080 */ nop

glabel menu_pressstart_dtor
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x20
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ sw     $a0, 0x20($sp)
/* 00A0 */ lw     $t9, GOT_mmFree($gp)
/* 00A4 */ lw     $a0, GOT_bss($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ lw     $a0, %lo(bss_0)($a0)
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ addiu  $sp, $sp, 0x20
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 0, called per frame: returns 0
# export 0
glabel menuPressstartEmptyUpdate
/* 00C4 */ or     $v0, $zero, $zero
/* 00C8 */ jr     $ra
/* 00CC */ nop

# does nothing
# export 1
glabel menuPressstartEmptyExport1
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# full-screen picture 2 with text 5 through a DLL that is missing, blinking window; then asks for menu 13
# export 2
glabel menuPressstartDraw
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x20
/* 00E8 */ lw     $v0, GOT_bss($gp)
/* 00EC */ sw     $ra, 0x1C($sp)
/* 00F0 */ sw     $gp, 0x18($sp)
/* 00F4 */ sw     $a0, 0x20($sp)
/* 00F8 */ sw     $a1, 0x24($sp)
/* 00FC */ sw     $a2, 0x28($sp)
/* 0100 */ addiu  $v0, $v0, %lo(bss_10)
/* 0104 */ lw     $at, GOT_D_8008C8B4($gp)
/* 0108 */ lw     $t8, GOT_D_8008C950($gp)
/* 010C */ addiu  $t6, $zero, 0x1
/* 0110 */ sb     $t6, 0x0($at)
/* 0114 */ lw     $t7, 0x0($v0)
/* 0118 */ lbu    $t8, 0x0($t8)
/* 011C */ addiu  $t1, $zero, 0x29
/* 0120 */ addu   $t9, $t7, $t8
/* 0124 */ slti   $at, $t9, 0x29
/* 0128 */ bnez   $at, .L134
/* 012C */ sw     $t9, 0x0($v0)
/* 0130 */ sw     $t1, 0x0($v0)
.L134:
/* 0134 */ lw     $t2, GOT_gDLL_screen($gp)
/* 0138 */ addiu  $a0, $zero, 0x2
/* 013C */ lw     $t2, 0x0($t2)
/* 0140 */ lw     $t3, 0x0($t2)
/* 0144 */ lw     $t9, 0x4($t3)  # gDLL_screen[0]
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ addiu  $a0, $zero, 0x14
/* 0158 */ lw     $t9, GOT_mainDelayPause($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ lw     $t4, GOT_dllMissingImport_321($gp)
/* 016C */ lw     $a0, GOT_bss($gp)
/* 0170 */ lw     $t4, 0x0($t4)
/* 0174 */ lw     $a0, %lo(bss_C)($a0)
/* 0178 */ lw     $t5, 0x0($t4)
/* 017C */ lw     $t9, 0x20($t5)  # dllMissingImport[7]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ addiu  $a0, $zero, 0xB4
/* 0190 */ lw     $t6, GOT_dllMissingImport_321($gp)
/* 0194 */ lw     $t6, 0x0($t6)
/* 0198 */ lw     $t7, 0x0($t6)
/* 019C */ lw     $t9, 0x4($t7)  # dllMissingImport[0]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ or     $a0, $zero, $zero
/* 01B0 */ addiu  $a2, $zero, 0x14
/* 01B4 */ lw     $t1, GOT_dllMissingImport_321($gp)
/* 01B8 */ lw     $t8, GOT_bss($gp)
/* 01BC */ lw     $a3, GOT_bss($gp)
/* 01C0 */ lw     $t1, 0x0($t1)
/* 01C4 */ lw     $t8, %lo(bss_0)($t8)
/* 01C8 */ lw     $a3, %lo(bss_4)($a3)
/* 01CC */ lw     $t2, 0x0($t1)
/* 01D0 */ lw     $t0, 0x8($t8)
/* 01D4 */ lw     $t9, 0xC($t2)  # dllMissingImport[2]
/* 01D8 */ lw     $a1, 0x0($t0)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ lw     $t3, GOT_dllMissingImport_321($gp)
/* 01EC */ lw     $a0, GOT_bss($gp)
/* 01F0 */ lw     $t3, 0x0($t3)
/* 01F4 */ addiu  $a0, $a0, %lo(bss_4)
/* 01F8 */ lw     $t4, 0x0($t3)
/* 01FC */ lw     $t9, 0x18($t4)  # dllMissingImport[5]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ bnez   $v0, .L224
/* 020C */ lw     $gp, 0x18($sp)
/* 0210 */ lw     $t9, GOT_menuRequest($gp)
/* 0214 */ addiu  $a0, $zero, 0xD
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x18($sp)
.L224:
/* 0224 */ lw     $v0, GOT_bss($gp)
/* 0228 */ lw     $a0, 0x20($sp)
/* 022C */ lw     $v0, %lo(bss_8)($v0)
/* 0230 */ slti   $at, $v0, 0x15
/* 0234 */ bnez   $at, .L25C
/* 0238 */ nop
/* 023C */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0240 */ or     $a1, $zero, $zero
/* 0244 */ or     $a2, $zero, $zero
/* 0248 */ jalr   $t9
/* 024C */ addiu  $a3, $zero, 0x1
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $v0, GOT_bss($gp)
/* 0258 */ lw     $v0, %lo(bss_8)($v0)
.L25C:
/* 025C */ lw     $t5, GOT_D_8008C950($gp)
/* 0260 */ lw     $at, GOT_bss($gp)
/* 0264 */ addiu  $t8, $zero, 0x1
/* 0268 */ lbu    $t5, 0x0($t5)
/* 026C */ lw     $ra, 0x1C($sp)
/* 0270 */ addu   $t6, $t5, $v0
/* 0274 */ andi   $t7, $t6, 0x3F
/* 0278 */ sw     $t7, %lo(bss_8)($at)
/* 027C */ lw     $at, GOT_bss($gp)
/* 0280 */ sw     $t8, %lo(bss_C)($at)
/* 0284 */ jr     $ra
/* 0288 */ addiu  $sp, $sp, 0x20
/* 028C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0xFFA0FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFC0FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFE0FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0x0000FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0x0020FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0x0040FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFA00000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFC00000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFE00000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00200000
    .word 0x00000000
    .word 0x00000000
    .word 0x00400000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFA00020
    .word 0x00000000
    .word 0x00000000
    .word 0xFFC00020
    .word 0x00000000
    .word 0x00000000
    .word 0xFFE00020
    .word 0x00000000
    .word 0x00000000
    .word 0x00000020
    .word 0x00000000
    .word 0x00000000
    .word 0x00200020
    .word 0x00000000
    .word 0x00000000
    .word 0x00400020
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x10
