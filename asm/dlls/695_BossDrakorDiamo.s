# DLL 695 (id 0x81E6): BossDrakorDiamo (objects: BossDrakorDiamo)
# text 0x290, rodata 0x0, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   BossDrakorDiamo_ctor
dll_dtor   BossDrakorDiamo_dtor
dll_export BossDrakorDiamo_setup  # 0
dll_export BossDrakorDiamo_control  # 1
dll_export BossDrakorDiamo_update  # 2
dll_export BossDrakorDiamo_print  # 3
dll_export BossDrakorDiamo_free  # 4
dll_export BossDrakorDiamo_getModelFlags  # 5
dll_export BossDrakorDiamo_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import D_8008C958, 0x14
got_import dllFree, 0x18
got_func   BossDrakorDiamo_control, 0x1C
dll_gp_relocs
    .word BossDrakorDiamo_setup
    .word BossDrakorDiamo_control
    .word BossDrakorDiamo_free
    .word BossDrakorDiamo_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakorDiamo_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakorDiamo_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakorDiamo_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ lw     $t9, GOT_dllLoad($gp)
/* 0044 */ addiu  $a0, $zero, 0x1036
/* 0048 */ addiu  $a1, $zero, 0x1
/* 004C */ jalr   $t9
/* 0050 */ sw     $a2, 0x20($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ mtc1   $zero, $f4
/* 005C */ lw     $a2, 0x20($sp)
/* 0060 */ lw     $at, GOT_data($gp)
/* 0064 */ lw     $t8, GOT_text($gp)
/* 0068 */ lw     $v1, GOT_data($gp)
/* 006C */ sw     $v0, %lo(data_0)($at)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ addiu  $t8, $t8, %lo(BossDrakorDiamo_seqCallback)
/* 0078 */ addiu  $v1, $v1, %lo(data_4)
/* 007C */ swc1   $f4, %lo(bss_0)($at)
/* 0080 */ lhu    $t6, 0xB0($a2)
/* 0084 */ sw     $t8, 0xBC($a2)
/* 0088 */ sb     $zero, 0x36($a2)
/* 008C */ ori    $t7, $t6, 0x6000
/* 0090 */ sh     $t7, 0xB0($a2)
/* 0094 */ lbu    $t9, 0x0($v1)
/* 0098 */ ori    $t0, $t9, 0x1
/* 009C */ sb     $t0, 0x0($v1)
/* 00A0 */ lw     $ra, 0x1C($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ addiu  $sp, $sp, 0x20

# export 1
glabel BossDrakorDiamo_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ lw     $t6, GOT_data($gp)
/* 00BC */ lbu    $t6, %lo(data_4)($t6)
/* 00C0 */ andi   $t7, $t6, 0x1
/* 00C4 */ beqz   $t7, .LD8
/* 00C8 */ nop
/* 00CC */ lh     $t8, 0x0($a0)
/* 00D0 */ addiu  $t9, $t8, 0x400
/* 00D4 */ sh     $t9, 0x0($a0)
.LD8:
/* 00D8 */ lw     $v0, GOT_bss($gp)
/* 00DC */ lw     $at, GOT_D_8008C958($gp)
/* 00E0 */ mtc1   $zero, $f10
/* 00E4 */ addiu  $v0, $v0, %lo(bss_0)
/* 00E8 */ lwc1   $f4, 0x0($v0)
/* 00EC */ lwc1   $f6, 0x0($at)
/* 00F0 */ lui    $at, 0x4120
/* 00F4 */ sub.s  $f8, $f4, $f6
/* 00F8 */ swc1   $f8, 0x0($v0)
/* 00FC */ lwc1   $f0, 0x0($v0)
/* 0100 */ c.le.s $f0, $f10
/* 0104 */ nop
/* 0108 */ bc1f   .L120
/* 010C */ nop
/* 0110 */ mtc1   $at, $f16
/* 0114 */ nop
/* 0118 */ add.s  $f18, $f0, $f16
/* 011C */ swc1   $f18, 0x0($v0)
.L120:
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 2
glabel BossDrakorDiamo_update
/* 0128 */ sw     $a0, 0x0($sp)
/* 012C */ jr     $ra
/* 0130 */ nop

# export 3
glabel BossDrakorDiamo_print
/* 0134 */ sw     $a0, 0x0($sp)
/* 0138 */ sw     $a1, 0x4($sp)
/* 013C */ sw     $a2, 0x8($sp)
/* 0140 */ sw     $a3, 0xC($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 4
glabel BossDrakorDiamo_free
/* 014C */ lui    $gp, 0x0
/* 0150 */ ori    $gp, $gp, 0x0
/* 0154 */ nop
/* 0158 */ addiu  $sp, $sp, -0x20
/* 015C */ sw     $ra, 0x1C($sp)
/* 0160 */ sw     $gp, 0x18($sp)
/* 0164 */ sw     $a0, 0x20($sp)
/* 0168 */ sw     $a1, 0x24($sp)
/* 016C */ lw     $a0, GOT_data($gp)
/* 0170 */ lw     $a0, %lo(data_0)($a0)
/* 0174 */ beql   $a0, $zero, .L198
/* 0178 */ lw     $ra, 0x1C($sp)
/* 017C */ lw     $t9, GOT_dllFree($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ lw     $at, GOT_data($gp)
/* 0190 */ sw     $zero, %lo(data_0)($at)
/* 0194 */ lw     $ra, 0x1C($sp)
.L198:
/* 0198 */ addiu  $sp, $sp, 0x20
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 5
glabel BossDrakorDiamo_getModelFlags
/* 01A4 */ sw     $a0, 0x0($sp)
/* 01A8 */ or     $v0, $zero, $zero
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 6
glabel BossDrakorDiamo_getStateSize
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ sw     $a1, 0x4($sp)
/* 01BC */ or     $v0, $zero, $zero
/* 01C0 */ jr     $ra
/* 01C4 */ nop

# sequence callback; events 1 and 2 set and clear flag 1 of data_4
glabel BossDrakorDiamo_seqCallback
/* 01C8 */ lui    $gp, 0x0
/* 01CC */ ori    $gp, $gp, 0x0
/* 01D0 */ nop
/* 01D4 */ addiu  $sp, $sp, -0x20
/* 01D8 */ sw     $ra, 0x1C($sp)
/* 01DC */ sw     $gp, 0x18($sp)
/* 01E0 */ sw     $a0, 0x20($sp)
/* 01E4 */ sw     $a1, 0x24($sp)
/* 01E8 */ sw     $a3, 0x2C($sp)
/* 01EC */ lbu    $a1, 0x98($a2)
/* 01F0 */ or     $v1, $zero, $zero
/* 01F4 */ addiu  $t1, $zero, -0x2
/* 01F8 */ blez   $a1, .L268
/* 01FC */ nop
/* 0200 */ lw     $a0, GOT_data($gp)
/* 0204 */ addiu  $t0, $zero, 0x2
/* 0208 */ addiu  $a3, $zero, 0x1
/* 020C */ addiu  $a0, $a0, %lo(data_4)
.L210:
/* 0210 */ addu   $t6, $a2, $v1
/* 0214 */ lbu    $v0, 0x8E($t6)
/* 0218 */ addiu  $v1, $v1, 0x1
/* 021C */ andi   $t3, $v1, 0xFF
/* 0220 */ beql   $v0, $a3, .L23C
/* 0224 */ lbu    $t7, 0x0($a0)
/* 0228 */ beql   $v0, $t0, .L250
/* 022C */ lbu    $t9, 0x0($a0)
/* 0230 */ b      .L260
/* 0234 */ slt    $at, $t3, $a1
/* 0238 */ lbu    $t7, 0x0($a0)
.L23C:
/* 023C */ ori    $t8, $t7, 0x1
/* 0240 */ sb     $t8, 0x0($a0)
/* 0244 */ b      .L25C
/* 0248 */ lbu    $a1, 0x98($a2)
/* 024C */ lbu    $t9, 0x0($a0)
.L250:
/* 0250 */ and    $t2, $t9, $t1
/* 0254 */ sb     $t2, 0x0($a0)
/* 0258 */ lbu    $a1, 0x98($a2)
.L25C:
/* 025C */ slt    $at, $t3, $a1
.L260:
/* 0260 */ bnez   $at, .L210
/* 0264 */ or     $v1, $t3, $zero
.L268:
/* 0268 */ lw     $t9, GOT_BossDrakorDiamo_control($gp)
/* 026C */ lw     $a0, 0x20($sp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x18($sp)
/* 027C */ or     $v0, $zero, $zero
/* 0280 */ lw     $ra, 0x1C($sp)
/* 0284 */ addiu  $sp, $sp, 0x20
/* 0288 */ jr     $ra
/* 028C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
