# DLL 71 (id 0x47): menu_71 ("CONTINUE" / "TO WARLOCK")
# text 0x370, rodata 0x20, data 0x0, bss 0x10
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   menu_71_ctor
dll_dtor   menu_71_dtor
dll_export menu71EmptyUpdate  # 0
dll_export menu71EmptyExport1  # 1
dll_export menu71Draw  # 2
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import D_8008C8B4, 0x14
got_import dllMissingImport_321, 0x18
got_import objSendMessageToAll, 0x1C
got_import menuRequest, 0x20
got_import mapWarp, 0x24
got_import fontSetWindowCoords, 0x28
got_import fontSetWindowBoxColour, 0x2C
got_import fontClearWindow, 0x30
got_import fontDrawWindow, 0x34
dll_gp_relocs
    .word menu_71_ctor
    .word menu71Draw
dll_data_relocs
dll_got_end

dll_text

glabel menu_71_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ sw     $zero, %lo(bss_0)($at)
/* 0018 */ lw     $at, GOT_bss($gp)
/* 001C */ sw     $zero, %lo(bss_4)($at)
/* 0020 */ jr     $ra
/* 0024 */ nop

glabel menu_71_dtor
/* 0028 */ sw     $a0, 0x0($sp)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 0, called per frame: returns 0; the draw function does the work
# export 0
glabel menu71EmptyUpdate
/* 0034 */ or     $v0, $zero, $zero
/* 0038 */ jr     $ra
/* 003C */ nop

# does nothing
# export 1
glabel menu71EmptyExport1
/* 0040 */ jr     $ra
/* 0044 */ nop

