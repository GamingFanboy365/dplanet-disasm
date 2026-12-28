# DLL 241 (id 0x8020): SkeetlaWall (objects: SkeetlaWall)
# text 0x240, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   SkeetlaWall_ctor
dll_dtor   SkeetlaWall_dtor
dll_export SkeetlaWall_setup  # 0
dll_export SkeetlaWall_control  # 1
dll_export SkeetlaWall_update  # 2
dll_export SkeetlaWall_print  # 3
dll_export SkeetlaWall_free  # 4
dll_export SkeetlaWall_getModelFlags  # 5
dll_export SkeetlaWall_getStateSize  # 6
dll_export SkeetlaWall_getBox  # 7
dll_header_end

dll_got
got_import objDrawModel, 0x10
dll_gp_relocs
    .word SkeetlaWall_print
    .word SkeetlaWall_getBox
dll_data_relocs
dll_got_end

dll_text

glabel SkeetlaWall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SkeetlaWall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SkeetlaWall_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ lbu    $t6, 0x18($a1)
/* 0024 */ sb     $t6, 0x0($v0)
/* 0028 */ lbu    $t7, 0x19($a1)
/* 002C */ sb     $t7, 0x1($v0)
/* 0030 */ lbu    $t8, 0x1A($a1)
/* 0034 */ sb     $t8, 0x2($v0)
/* 0038 */ lbu    $t9, 0x1B($a1)
/* 003C */ sb     $t9, 0x3($v0)
/* 0040 */ lbu    $t0, 0x1C($a1)
/* 0044 */ sb     $t0, 0x4($v0)
/* 0048 */ lbu    $t1, 0x1D($a1)
/* 004C */ sb     $t1, 0x5($v0)
/* 0050 */ lbu    $t2, 0x1E($a1)
/* 0054 */ sb     $t2, 0x6($v0)
/* 0058 */ jr     $ra
/* 005C */ nop

# export 1
glabel SkeetlaWall_control
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 2
glabel SkeetlaWall_update
/* 006C */ sw     $a0, 0x0($sp)
/* 0070 */ jr     $ra
/* 0074 */ nop

# export 3
glabel SkeetlaWall_print
/* 0078 */ lui    $gp, 0x0
/* 007C */ ori    $gp, $gp, 0x0
/* 0080 */ nop
/* 0084 */ addiu  $sp, $sp, -0x28
/* 0088 */ sw     $ra, 0x24($sp)
/* 008C */ sw     $gp, 0x20($sp)
/* 0090 */ lb     $t6, 0x3F($sp)
/* 0094 */ beql   $t6, $zero, .LCC
/* 0098 */ lw     $ra, 0x24($sp)
/* 009C */ lw     $t7, 0xDC($a0)
/* 00A0 */ lw     $t8, 0x38($sp)
/* 00A4 */ lui    $at, 0x3F80
/* 00A8 */ bnel   $t7, $zero, .LCC
/* 00AC */ lw     $ra, 0x24($sp)
/* 00B0 */ lw     $t9, GOT_objDrawModel($gp)
/* 00B4 */ mtc1   $at, $f18
/* 00B8 */ sw     $t8, 0x10($sp)
/* 00BC */ jalr   $t9
/* 00C0 */ swc1   $f18, 0x14($sp)
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ lw     $ra, 0x24($sp)
.LCC:
/* 00CC */ addiu  $sp, $sp, 0x28
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 4
glabel SkeetlaWall_free
/* 00D8 */ sw     $a0, 0x0($sp)
/* 00DC */ sw     $a1, 0x4($sp)
/* 00E0 */ jr     $ra
/* 00E4 */ nop

# export 5
glabel SkeetlaWall_getModelFlags
/* 00E8 */ sw     $a0, 0x0($sp)
/* 00EC */ or     $v0, $zero, $zero
/* 00F0 */ jr     $ra
/* 00F4 */ nop

# export 6
glabel SkeetlaWall_getStateSize
/* 00F8 */ sw     $a0, 0x0($sp)
/* 00FC */ sw     $a1, 0x4($sp)
/* 0100 */ addiu  $v0, $zero, 0x7
/* 0104 */ jr     $ra
/* 0108 */ nop

