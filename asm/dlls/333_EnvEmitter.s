# DLL 333 (id 0x807C): EnvEmitter (objects: EnvEmitter)
# text 0x350, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   EnvEmitter_ctor
dll_dtor   EnvEmitter_dtor
dll_export EnvEmitter_setup  # 0
dll_export EnvEmitter_control  # 1
dll_export EnvEmitter_update  # 2
dll_export EnvEmitter_print  # 3
dll_export EnvEmitter_free  # 4
dll_export EnvEmitter_getModelFlags  # 5
dll_export EnvEmitter_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import bitTableGet, 0x14
got_import envFxActionStart, 0x18
got_import sqrtf, 0x1C
dll_gp_relocs
    .word EnvEmitter_setup
    .word EnvEmitter_control
dll_data_relocs
dll_got_end

dll_text

glabel EnvEmitter_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel EnvEmitter_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel EnvEmitter_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ addiu  $v1, $zero, -0x1
/* 002C */ sh     $zero, 0x0($a0)
/* 0030 */ lb     $t6, 0x18($a1)
/* 0034 */ lw     $v0, 0xB8($a0)
/* 0038 */ lw     $at, GOT_ro($gp)
/* 003C */ sll    $t7, $t6, 2
/* 0040 */ mtc1   $t7, $f4
/* 0044 */ nop
/* 0048 */ cvt.s.w $f6, $f4
/* 004C */ swc1   $f6, 0x0($v0)
/* 0050 */ lb     $t8, 0x19($a1)
/* 0054 */ sh     $t8, 0x14($v0)
/* 0058 */ lh     $t9, 0x1A($a1)
/* 005C */ sh     $t9, 0x16($v0)
/* 0060 */ lh     $t0, 0x1C($a1)
/* 0064 */ sw     $t0, 0x4($v0)
/* 0068 */ lh     $t1, 0x1E($a1)
/* 006C */ sw     $v1, 0xC($v0)
/* 0070 */ sw     $v1, 0x10($v0)
/* 0074 */ sw     $t1, 0x8($v0)
/* 0078 */ lwc1   $f8, %lo(ro_0)($at)
/* 007C */ sw     $zero, 0xDC($a0)
/* 0080 */ swc1   $f8, 0x8($a0)
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 1
glabel EnvEmitter_control
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x48
/* 009C */ sw     $s0, 0x18($sp)
/* 00A0 */ or     $s0, $a0, $zero
/* 00A4 */ sw     $ra, 0x24($sp)
/* 00A8 */ sw     $gp, 0x20($sp)
/* 00AC */ sw     $s1, 0x1C($sp)
/* 00B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00B4 */ lw     $s1, 0xB8($s0)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ beqz   $v0, .L2E0
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00CC */ lw     $a0, 0x4($s1)
/* 00D0 */ sw     $v0, 0x30($sp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x20($sp)
/* 00E0 */ sw     $v0, 0x2C($sp)
/* 00E4 */ lw     $a0, 0x8($s1)
/* 00E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $t6, 0x2C($sp)
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ lw     $a1, 0x30($sp)
/* 0100 */ bnez   $t6, .L148
/* 0104 */ sw     $v0, 0x28($sp)
/* 0108 */ lw     $t7, 0xDC($s0)
/* 010C */ addiu  $at, $zero, 0x1
/* 0110 */ bnel   $t7, $at, .L2E4
/* 0114 */ lw     $ra, 0x24($sp)
/* 0118 */ lwc1   $f4, 0x0($s1)
/* 011C */ lh     $a2, 0x16($s1)
/* 0120 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0124 */ trunc.w.s $f6, $f4
/* 0128 */ addiu  $a2, $a2, 0x2
/* 012C */ andi   $t8, $a2, 0xFFFF
/* 0130 */ or     $a2, $t8, $zero
/* 0134 */ mfc1   $a3, $f6
/* 0138 */ jalr   $t9
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ b      .L2E0
/* 0144 */ lw     $gp, 0x20($sp)
.L148:
/* 0148 */ lwc1   $f8, 0xC($s0)
/* 014C */ lwc1   $f10, 0xC($a1)
/* 0150 */ lw     $t9, GOT_sqrtf($gp)
/* 0154 */ sub.s  $f16, $f8, $f10
/* 0158 */ swc1   $f16, 0x38($sp)
/* 015C */ lwc1   $f4, 0x14($a1)
/* 0160 */ lwc1   $f18, 0x14($s0)
/* 0164 */ lwc1   $f16, 0x38($sp)
/* 0168 */ sw     $a1, 0x30($sp)
/* 016C */ sub.s  $f6, $f18, $f4
/* 0170 */ swc1   $f6, 0x40($sp)
/* 0174 */ lwc1   $f8, 0x40($sp)
/* 0178 */ mul.s  $f10, $f8, $f8
/* 017C */ nop
/* 0180 */ mul.s  $f18, $f16, $f16
/* 0184 */ jalr   $t9
/* 0188 */ add.s  $f12, $f10, $f18
/* 018C */ lwc1   $f2, 0x0($s1)
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ lw     $a1, 0x30($sp)
/* 0198 */ c.le.s $f0, $f2
/* 019C */ nop
/* 01A0 */ bc1fl  .L1F0
/* 01A4 */ c.lt.s $f2, $f0
/* 01A8 */ lw     $t0, 0xDC($s0)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ bnel   $t0, $zero, .L1F0
/* 01B4 */ c.lt.s $f2, $f0
/* 01B8 */ trunc.w.s $f4, $f2
/* 01BC */ lh     $t1, 0x16($s1)
/* 01C0 */ lbu    $t2, 0x2B($sp)
/* 01C4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 01C8 */ mfc1   $a3, $f4
/* 01CC */ addu   $a2, $t1, $t2
/* 01D0 */ andi   $t3, $a2, 0xFFFF
/* 01D4 */ jalr   $t9
/* 01D8 */ or     $a2, $t3, $zero
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ addiu  $t5, $zero, 0x1
/* 01E4 */ b      .L2D0
/* 01E8 */ sw     $t5, 0xDC($s0)
/* 01EC */ c.lt.s $f2, $f0
.L1F0:
/* 01F0 */ nop
/* 01F4 */ bc1fl  .L240
/* 01F8 */ c.le.s $f0, $f2
/* 01FC */ lw     $t6, 0xDC($s0)
/* 0200 */ addiu  $at, $zero, 0x1
/* 0204 */ bnel   $t6, $at, .L240
/* 0208 */ c.le.s $f0, $f2
/* 020C */ trunc.w.s $f6, $f2
/* 0210 */ lh     $a2, 0x16($s1)
/* 0214 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ addiu  $a2, $a2, 0x2
/* 0220 */ andi   $t7, $a2, 0xFFFF
/* 0224 */ mfc1   $a3, $f6
/* 0228 */ jalr   $t9
/* 022C */ or     $a2, $t7, $zero
/* 0230 */ lw     $gp, 0x20($sp)
/* 0234 */ b      .L2D0
/* 0238 */ sw     $zero, 0xDC($s0)
/* 023C */ c.le.s $f0, $f2
.L240:
/* 0240 */ nop
/* 0244 */ bc1fl  .L2D4
/* 0248 */ lw     $t8, 0x2C($sp)
/* 024C */ lw     $t9, 0xDC($s0)
/* 0250 */ addiu  $at, $zero, 0x1
/* 0254 */ lw     $t0, 0x28($sp)
/* 0258 */ bnel   $t9, $at, .L2D4
/* 025C */ lw     $t8, 0x2C($sp)
/* 0260 */ lw     $t1, 0x10($s1)
/* 0264 */ or     $a0, $s0, $zero
/* 0268 */ beql   $t0, $t1, .L2D4
/* 026C */ lw     $t8, 0x2C($sp)
/* 0270 */ trunc.w.s $f8, $f2
/* 0274 */ lh     $a2, 0x16($s1)
/* 0278 */ lw     $t9, GOT_envFxActionStart($gp)
/* 027C */ sw     $a1, 0x30($sp)
/* 0280 */ addiu  $a2, $a2, 0x2
/* 0284 */ andi   $t2, $a2, 0xFFFF
/* 0288 */ mfc1   $a3, $f8
/* 028C */ jalr   $t9
/* 0290 */ or     $a2, $t2, $zero
/* 0294 */ lwc1   $f16, 0x0($s1)
/* 0298 */ lw     $gp, 0x20($sp)
/* 029C */ lh     $t4, 0x16($s1)
/* 02A0 */ trunc.w.s $f10, $f16
/* 02A4 */ lbu    $t5, 0x2B($sp)
/* 02A8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 02AC */ lw     $a1, 0x30($sp)
/* 02B0 */ addu   $a2, $t4, $t5
/* 02B4 */ andi   $t6, $a2, 0xFFFF
/* 02B8 */ mfc1   $a3, $f10
/* 02BC */ or     $a2, $t6, $zero
/* 02C0 */ jalr   $t9
/* 02C4 */ or     $a0, $s0, $zero
/* 02C8 */ lw     $gp, 0x20($sp)
/* 02CC */ sw     $zero, 0xDC($s0)
.L2D0:
/* 02D0 */ lw     $t8, 0x2C($sp)
.L2D4:
/* 02D4 */ sw     $t8, 0xC($s1)
/* 02D8 */ lw     $t9, 0x28($sp)
/* 02DC */ sw     $t9, 0x10($s1)
.L2E0:
/* 02E0 */ lw     $ra, 0x24($sp)
.L2E4:
/* 02E4 */ lw     $s0, 0x18($sp)
/* 02E8 */ lw     $s1, 0x1C($sp)
/* 02EC */ jr     $ra
/* 02F0 */ addiu  $sp, $sp, 0x48

# export 2
glabel EnvEmitter_update
/* 02F4 */ sw     $a0, 0x0($sp)
/* 02F8 */ jr     $ra
/* 02FC */ nop

# export 3
glabel EnvEmitter_print
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ sw     $a1, 0x4($sp)
/* 0308 */ sw     $a2, 0x8($sp)
/* 030C */ sw     $a3, 0xC($sp)
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 4
glabel EnvEmitter_free
/* 0318 */ sw     $a0, 0x0($sp)
/* 031C */ sw     $a1, 0x4($sp)
/* 0320 */ jr     $ra
/* 0324 */ nop

# export 5
glabel EnvEmitter_getModelFlags
/* 0328 */ sw     $a0, 0x0($sp)
/* 032C */ or     $v0, $zero, $zero
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 6
glabel EnvEmitter_getStateSize
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ sw     $a1, 0x4($sp)
/* 0340 */ addiu  $v0, $zero, 0x18
/* 0344 */ jr     $ra
/* 0348 */ nop
/* 034C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