# Draws CONTINUE, SWAP and TO WARLOCK and does what is chosen.
# export 2
glabel menu71Draw
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x30
/* 0058 */ sw     $ra, 0x24($sp)
/* 005C */ sw     $gp, 0x20($sp)
/* 0060 */ sw     $a0, 0x30($sp)
/* 0064 */ sw     $a1, 0x34($sp)
/* 0068 */ sw     $a2, 0x38($sp)
/* 006C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0070 */ lw     $t6, 0x0($t6)
/* 0074 */ lw     $t7, 0x0($t6)
/* 0078 */ lw     $t9, 0x74($t7)  # gDLL_gameplay[28]
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x20($sp)
/* 0088 */ sw     $v0, 0x28($sp)
/* 008C */ lw     $t8, GOT_dllMissingImport_321($gp)
/* 0090 */ lw     $at, GOT_D_8008C8B4($gp)
/* 0094 */ lw     $a0, GOT_bss($gp)
/* 0098 */ lw     $t8, 0x0($t8)
/* 009C */ sb     $zero, 0x0($at)
/* 00A0 */ lw     $a0, %lo(bss_4)($a0)
/* 00A4 */ lw     $t0, 0x0($t8)
/* 00A8 */ lw     $t9, 0x20($t0)  # dllMissingImport[7]
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ addiu  $a0, $zero, 0x3C
/* 00BC */ lw     $t1, GOT_dllMissingImport_321($gp)
/* 00C0 */ lw     $t1, 0x0($t1)
/* 00C4 */ lw     $t2, 0x0($t1)
/* 00C8 */ lw     $t9, 0x4($t2)  # dllMissingImport[0]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x20($sp)
/* 00D8 */ or     $a0, $zero, $zero
/* 00DC */ addiu  $a2, $zero, 0x14
/* 00E0 */ lw     $t3, GOT_dllMissingImport_321($gp)
/* 00E4 */ lw     $a1, GOT_ro($gp)
/* 00E8 */ lw     $a3, GOT_bss($gp)
/* 00EC */ lw     $t3, 0x0($t3)
/* 00F0 */ addiu  $a1, $a1, %lo(ro_0)
/* 00F4 */ lw     $a3, %lo(bss_0)($a3)
/* 00F8 */ lw     $t4, 0x0($t3)
/* 00FC */ lw     $t9, 0xC($t4)  # dllMissingImport[2]
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ addiu  $a0, $zero, 0x1
/* 0110 */ addiu  $a2, $zero, 0x14
/* 0114 */ lw     $t5, GOT_dllMissingImport_321($gp)
/* 0118 */ lw     $a1, GOT_ro($gp)
/* 011C */ lw     $a3, GOT_bss($gp)
/* 0120 */ lw     $t5, 0x0($t5)
/* 0124 */ addiu  $a1, $a1, %lo(ro_C)
/* 0128 */ lw     $a3, %lo(bss_0)($a3)
/* 012C */ lw     $t6, 0x0($t5)
/* 0130 */ lw     $t9, 0xC($t6)  # dllMissingImport[2]
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ addiu  $a0, $zero, 0x2
/* 0144 */ addiu  $a2, $zero, 0x14
/* 0148 */ lw     $t7, GOT_dllMissingImport_321($gp)
/* 014C */ lw     $a1, GOT_ro($gp)
/* 0150 */ lw     $a3, GOT_bss($gp)
/* 0154 */ lw     $t7, 0x0($t7)
/* 0158 */ addiu  $a1, $a1, %lo(ro_14)
/* 015C */ lw     $a3, %lo(bss_0)($a3)
/* 0160 */ lw     $t8, 0x0($t7)
/* 0164 */ lw     $t9, 0xC($t8)  # dllMissingImport[2]
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x20($sp)
/* 0174 */ or     $a0, $zero, $zero
/* 0178 */ lw     $t0, GOT_dllMissingImport_321($gp)
/* 017C */ lw     $t0, 0x0($t0)
/* 0180 */ lw     $t1, 0x0($t0)
/* 0184 */ lw     $t9, 0x14($t1)  # dllMissingImport[4]
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ lw     $t2, GOT_dllMissingImport_321($gp)
/* 0198 */ lw     $a0, GOT_bss($gp)
/* 019C */ lw     $t2, 0x0($t2)
/* 01A0 */ addiu  $a0, $a0, %lo(bss_0)
/* 01A4 */ lw     $t3, 0x0($t2)
/* 01A8 */ lw     $t9, 0x18($t3)  # dllMissingImport[5]
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ beqz   $v0, .L1DC
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ addiu  $v1, $zero, 0x1
/* 01C0 */ beq    $v0, $v1, .L214
/* 01C4 */ addiu  $at, $zero, 0x2
/* 01C8 */ beq    $v0, $at, .L288
/* 01CC */ lw     $t7, 0x28($sp)
/* 01D0 */ lw     $at, GOT_D_8008C8B4($gp)
/* 01D4 */ b      .L2B4
/* 01D8 */ sb     $v1, 0x0($at)
.L1DC:
/* 01DC */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 01E0 */ addiu  $a0, $zero, 0x10
/* 01E4 */ addiu  $a1, $zero, 0x4
/* 01E8 */ or     $a2, $zero, $zero
/* 01EC */ or     $a3, $zero, $zero
/* 01F0 */ jalr   $t9
/* 01F4 */ sw     $zero, 0x10($sp)
/* 01F8 */ lw     $gp, 0x20($sp)
/* 01FC */ addiu  $a0, $zero, 0x1
/* 0200 */ lw     $t9, GOT_menuRequest($gp)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ b      .L2B4
/* 0210 */ lw     $gp, 0x20($sp)
.L214:
/* 0214 */ lw     $v0, 0x28($sp)
/* 0218 */ addiu  $a2, $zero, 0xF
/* 021C */ bnez   $v0, .L22C
/* 0220 */ nop
/* 0224 */ b      .L22C
/* 0228 */ addiu  $a2, $zero, 0xE
.L22C:
/* 022C */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0230 */ sw     $a2, 0x2C($sp)
/* 0234 */ subu   $a0, $v1, $v0
/* 0238 */ lw     $t5, 0x0($t5)
/* 023C */ andi   $t4, $a0, 0xFF
/* 0240 */ or     $a0, $t4, $zero
/* 0244 */ lw     $t6, 0x0($t5)
/* 0248 */ lw     $t9, 0x78($t6)  # gDLL_gameplay[29]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x20($sp)
/* 0258 */ lw     $a0, 0x2C($sp)
/* 025C */ addiu  $a1, $zero, 0x1
/* 0260 */ lw     $t9, GOT_mapWarp($gp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x20($sp)
/* 0270 */ addiu  $a0, $zero, 0x1
/* 0274 */ lw     $t9, GOT_menuRequest($gp)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ b      .L2B4
/* 0284 */ lw     $gp, 0x20($sp)
.L288:
/* 0288 */ bnez   $t7, .L298
/* 028C */ sll    $a1, $v1, 24
/* 0290 */ b      .L29C
/* 0294 */ addiu  $a2, $zero, 0x5
.L298:
/* 0298 */ addiu  $a2, $zero, 0x6
.L29C:
/* 029C */ lw     $t9, GOT_mapWarp($gp)
/* 02A0 */ sra    $t8, $a1, 24
/* 02A4 */ or     $a1, $t8, $zero
/* 02A8 */ jalr   $t9
/* 02AC */ or     $a0, $a2, $zero
/* 02B0 */ lw     $gp, 0x20($sp)
.L2B4:
/* 02B4 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 02B8 */ addiu  $t0, $zero, 0x8C
/* 02BC */ sw     $t0, 0x10($sp)
/* 02C0 */ addiu  $a0, $zero, 0x3
/* 02C4 */ addiu  $a1, $zero, 0x64
/* 02C8 */ addiu  $a2, $zero, 0x19
/* 02CC */ jalr   $t9
/* 02D0 */ addiu  $a3, $zero, 0xDC
/* 02D4 */ lw     $gp, 0x20($sp)
/* 02D8 */ addiu  $t1, $zero, 0x80
/* 02DC */ sw     $t1, 0x10($sp)
/* 02E0 */ lw     $t9, GOT_fontSetWindowBoxColour($gp)
/* 02E4 */ addiu  $a0, $zero, 0x3
/* 02E8 */ or     $a1, $zero, $zero
/* 02EC */ or     $a2, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ or     $a3, $zero, $zero
/* 02F8 */ lw     $gp, 0x20($sp)
/* 02FC */ addiu  $a0, $zero, 0x3
/* 0300 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ lw     $a0, 0x30($sp)
/* 0314 */ or     $a1, $zero, $zero
/* 0318 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 031C */ or     $a2, $zero, $zero
/* 0320 */ addiu  $a3, $zero, 0x3
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x20($sp)
/* 0330 */ lw     $a0, 0x30($sp)
/* 0334 */ or     $a1, $zero, $zero
/* 0338 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 033C */ or     $a2, $zero, $zero
/* 0340 */ addiu  $a3, $zero, 0x1
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x20($sp)
/* 0350 */ addiu  $t2, $zero, 0x1
/* 0354 */ lw     $ra, 0x24($sp)
/* 0358 */ lw     $at, GOT_bss($gp)
/* 035C */ sw     $t2, %lo(bss_4)($at)
/* 0360 */ jr     $ra
/* 0364 */ addiu  $sp, $sp, 0x30
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .asciz "CONTINUE"
    .balign 4
ro_C:
    .asciz "SWAP"
    .balign 4
ro_14:
    .asciz "TO WARLOCK"
    .balign 4

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