# gives its position plus and minus six byte extents and a mask of the edges that may be crossed
# export 7
glabel SkeetlaWall_getBox
/* 010C */ lui    $gp, 0x0
/* 0110 */ ori    $gp, $gp, 0x0
/* 0114 */ nop
/* 0118 */ lw     $v0, 0xB8($a0)
/* 011C */ lwc1   $f4, 0x18($a0)
/* 0120 */ lui    $at, 0x4F80
/* 0124 */ lbu    $t6, 0x0($v0)
/* 0128 */ mtc1   $t6, $f6
/* 012C */ bgez   $t6, .L140
/* 0130 */ cvt.s.w $f8, $f6
/* 0134 */ mtc1   $at, $f10
/* 0138 */ nop
/* 013C */ add.s  $f8, $f8, $f10
.L140:
/* 0140 */ sub.s  $f16, $f4, $f8
/* 0144 */ lui    $at, 0x4F80
/* 0148 */ swc1   $f16, 0x0($a1)
/* 014C */ lbu    $t7, 0x1($v0)
/* 0150 */ lwc1   $f18, 0x18($a0)
/* 0154 */ mtc1   $t7, $f6
/* 0158 */ bgez   $t7, .L16C
/* 015C */ cvt.s.w $f10, $f6
/* 0160 */ mtc1   $at, $f4
/* 0164 */ nop
/* 0168 */ add.s  $f10, $f10, $f4
.L16C:
/* 016C */ add.s  $f8, $f18, $f10
/* 0170 */ lui    $at, 0x4F80
/* 0174 */ swc1   $f8, 0x4($a1)
/* 0178 */ lbu    $t8, 0x2($v0)
/* 017C */ lwc1   $f16, 0x20($a0)
/* 0180 */ mtc1   $t8, $f6
/* 0184 */ bgez   $t8, .L198
/* 0188 */ cvt.s.w $f4, $f6
/* 018C */ mtc1   $at, $f18
/* 0190 */ nop
/* 0194 */ add.s  $f4, $f4, $f18
.L198:
/* 0198 */ add.s  $f10, $f16, $f4
/* 019C */ lui    $at, 0x4F80
/* 01A0 */ swc1   $f10, 0x8($a1)
/* 01A4 */ lbu    $t9, 0x3($v0)
/* 01A8 */ lwc1   $f8, 0x20($a0)
/* 01AC */ mtc1   $t9, $f6
/* 01B0 */ bgez   $t9, .L1C4
/* 01B4 */ cvt.s.w $f18, $f6
/* 01B8 */ mtc1   $at, $f16
/* 01BC */ nop
/* 01C0 */ add.s  $f18, $f18, $f16
.L1C4:
/* 01C4 */ sub.s  $f4, $f8, $f18
/* 01C8 */ lui    $at, 0x4F80
/* 01CC */ swc1   $f4, 0xC($a1)
/* 01D0 */ lbu    $t0, 0x4($v0)
/* 01D4 */ lwc1   $f10, 0x1C($a0)
/* 01D8 */ mtc1   $t0, $f6
/* 01DC */ bgez   $t0, .L1F0
/* 01E0 */ cvt.s.w $f16, $f6
/* 01E4 */ mtc1   $at, $f8
/* 01E8 */ nop
/* 01EC */ add.s  $f16, $f16, $f8
.L1F0:
/* 01F0 */ add.s  $f18, $f10, $f16
/* 01F4 */ lui    $at, 0x4F80
/* 01F8 */ swc1   $f18, 0x10($a1)
/* 01FC */ lbu    $t1, 0x5($v0)
/* 0200 */ lwc1   $f4, 0x1C($a0)
/* 0204 */ mtc1   $t1, $f6
/* 0208 */ bgez   $t1, .L21C
/* 020C */ cvt.s.w $f8, $f6
/* 0210 */ mtc1   $at, $f10
/* 0214 */ nop
/* 0218 */ add.s  $f8, $f8, $f10
.L21C:
/* 021C */ sub.s  $f16, $f4, $f8
/* 0220 */ swc1   $f16, 0x14($a1)
/* 0224 */ lbu    $t2, 0x6($v0)
/* 0228 */ sb     $t2, 0x0($a2)
/* 022C */ jr     $ra
/* 0230 */ nop
/* 0234 */ nop
/* 0238 */ nop
/* 023C */ nop
