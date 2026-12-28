# DLL 535 (id 0x8146): DIMIceWall (objects: DIMIceWall)
# text 0x2B0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   DIMIceWall_ctor
dll_dtor   DIMIceWall_dtor
dll_export DIMIceWall_setup  # 0
dll_export DIMIceWall_control  # 1
dll_export DIMIceWall_update  # 2
dll_export DIMIceWall_print  # 3
dll_export DIMIceWall_free  # 4
dll_export DIMIceWall_getModelFlags  # 5
dll_export DIMIceWall_getStateSize  # 6
dll_export DIMIceWall_melt  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableSet, 0x14
got_import objGetSidekick, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistanceSquared, 0x20
got_import objFreeObjectType, 0x24
dll_gp_relocs
    .word DIMIceWall_setup
    .word DIMIceWall_control
    .word DIMIceWall_free
dll_data_relocs
dll_got_end

dll_text

glabel DIMIceWall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMIceWall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMIceWall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ lh     $t6, 0x1A($a2)
/* 0044 */ addiu  $a1, $zero, 0xE
/* 0048 */ sb     $t6, 0x2($v0)
/* 004C */ lh     $t7, 0x1C($a2)
/* 0050 */ sb     $t7, 0x4($v0)
/* 0054 */ lh     $t8, 0x1E($a2)
/* 0058 */ sh     $t8, 0x0($v0)
/* 005C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0060 */ sw     $a0, 0x20($sp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $a0, 0x20($sp)
/* 0074 */ addiu  $a1, $zero, 0x33
/* 0078 */ lw     $t9, GOT_objAddObjectType($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $a0, 0x20($sp)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lhu    $t9, 0xB0($a0)
/* 0090 */ ori    $t0, $t9, 0x6000
/* 0094 */ sh     $t0, 0xB0($a0)
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ jr     $ra
/* 00A0 */ addiu  $sp, $sp, 0x20

# export 1
glabel DIMIceWall_control
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x28
/* 00B4 */ sw     $ra, 0x1C($sp)
/* 00B8 */ sw     $gp, 0x18($sp)
/* 00BC */ sw     $a0, 0x28($sp)
/* 00C0 */ lw     $t6, 0x28($sp)
/* 00C4 */ lw     $v1, 0xB8($t6)
/* 00C8 */ lb     $v0, 0x3($v1)
/* 00CC */ bnel   $v0, $zero, .L1C4
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ lb     $t7, 0x2($v1)
/* 00D8 */ bgtz   $t7, .L120
/* 00DC */ nop
/* 00E0 */ bnez   $v0, .L120
/* 00E4 */ nop
/* 00E8 */ lh     $a0, 0x0($v1)
/* 00EC */ addiu  $at, $zero, -0x1
/* 00F0 */ beql   $a0, $at, .L1C4
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 00FC */ addiu  $a1, $zero, 0x1
/* 0100 */ sw     $v1, 0x24($sp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $v1, 0x24($sp)
/* 0110 */ lw     $gp, 0x18($sp)
/* 0114 */ addiu  $t8, $zero, 0x1
/* 0118 */ b      .L1C0
/* 011C */ sb     $t8, 0x3($v1)
.L120:
/* 0120 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0124 */ sw     $v1, 0x24($sp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ beqz   $v0, .L1C0
/* 0138 */ lw     $v1, 0x24($sp)
/* 013C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0140 */ sw     $v1, 0x24($sp)
/* 0144 */ sw     $v0, 0x20($sp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ lw     $a0, 0x28($sp)
/* 0158 */ addiu  $a1, $v0, 0x18
/* 015C */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0160 */ addiu  $a0, $a0, 0x18
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $v1, 0x24($sp)
/* 0170 */ lw     $gp, 0x18($sp)
/* 0174 */ lw     $a2, 0x20($sp)
/* 0178 */ lb     $v0, 0x4($v1)
/* 017C */ multu  $v0, $v0
/* 0180 */ mflo   $t9
/* 0184 */ mtc1   $t9, $f4
/* 0188 */ nop
/* 018C */ cvt.s.w $f6, $f4
/* 0190 */ c.le.s $f0, $f6
/* 0194 */ nop
/* 0198 */ bc1fl  .L1C4
/* 019C */ lw     $ra, 0x1C($sp)
/* 01A0 */ lw     $t0, 0x68($a2)
/* 01A4 */ or     $a0, $a2, $zero
/* 01A8 */ addiu  $a1, $zero, 0x4
/* 01AC */ lw     $t1, 0x0($t0)
/* 01B0 */ lw     $t9, 0x3C($t1)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x18($sp)
.L1C0:
/* 01C0 */ lw     $ra, 0x1C($sp)
.L1C4:
/* 01C4 */ addiu  $sp, $sp, 0x28
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 2
glabel DIMIceWall_update
/* 01D0 */ sw     $a0, 0x0($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 3
glabel DIMIceWall_print
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ sw     $a1, 0x4($sp)
/* 01E4 */ sw     $a2, 0x8($sp)
/* 01E8 */ sw     $a3, 0xC($sp)
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 4
glabel DIMIceWall_free
/* 01F4 */ lui    $gp, 0x0
/* 01F8 */ ori    $gp, $gp, 0x0
/* 01FC */ nop
/* 0200 */ addiu  $sp, $sp, -0x20
/* 0204 */ sw     $ra, 0x1C($sp)
/* 0208 */ sw     $gp, 0x18($sp)
/* 020C */ sw     $a0, 0x20($sp)
/* 0210 */ sw     $a1, 0x24($sp)
/* 0214 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0218 */ lw     $a0, 0x20($sp)
/* 021C */ addiu  $a1, $zero, 0xE
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x18($sp)
/* 022C */ lw     $a0, 0x20($sp)
/* 0230 */ addiu  $a1, $zero, 0x33
/* 0234 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x18($sp)
/* 0244 */ lw     $ra, 0x1C($sp)
/* 0248 */ addiu  $sp, $sp, 0x20
/* 024C */ jr     $ra
/* 0250 */ nop

# export 5
glabel DIMIceWall_getModelFlags
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ or     $v0, $zero, $zero
/* 025C */ jr     $ra
/* 0260 */ nop

# export 6
glabel DIMIceWall_getStateSize
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ addiu  $v0, $zero, 0x6
/* 0270 */ jr     $ra
/* 0274 */ nop

# Takes the amount from its counter; true when it is used up.
# export 7
glabel DIMIceWall_melt
/* 0278 */ lw     $v0, 0xB8($a0)
/* 027C */ lb     $t6, 0x2($v0)
/* 0280 */ subu   $t7, $t6, $a1
/* 0284 */ sb     $t7, 0x2($v0)
/* 0288 */ lb     $t8, 0x2($v0)
/* 028C */ or     $v0, $zero, $zero
/* 0290 */ bgtz   $t8, .L2A0
/* 0294 */ nop
/* 0298 */ jr     $ra
/* 029C */ addiu  $v0, $zero, 0x1
.L2A0:
/* 02A0 */ jr     $ra
/* 02A4 */ nop
/* 02A8 */ nop
/* 02AC */ nop
