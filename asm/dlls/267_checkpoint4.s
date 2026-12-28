# DLL 267 (id 0x803A): checkpoint4 (objects: checkpoint4)
# text 0x290, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   checkpoint4_ctor
dll_dtor   checkpoint4_dtor
dll_export checkpoint4_setup  # 0
dll_export checkpoint4_control  # 1
dll_export checkpoint4_update  # 2
dll_export checkpoint4_print  # 3
dll_export checkpoint4_free  # 4
dll_export checkpoint4_getModelFlags  # 5
dll_export checkpoint4_getStateSize  # 6
dll_export checkpoint4_emptyExport7  # 7
dll_header_end

dll_got
got_import mtxfFromTransform, 0x10
got_import mtxfTransformPoint, 0x14
got_import mathRnd, 0x18
got_import objDrawModel, 0x1C
dll_gp_relocs
    .word checkpoint4_setup
    .word checkpoint4_print
dll_data_relocs
dll_got_end

dll_text

glabel checkpoint4_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel checkpoint4_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel checkpoint4_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0xA8
/* 0028 */ lui    $at, 0x40A0
/* 002C */ sw     $s3, 0x34($sp)
/* 0030 */ sw     $a2, 0xB0($sp)
/* 0034 */ mtc1   $at, $f2
/* 0038 */ or     $a2, $a1, $zero
/* 003C */ or     $s3, $a0, $zero
/* 0040 */ sw     $ra, 0x3C($sp)
/* 0044 */ sw     $gp, 0x38($sp)
/* 0048 */ sw     $s2, 0x30($sp)
/* 004C */ sw     $s1, 0x2C($sp)
/* 0050 */ sw     $s0, 0x28($sp)
/* 0054 */ sw     $a1, 0xAC($sp)
/* 0058 */ lbu    $t7, 0x2A($a2)
/* 005C */ lui    $at, 0x3C00
/* 0060 */ mtc1   $at, $f6
/* 0064 */ mtc1   $t7, $f4
/* 0068 */ lw     $v0, 0xB8($s3)
/* 006C */ cvt.s.w $f0, $f4
/* 0070 */ c.lt.s $f0, $f2
/* 0074 */ nop
/* 0078 */ bc1f   .L84
/* 007C */ nop
/* 0080 */ mov.s  $f0, $f2
.L84:
/* 0084 */ mul.s  $f0, $f0, $f6
/* 0088 */ mtc1   $zero, $f2
/* 008C */ lui    $at, 0x3F80
/* 0090 */ mtc1   $at, $f8
/* 0094 */ addiu  $s0, $sp, 0x44
/* 0098 */ or     $a0, $s0, $zero
/* 009C */ addiu  $a1, $sp, 0x84
/* 00A0 */ swc1   $f0, 0x8($s3)
/* 00A4 */ lbu    $t8, 0x29($a2)
/* 00A8 */ sll    $t9, $t8, 8
/* 00AC */ sh     $t9, 0x0($s3)
/* 00B0 */ lh     $t0, 0x0($s3)
/* 00B4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 00B8 */ sh     $t0, 0x84($sp)
/* 00BC */ lh     $t1, 0x2($s3)
/* 00C0 */ sh     $t1, 0x86($sp)
/* 00C4 */ lh     $t2, 0x4($s3)
/* 00C8 */ sw     $a2, 0xAC($sp)
/* 00CC */ sw     $v0, 0x9C($sp)
/* 00D0 */ swc1   $f2, 0x90($sp)
/* 00D4 */ swc1   $f2, 0x94($sp)
/* 00D8 */ swc1   $f2, 0x98($sp)
/* 00DC */ swc1   $f8, 0x8C($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ sh     $t2, 0x88($sp)
/* 00E8 */ lw     $gp, 0x38($sp)
/* 00EC */ lw     $v0, 0x9C($sp)
/* 00F0 */ mtc1   $zero, $f2
/* 00F4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 00F8 */ addiu  $t3, $v0, 0x10
/* 00FC */ addiu  $t4, $v0, 0x14
/* 0100 */ addiu  $t5, $v0, 0x18
/* 0104 */ mfc1   $a1, $f2
/* 0108 */ mfc1   $a2, $f2
/* 010C */ sw     $t5, 0x18($sp)
/* 0110 */ sw     $t4, 0x14($sp)
/* 0114 */ sw     $t3, 0x10($sp)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ jalr   $t9
/* 0120 */ lui    $a3, 0x3F80
/* 0124 */ lw     $s1, 0x9C($sp)
/* 0128 */ lwc1   $f10, 0xC($s3)
/* 012C */ lwc1   $f4, 0x10($s3)
/* 0130 */ lwc1   $f16, 0x10($s1)
/* 0134 */ lwc1   $f6, 0x14($s1)
/* 0138 */ lw     $gp, 0x38($sp)
/* 013C */ mul.s  $f18, $f10, $f16
/* 0140 */ lwc1   $f16, 0x14($s3)
/* 0144 */ lui    $at, 0x4000
/* 0148 */ mul.s  $f8, $f4, $f6
/* 014C */ lwc1   $f4, 0x18($s1)
/* 0150 */ or     $s0, $zero, $zero
/* 0154 */ addiu  $s2, $zero, 0x4
/* 0158 */ mul.s  $f6, $f16, $f4
/* 015C */ mtc1   $at, $f4
/* 0160 */ add.s  $f10, $f18, $f8
/* 0164 */ add.s  $f18, $f10, $f6
/* 0168 */ neg.s  $f8, $f18
/* 016C */ swc1   $f8, 0x1C($s1)
/* 0170 */ lwc1   $f16, 0x8($s3)
/* 0174 */ mul.s  $f10, $f16, $f4
/* 0178 */ swc1   $f10, 0x20($s1)
.L17C:
/* 017C */ lw     $t9, GOT_mathRnd($gp)
/* 0180 */ or     $a0, $zero, $zero
/* 0184 */ addiu  $a1, $zero, 0xF0
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x38($sp)
/* 0194 */ addiu  $s0, $s0, 0x1
/* 0198 */ sh     $v0, 0x34($s1)
/* 019C */ bne    $s0, $s2, .L17C
/* 01A0 */ addiu  $s1, $s1, 0x2
/* 01A4 */ lw     $t6, 0xAC($sp)
/* 01A8 */ lhu    $t8, 0xB0($s3)
/* 01AC */ lb     $t7, 0x28($t6)
/* 01B0 */ ori    $t9, $t8, 0xA000
/* 01B4 */ sh     $t9, 0xB0($s3)
/* 01B8 */ sw     $t7, 0xDC($s3)
/* 01BC */ lw     $ra, 0x3C($sp)
/* 01C0 */ lw     $s0, 0x28($sp)
/* 01C4 */ lw     $s1, 0x2C($sp)
/* 01C8 */ lw     $s2, 0x30($sp)
/* 01CC */ lw     $s3, 0x34($sp)
/* 01D0 */ jr     $ra
/* 01D4 */ addiu  $sp, $sp, 0xA8

# export 1
glabel checkpoint4_control
/* 01D8 */ sw     $a0, 0x0($sp)
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 2
glabel checkpoint4_update
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 3
glabel checkpoint4_print
/* 01F0 */ lui    $gp, 0x0
/* 01F4 */ ori    $gp, $gp, 0x0
/* 01F8 */ nop
/* 01FC */ addiu  $sp, $sp, -0x28
/* 0200 */ sw     $ra, 0x24($sp)
/* 0204 */ sw     $gp, 0x20($sp)
/* 0208 */ lb     $t6, 0x3F($sp)
/* 020C */ lw     $t7, 0x38($sp)
/* 0210 */ lui    $at, 0x3F80
/* 0214 */ beql   $t6, $zero, .L238
/* 0218 */ lw     $ra, 0x24($sp)
/* 021C */ lw     $t9, GOT_objDrawModel($gp)
/* 0220 */ mtc1   $at, $f18
/* 0224 */ sw     $t7, 0x10($sp)
/* 0228 */ jalr   $t9
/* 022C */ swc1   $f18, 0x14($sp)
/* 0230 */ lw     $gp, 0x20($sp)
/* 0234 */ lw     $ra, 0x24($sp)
.L238:
/* 0238 */ addiu  $sp, $sp, 0x28
/* 023C */ jr     $ra
/* 0240 */ nop

# export 4
glabel checkpoint4_free
/* 0244 */ sw     $a0, 0x0($sp)
/* 0248 */ sw     $a1, 0x4($sp)
/* 024C */ jr     $ra
/* 0250 */ nop

# export 5
glabel checkpoint4_getModelFlags
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ addiu  $v0, $zero, 0x10
/* 025C */ jr     $ra
/* 0260 */ nop

# export 6
glabel checkpoint4_getStateSize
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ addiu  $v0, $zero, 0x40
/* 0270 */ jr     $ra
/* 0274 */ nop

# does nothing
# export 7
glabel checkpoint4_emptyExport7
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ jr     $ra
/* 0280 */ nop
/* 0284 */ nop
/* 0288 */ nop
/* 028C */ nop
