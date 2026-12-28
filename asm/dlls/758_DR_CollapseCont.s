# DLL 758 (id 0x8225): DR_CollapseCont (objects: DR_CollapseCont)
# text 0x330, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_CollapseCont_ctor
dll_dtor   DR_CollapseCont_dtor
dll_export DR_CollapseCont_setup  # 0
dll_export DR_CollapseCont_control  # 1
dll_export DR_CollapseCont_update  # 2
dll_export DR_CollapseCont_print  # 3
dll_export DR_CollapseCont_free  # 4
dll_export DR_CollapseCont_getModelFlags  # 5
dll_export DR_CollapseCont_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import func_800155C4, 0x14
got_import func_80058680, 0x18
got_import D_8008C9C4, 0x1C
got_import D_8008C950, 0x20
got_import func_80014670, 0x24
got_import func_80060B20, 0x28
dll_gp_relocs
    .word DR_CollapseCont_control
dll_data_relocs
dll_got_end

dll_text

glabel DR_CollapseCont_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_CollapseCont_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_CollapseCont_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x19($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($v0)
/* 002C */ lh     $t8, 0x1A($a1)
/* 0030 */ bnel   $t8, $zero, .L44
/* 0034 */ lhu    $t0, 0xB0($a0)
/* 0038 */ addiu  $t9, $zero, 0x40
/* 003C */ sh     $t9, 0x1A($a1)
/* 0040 */ lhu    $t0, 0xB0($a0)
.L44:
/* 0044 */ ori    $t1, $t0, 0x2000
/* 0048 */ sh     $t1, 0xB0($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel DR_CollapseCont_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x60
/* 0064 */ sw     $s0, 0x20($sp)
/* 0068 */ or     $s0, $a0, $zero
/* 006C */ sw     $ra, 0x2C($sp)
/* 0070 */ sw     $gp, 0x28($sp)
/* 0074 */ sw     $s1, 0x24($sp)
/* 0078 */ lw     $t9, GOT_func_80023914($gp)
/* 007C */ lw     $t6, 0x4C($s0)
/* 0080 */ lw     $s1, 0xB8($s0)
/* 0084 */ jalr   $t9
/* 0088 */ sw     $t6, 0x58($sp)
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ lw     $t7, 0x58($sp)
/* 0094 */ sw     $v0, 0x54($sp)
/* 0098 */ lw     $t9, GOT_func_800155C4($gp)
/* 009C */ or     $a0, $zero, $zero
/* 00A0 */ lh     $a1, 0x1A($t7)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ bnez   $v0, .L1FC
/* 00B0 */ lw     $gp, 0x28($sp)
/* 00B4 */ lw     $v0, 0x54($sp)
/* 00B8 */ addiu  $t8, $sp, 0x38
/* 00BC */ or     $a0, $s0, $zero
/* 00C0 */ lwc1   $f4, 0xC($v0)
/* 00C4 */ swc1   $f4, 0xC($s0)
/* 00C8 */ lwc1   $f6, 0x10($v0)
/* 00CC */ lw     $a1, 0xC($s0)
/* 00D0 */ swc1   $f6, 0x10($s0)
/* 00D4 */ lwc1   $f8, 0x14($v0)
/* 00D8 */ lw     $a2, 0x10($s0)
/* 00DC */ swc1   $f8, 0x14($s0)
/* 00E0 */ lw     $t9, GOT_func_80058680($gp)
/* 00E4 */ lw     $a3, 0x14($s0)
/* 00E8 */ sw     $zero, 0x14($sp)
/* 00EC */ jalr   $t9
/* 00F0 */ sw     $t8, 0x10($sp)
/* 00F4 */ lui    $at, 0xC28C
/* 00F8 */ mtc1   $at, $f0
/* 00FC */ lwc1   $f2, 0x38($sp)
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ lui    $at, 0x428C
/* 0108 */ c.lt.s $f2, $f0
/* 010C */ nop
/* 0110 */ bc1fl  .L124
/* 0114 */ mtc1   $at, $f12
/* 0118 */ b      .L148
/* 011C */ swc1   $f0, 0x38($sp)
/* 0120 */ mtc1   $at, $f12
.L124:
/* 0124 */ nop
/* 0128 */ c.lt.s $f12, $f2
/* 012C */ nop
/* 0130 */ bc1fl  .L144
/* 0134 */ mov.s  $f0, $f2
/* 0138 */ b      .L144
/* 013C */ mov.s  $f0, $f12
/* 0140 */ mov.s  $f0, $f2
.L144:
/* 0144 */ swc1   $f0, 0x38($sp)
.L148:
/* 0148 */ lwc1   $f10, 0x10($s0)
/* 014C */ lwc1   $f16, 0x38($sp)
/* 0150 */ sub.s  $f18, $f10, $f16
/* 0154 */ swc1   $f18, 0x10($s0)
/* 0158 */ lwc1   $f4, 0x10($s0)
/* 015C */ lw     $t9, 0x58($sp)
/* 0160 */ swc1   $f4, 0x4C($sp)
/* 0164 */ lh     $a1, 0x1C($t9)
/* 0168 */ lw     $t9, GOT_func_800155C4($gp)
/* 016C */ negu   $a0, $a1
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ mtc1   $v0, $f6
/* 017C */ lw     $t0, 0x54($sp)
/* 0180 */ lw     $gp, 0x28($sp)
/* 0184 */ cvt.s.w $f8, $f6
/* 0188 */ lwc1   $f10, 0xC($t0)
/* 018C */ lw     $t1, 0x58($sp)
/* 0190 */ lw     $t9, GOT_func_800155C4($gp)
/* 0194 */ add.s  $f16, $f8, $f10
/* 0198 */ swc1   $f16, 0x48($sp)
/* 019C */ lh     $a1, 0x1C($t1)
/* 01A0 */ jalr   $t9
/* 01A4 */ negu   $a0, $a1
/* 01A8 */ mtc1   $v0, $f18
/* 01AC */ lw     $t2, 0x54($sp)
/* 01B0 */ lw     $gp, 0x28($sp)
/* 01B4 */ cvt.s.w $f4, $f18
/* 01B8 */ lwc1   $f6, 0x14($t2)
/* 01BC */ lw     $t4, GOT_D_8008C9C4($gp)
/* 01C0 */ addiu  $t3, $zero, -0x1
/* 01C4 */ sw     $t3, 0x10($sp)
/* 01C8 */ lw     $t4, 0x0($t4)
/* 01CC */ add.s  $f8, $f4, $f6
/* 01D0 */ sw     $zero, 0x14($sp)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ addiu  $a1, $zero, 0x67C
/* 01DC */ swc1   $f8, 0x50($sp)
/* 01E0 */ lw     $t5, 0x0($t4)
/* 01E4 */ addiu  $a2, $sp, 0x3C
/* 01E8 */ addiu  $a3, $zero, 0x2
/* 01EC */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x28($sp)
.L1FC:
/* 01FC */ lh     $t7, 0x2($s1)
/* 0200 */ bltz   $t7, .L2AC
/* 0204 */ nop
/* 0208 */ lw     $t0, GOT_D_8008C950($gp)
/* 020C */ lh     $t8, 0x0($s1)
/* 0210 */ lbu    $t0, 0x0($t0)
/* 0214 */ subu   $t1, $t8, $t0
/* 0218 */ sh     $t1, 0x0($s1)
/* 021C */ lh     $t2, 0x0($s1)
/* 0220 */ bgez   $t2, .L2AC
/* 0224 */ nop
/* 0228 */ lw     $t9, GOT_func_80014670($gp)
/* 022C */ lw     $t3, 0x58($sp)
/* 0230 */ addiu  $a1, $zero, 0x1
/* 0234 */ jalr   $t9
/* 0238 */ lh     $a0, 0x1E($t3)
/* 023C */ lbu    $t5, 0x2($s1)
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ addiu  $a0, $zero, 0x692
/* 0248 */ ori    $t9, $t5, 0x80
/* 024C */ sb     $t9, 0x2($s1)
/* 0250 */ lw     $t9, GOT_func_80014670($gp)
/* 0254 */ addiu  $a1, $zero, 0x1
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ addiu  $a0, $zero, 0x694
/* 0268 */ addiu  $a1, $zero, 0x1
/* 026C */ lw     $t9, GOT_func_80014670($gp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x28($sp)
/* 027C */ addiu  $a0, $zero, 0x695
/* 0280 */ addiu  $a1, $zero, 0x1
/* 0284 */ lw     $t9, GOT_func_80014670($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x28($sp)
/* 0294 */ addiu  $a0, $zero, 0x696
/* 0298 */ addiu  $a1, $zero, 0x1
/* 029C */ lw     $t9, GOT_func_80014670($gp)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x28($sp)
.L2AC:
/* 02AC */ lw     $t9, GOT_func_80060B20($gp)
/* 02B0 */ lw     $a0, GOT_ro($gp)
/* 02B4 */ lh     $a1, 0x0($s1)
/* 02B8 */ jalr   $t9
/* 02BC */ addiu  $a0, $a0, %lo(ro_0)
/* 02C0 */ lw     $gp, 0x28($sp)
/* 02C4 */ lw     $ra, 0x2C($sp)
/* 02C8 */ lw     $s0, 0x20($sp)
/* 02CC */ lw     $s1, 0x24($sp)
/* 02D0 */ jr     $ra
/* 02D4 */ addiu  $sp, $sp, 0x60

# export 2
glabel DR_CollapseCont_update
/* 02D8 */ sw     $a0, 0x0($sp)
/* 02DC */ jr     $ra
/* 02E0 */ nop

# export 3
glabel DR_CollapseCont_print
/* 02E4 */ sw     $a0, 0x0($sp)
/* 02E8 */ sw     $a1, 0x4($sp)
/* 02EC */ sw     $a2, 0x8($sp)
/* 02F0 */ sw     $a3, 0xC($sp)
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 4
glabel DR_CollapseCont_free
/* 02FC */ sw     $a0, 0x0($sp)
/* 0300 */ sw     $a1, 0x4($sp)
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 5
glabel DR_CollapseCont_getModelFlags
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ or     $v0, $zero, $zero
/* 0314 */ jr     $ra
/* 0318 */ nop

# export 6
glabel DR_CollapseCont_getStateSize
/* 031C */ sw     $a0, 0x0($sp)
/* 0320 */ sw     $a1, 0x4($sp)
/* 0324 */ addiu  $v0, $zero, 0x4
/* 0328 */ jr     $ra
/* 032C */ nop

dll_rodata
ro_0:
    .asciz " COLL TIMER %i "
    .balign 4
