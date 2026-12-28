# DLL 765 (id 0x822C): DR_EarthCallPad (objects: DR_EarthCallPad)
# text 0x2D0, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   DR_EarthCallPad_ctor
dll_dtor   DR_EarthCallPad_dtor
dll_export DR_EarthCallPad_setup  # 0
dll_export DR_EarthCallPad_control  # 1
dll_export DR_EarthCallPad_update  # 2
dll_export DR_EarthCallPad_print  # 3
dll_export DR_EarthCallPad_free  # 4
dll_export DR_EarthCallPad_getModelFlags  # 5
dll_export DR_EarthCallPad_getStateSize  # 6
dll_export DR_EarthCallPad_callEarthWarrior  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objFreeObject, 0x14
got_import objFreeObjectType, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_gameplay, 0x20
got_import gDLL_animseq, 0x24
got_import objNewPlacement, 0x28
got_import objSetupObject, 0x2C
dll_gp_relocs
    .word DR_EarthCallPad_setup
    .word DR_EarthCallPad_free
    .word DR_EarthCallPad_callEarthWarrior
    .word DR_EarthCallPad_createHelperD4
dll_data_relocs
dll_got_end

dll_text

glabel DR_EarthCallPad_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_EarthCallPad_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_EarthCallPad_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ addiu  $a1, $zero, 0x3B
/* 0040 */ sw     $a0, 0x20($sp)
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $a0, 0x20($sp)
/* 0050 */ lw     $t6, 0x24($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lhu    $t9, 0xB0($a0)
/* 005C */ lb     $t7, 0x18($t6)
/* 0060 */ ori    $t0, $t9, 0xE000
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($a0)
/* 006C */ sh     $t0, 0xB0($a0)
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ jr     $ra
/* 0078 */ addiu  $sp, $sp, 0x20

# export 1
glabel DR_EarthCallPad_control
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 2
glabel DR_EarthCallPad_update
/* 0088 */ sw     $a0, 0x0($sp)
/* 008C */ jr     $ra
/* 0090 */ nop

# export 3
glabel DR_EarthCallPad_print
/* 0094 */ sw     $a0, 0x0($sp)
/* 0098 */ sw     $a1, 0x4($sp)
/* 009C */ sw     $a2, 0x8($sp)
/* 00A0 */ sw     $a3, 0xC($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 4
glabel DR_EarthCallPad_free
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x20
/* 00BC */ sw     $ra, 0x1C($sp)
/* 00C0 */ sw     $gp, 0x18($sp)
/* 00C4 */ sw     $a1, 0x24($sp)
/* 00C8 */ or     $a2, $a0, $zero
/* 00CC */ lw     $v0, 0xB8($a2)
/* 00D0 */ lw     $a1, 0x0($v0)
/* 00D4 */ beqz   $a1, .LF8
/* 00D8 */ nop
/* 00DC */ lw     $t9, GOT_objFreeObject($gp)
/* 00E0 */ or     $a0, $a1, $zero
/* 00E4 */ sw     $a2, 0x20($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $a2, 0x20($sp)
.LF8:
/* 00F8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 00FC */ or     $a0, $a2, $zero
/* 0100 */ addiu  $a1, $zero, 0x3B
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ addiu  $sp, $sp, 0x20
/* 0118 */ jr     $ra
/* 011C */ nop

# export 5
glabel DR_EarthCallPad_getModelFlags
/* 0120 */ sw     $a0, 0x0($sp)
/* 0124 */ or     $v0, $zero, $zero
/* 0128 */ jr     $ra
/* 012C */ nop

# export 6
glabel DR_EarthCallPad_getStateSize
/* 0130 */ sw     $a0, 0x0($sp)
/* 0134 */ sw     $a1, 0x4($sp)
/* 0138 */ addiu  $v0, $zero, 0x4
/* 013C */ jr     $ra
/* 0140 */ nop

# if its bit is set: loads the EarthWarrior's object group and plays sequence 0
# export 7
glabel DR_EarthCallPad_callEarthWarrior
/* 0144 */ lui    $gp, 0x0
/* 0148 */ ori    $gp, $gp, 0x0
/* 014C */ nop
/* 0150 */ addiu  $sp, $sp, -0x28
/* 0154 */ sw     $ra, 0x1C($sp)
/* 0158 */ sw     $gp, 0x18($sp)
/* 015C */ or     $a1, $a0, $zero
/* 0160 */ lw     $t6, 0xB8($a1)
/* 0164 */ lw     $v0, 0x4C($a1)
/* 0168 */ lw     $t9, GOT_bitTableGet($gp)
/* 016C */ sw     $t6, 0x20($sp)
/* 0170 */ lh     $a0, 0x20($v0)
/* 0174 */ jalr   $t9
/* 0178 */ sw     $a1, 0x28($sp)
/* 017C */ bnez   $v0, .L18C
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ b      .L214
/* 0188 */ addiu  $v0, $zero, 0x1
.L18C:
/* 018C */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0190 */ addiu  $a0, $zero, 0x34
/* 0194 */ addiu  $a1, $zero, 0x2
/* 0198 */ lw     $t7, 0x0($t7)
/* 019C */ addiu  $a2, $zero, 0x1
/* 01A0 */ lw     $t8, 0x0($t7)
/* 01A4 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $t0, 0x20($sp)
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ lw     $t1, 0x0($t0)
/* 01BC */ bnez   $t1, .L1E8
/* 01C0 */ nop
/* 01C4 */ lw     $t9, GOT_text($gp)
/* 01C8 */ lw     $a0, 0x28($sp)
/* 01CC */ addiu  $a1, $zero, 0x675
/* 01D0 */ addiu  $t9, $t9, %lo(DR_EarthCallPad_createHelperD4)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $t2, 0x20($sp)
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ sw     $v0, 0x0($t2)
.L1E8:
/* 01E8 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 01EC */ or     $a0, $zero, $zero
/* 01F0 */ lw     $a1, 0x28($sp)
/* 01F4 */ lw     $t3, 0x0($t3)
/* 01F8 */ addiu  $a2, $zero, -0x1
/* 01FC */ lw     $t4, 0x0($t3)
/* 0200 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x18($sp)
/* 0210 */ addiu  $v0, $zero, 0x1
.L214:
/* 0214 */ lw     $ra, 0x1C($sp)
/* 0218 */ addiu  $sp, $sp, 0x28
/* 021C */ jr     $ra
/* 0220 */ nop

# same code as DR_CloudRunner_createHelperD4: creates object 0xD4 at its place with the given number
glabel DR_EarthCallPad_createHelperD4
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x28
/* 0234 */ sw     $s0, 0x1C($sp)
/* 0238 */ or     $s0, $a0, $zero
/* 023C */ sw     $ra, 0x24($sp)
/* 0240 */ sw     $gp, 0x20($sp)
/* 0244 */ sw     $a1, 0x2C($sp)
/* 0248 */ lw     $t9, GOT_objNewPlacement($gp)
/* 024C */ addiu  $a0, $zero, 0x2C
/* 0250 */ addiu  $a1, $zero, 0xD4
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $gp, 0x20($sp)
/* 0260 */ addiu  $t6, $zero, 0x2
/* 0264 */ sb     $t6, 0x4($v0)
/* 0268 */ lwc1   $f4, 0xC($s0)
/* 026C */ addiu  $t8, $zero, -0x1
/* 0270 */ or     $a0, $v0, $zero
/* 0274 */ swc1   $f4, 0x8($v0)
/* 0278 */ lwc1   $f6, 0x10($s0)
/* 027C */ addiu  $a1, $zero, 0x5
/* 0280 */ addiu  $a3, $zero, -0x1
/* 0284 */ swc1   $f6, 0xC($v0)
/* 0288 */ lwc1   $f8, 0x14($s0)
/* 028C */ swc1   $f8, 0x10($v0)
/* 0290 */ lw     $t7, 0x2C($sp)
/* 0294 */ sh     $zero, 0x1C($v0)
/* 0298 */ sh     $t8, 0x1E($v0)
/* 029C */ sh     $t7, 0x1A($v0)
/* 02A0 */ lw     $t9, 0x30($s0)
/* 02A4 */ lb     $a2, 0xAC($s0)
/* 02A8 */ sw     $t9, 0x10($sp)
/* 02AC */ lw     $t9, GOT_objSetupObject($gp)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ lw     $ra, 0x24($sp)
/* 02C0 */ lw     $s0, 0x1C($sp)
/* 02C4 */ addiu  $sp, $sp, 0x28
/* 02C8 */ jr     $ra
/* 02CC */ nop

dll_rodata
ro_0:
    .asciz " Playing Sequence for Calling Dino "
    .balign 4
    .asciz " Creating Effect Emitter "
    .balign 4
