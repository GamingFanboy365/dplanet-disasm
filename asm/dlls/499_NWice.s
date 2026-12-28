# DLL 499 (id 0x8122): NWice (objects: NWice1, NWice2, NWice3)
# text 0x2B0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWice_ctor
dll_dtor   NWice_dtor
dll_export NWice_setup  # 0
dll_export NWice_control  # 1
dll_export NWice_update  # 2
dll_export NWice_print  # 3
dll_export NWice_free  # 4
dll_export NWice_getModelFlags  # 5
dll_export NWice_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import objFindNearestOtherInGroup, 0x14
got_import func_800267A4, 0x18
got_import objHitsOn, 0x1C
got_import objGetGroup, 0x20
got_import objRemoveFromGroup, 0x24
dll_gp_relocs
    .word NWice_setup
    .word NWice_control
    .word NWice_free
dll_data_relocs
dll_got_end

dll_text

glabel NWice_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWice_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWice_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lh     $t6, 0x6($a0)
/* 003C */ lhu    $t8, 0xB0($a0)
/* 0040 */ addiu  $a1, $zero, 0x3D
/* 0044 */ ori    $t7, $t6, 0x4000
/* 0048 */ ori    $t9, $t8, 0x2000
/* 004C */ sh     $t7, 0x6($a0)
/* 0050 */ sh     $t9, 0xB0($a0)
/* 0054 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ addiu  $sp, $sp, 0x20
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel NWice_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x48
/* 0084 */ sw     $s0, 0x14($sp)
/* 0088 */ or     $s0, $a0, $zero
/* 008C */ sw     $ra, 0x1C($sp)
/* 0090 */ sw     $gp, 0x18($sp)
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ lwc1   $f4, %lo(ro_0)($at)
/* 009C */ swc1   $f4, 0x34($sp)
/* 00A0 */ lw     $t0, 0xB8($s0)
/* 00A4 */ lw     $v0, 0x0($t0)
/* 00A8 */ beqz   $v0, .L1A0
/* 00AC */ nop
/* 00B0 */ lwc1   $f6, 0xC($v0)
/* 00B4 */ addiu  $a0, $zero, 0x3D
/* 00B8 */ or     $a1, $s0, $zero
/* 00BC */ swc1   $f6, 0xC($s0)
/* 00C0 */ lw     $t6, 0x0($t0)
/* 00C4 */ addiu  $a2, $sp, 0x34
/* 00C8 */ lwc1   $f8, 0x10($t6)
/* 00CC */ swc1   $f8, 0x10($s0)
/* 00D0 */ lw     $t7, 0x0($t0)
/* 00D4 */ lwc1   $f10, 0x14($t7)
/* 00D8 */ swc1   $f10, 0x14($s0)
/* 00DC */ lw     $t8, 0x0($t0)
/* 00E0 */ lh     $t9, 0x0($t8)
/* 00E4 */ sh     $t9, 0x0($s0)
/* 00E8 */ lw     $t9, GOT_objFindNearestOtherInGroup($gp)
/* 00EC */ sw     $t0, 0x44($sp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $t0, 0x44($sp)
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $t1, 0x0($t0)
/* 0104 */ lbu    $t2, 0x36($t1)
/* 0108 */ slti   $at, $t2, 0x80
/* 010C */ beqz   $at, .L134
/* 0110 */ nop
/* 0114 */ lw     $t9, GOT_func_800267A4($gp)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ sw     $t0, 0x44($sp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ b      .L150
/* 0130 */ lw     $t0, 0x44($sp)
.L134:
/* 0134 */ lw     $t9, GOT_objHitsOn($gp)
/* 0138 */ or     $a0, $s0, $zero
/* 013C */ sw     $t0, 0x44($sp)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ lw     $t0, 0x44($sp)
.L150:
/* 0150 */ lw     $t3, 0x0($t0)
/* 0154 */ lwc1   $f16, 0x34($sp)
/* 0158 */ lbu    $t4, 0x36($t3)
/* 015C */ slti   $at, $t4, 0x80
/* 0160 */ bnez   $at, .L180
/* 0164 */ lui    $at, 0x42F0
/* 0168 */ mtc1   $at, $f18
/* 016C */ nop
/* 0170 */ c.lt.s $f16, $f18
/* 0174 */ nop
/* 0178 */ bc1fl  .L194
/* 017C */ lhu    $t7, 0xB0($s0)
.L180:
/* 0180 */ lhu    $t5, 0xB0($s0)
/* 0184 */ ori    $t6, $t5, 0x4
/* 0188 */ b      .L208
/* 018C */ sh     $t6, 0xB0($s0)
/* 0190 */ lhu    $t7, 0xB0($s0)
.L194:
/* 0194 */ andi   $t8, $t7, 0xFFFB
/* 0198 */ b      .L208
/* 019C */ sh     $t8, 0xB0($s0)
.L1A0:
/* 01A0 */ lw     $t9, GOT_objGetGroup($gp)
/* 01A4 */ addiu  $a0, $zero, 0x3E
/* 01A8 */ addiu  $a1, $sp, 0x40
/* 01AC */ jalr   $t9
/* 01B0 */ sw     $t0, 0x44($sp)
/* 01B4 */ lw     $t9, 0x40($sp)
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lw     $t0, 0x44($sp)
/* 01C0 */ lw     $a3, 0x4C($s0)
/* 01C4 */ blez   $t9, .L208
/* 01C8 */ or     $a0, $zero, $zero
/* 01CC */ or     $a1, $v0, $zero
.L1D0:
/* 01D0 */ lw     $a2, 0x0($a1)
/* 01D4 */ lw     $t3, 0x40($sp)
/* 01D8 */ beql   $s0, $a2, .L200
/* 01DC */ addiu  $a0, $a0, 0x1
/* 01E0 */ lw     $v1, 0x4C($a2)
/* 01E4 */ lbu    $t2, 0x1B($a3)
/* 01E8 */ lbu    $t1, 0x1B($v1)
/* 01EC */ bnel   $t1, $t2, .L200
/* 01F0 */ addiu  $a0, $a0, 0x1
/* 01F4 */ b      .L208
/* 01F8 */ sw     $a2, 0x0($t0)
/* 01FC */ addiu  $a0, $a0, 0x1
.L200:
/* 0200 */ bne    $a0, $t3, .L1D0
/* 0204 */ addiu  $a1, $a1, 0x4
.L208:
/* 0208 */ lw     $ra, 0x1C($sp)
/* 020C */ lw     $s0, 0x14($sp)
/* 0210 */ addiu  $sp, $sp, 0x48
/* 0214 */ jr     $ra
/* 0218 */ nop

# export 2
glabel NWice_update
/* 021C */ sw     $a0, 0x0($sp)
/* 0220 */ jr     $ra
/* 0224 */ nop

# export 3
glabel NWice_print
/* 0228 */ sw     $a0, 0x0($sp)
/* 022C */ sw     $a1, 0x4($sp)
/* 0230 */ sw     $a2, 0x8($sp)
/* 0234 */ sw     $a3, 0xC($sp)
/* 0238 */ jr     $ra
/* 023C */ nop

# export 4
glabel NWice_free
/* 0240 */ lui    $gp, 0x0
/* 0244 */ ori    $gp, $gp, 0x0
/* 0248 */ nop
/* 024C */ addiu  $sp, $sp, -0x20
/* 0250 */ sw     $ra, 0x1C($sp)
/* 0254 */ sw     $gp, 0x18($sp)
/* 0258 */ sw     $a1, 0x24($sp)
/* 025C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0260 */ addiu  $a1, $zero, 0x3D
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x18($sp)
/* 0270 */ lw     $ra, 0x1C($sp)
/* 0274 */ addiu  $sp, $sp, 0x20
/* 0278 */ jr     $ra
/* 027C */ nop

# export 5
glabel NWice_getModelFlags
/* 0280 */ sw     $a0, 0x0($sp)
/* 0284 */ or     $v0, $zero, $zero
/* 0288 */ jr     $ra
/* 028C */ nop

# export 6
glabel NWice_getStateSize
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ sw     $a1, 0x4($sp)
/* 0298 */ addiu  $v0, $zero, 0x4
/* 029C */ jr     $ra
/* 02A0 */ nop
/* 02A4 */ nop
/* 02A8 */ nop
/* 02AC */ nop

dll_rodata
ro_0:
    .word 0x7F7FFFFF  # 3.40282e+38f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
