# DLL 770 (id 0x8231): SPScarab (objects: SPScarab)
# text 0x480, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SPScarab_ctor
dll_dtor   SPScarab_dtor
dll_export SPScarab_setup  # 0
dll_export SPScarab_control  # 1
dll_export SPScarab_update  # 2
dll_export SPScarab_print  # 3
dll_export SPScarab_free  # 4
dll_export SPScarab_getModelFlags  # 5
dll_export SPScarab_getStateSize  # 6
dll_header_end

dll_got
got_import func_80016110, 0x10
got_import func_80016144, 0x14
got_import func_800155C4, 0x18
got_import D_8008C958, 0x1C
got_import func_800239C0, 0x20
got_import func_80059C40, 0x24
got_import func_80016820, 0x28
got_import func_800160E0, 0x2C
got_import func_80023914, 0x30
got_import func_800162C8, 0x34
got_import D_8008C9A4, 0x38
got_import D_8008C9C4, 0x3C
dll_gp_relocs
    .word SPScarab_setup
    .word SPScarab_control
dll_data_relocs
dll_got_end

dll_text

glabel SPScarab_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SPScarab_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SPScarab_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a0, $zero
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ sw     $ra, 0x1C($sp)
/* 003C */ sw     $gp, 0x18($sp)
/* 0040 */ sw     $a0, 0x28($sp)
/* 0044 */ lw     $t6, 0xB8($a2)
/* 0048 */ sw     $t6, 0x24($sp)
/* 004C */ lhu    $t7, 0xB0($a2)
/* 0050 */ ori    $t8, $t7, 0x6000
/* 0054 */ sh     $t8, 0xB0($a2)
/* 0058 */ lb     $t9, 0x18($s0)
/* 005C */ sll    $t0, $t9, 8
/* 0060 */ sh     $t0, 0x0($a2)
/* 0064 */ lw     $t9, GOT_func_80016110($gp)
/* 0068 */ lh     $a0, 0x0($a2)
/* 006C */ sw     $a2, 0x28($sp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $a2, 0x28($sp)
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ neg.s  $f4, $f0
/* 0084 */ lh     $a0, 0x0($a2)
/* 0088 */ swc1   $f4, 0x24($a2)
/* 008C */ lw     $t9, GOT_func_80016144($gp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $a2, 0x28($sp)
/* 009C */ neg.s  $f6, $f0
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ swc1   $f6, 0x2C($a2)
/* 00A8 */ lb     $t1, 0x19($s0)
/* 00AC */ or     $a0, $zero, $zero
/* 00B0 */ addiu  $a1, $zero, 0x64
/* 00B4 */ sb     $t1, 0xAD($a2)
/* 00B8 */ lh     $t2, 0x1A($s0)
/* 00BC */ lw     $t3, 0x24($sp)
/* 00C0 */ mtc1   $t2, $f8
/* 00C4 */ nop
/* 00C8 */ cvt.s.w $f10, $f8
/* 00CC */ swc1   $f10, 0x0($t3)
/* 00D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ mtc1   $v0, $f16
/* 00E0 */ lui    $at, 0x42C8
/* 00E4 */ mtc1   $at, $f4
/* 00E8 */ cvt.s.w $f18, $f16
/* 00EC */ lw     $gp, 0x18($sp)
/* 00F0 */ lw     $t4, 0x24($sp)
/* 00F4 */ addiu  $t6, $zero, -0x1
/* 00F8 */ lw     $at, GOT_ro($gp)
/* 00FC */ div.s  $f6, $f18, $f4
/* 0100 */ lwc1   $f8, %lo(ro_0)($at)
/* 0104 */ add.s  $f10, $f6, $f8
/* 0108 */ swc1   $f10, 0x4($t4)
/* 010C */ lw     $t5, 0x14($s0)
/* 0110 */ sw     $t5, 0x8($t4)
/* 0114 */ sw     $t6, 0x14($s0)
/* 0118 */ lw     $ra, 0x1C($sp)
/* 011C */ lw     $s0, 0x14($sp)
/* 0120 */ jr     $ra
/* 0124 */ addiu  $sp, $sp, 0x28

# export 1
glabel SPScarab_control
/* 0128 */ lui    $gp, 0x0
/* 012C */ ori    $gp, $gp, 0x0
/* 0130 */ nop
/* 0134 */ addiu  $sp, $sp, -0xB0
/* 0138 */ sw     $s0, 0x2C($sp)
/* 013C */ or     $s0, $a0, $zero
/* 0140 */ sw     $ra, 0x34($sp)
/* 0144 */ sw     $gp, 0x30($sp)
/* 0148 */ lw     $v0, 0xB8($s0)
/* 014C */ lwc1   $f6, 0x10($s0)
/* 0150 */ lwc1   $f4, 0x0($v0)
/* 0154 */ c.lt.s $f4, $f6
/* 0158 */ nop
/* 015C */ bc1fl  .L188
/* 0160 */ lwc1   $f2, 0x4($v0)
/* 0164 */ lw     $at, GOT_ro($gp)
/* 0168 */ lwc1   $f18, 0x28($s0)
/* 016C */ lwc1   $f8, %lo(ro_4)($at)
/* 0170 */ lw     $at, GOT_D_8008C958($gp)
/* 0174 */ lwc1   $f10, 0x0($at)
/* 0178 */ mul.s  $f16, $f8, $f10
/* 017C */ sub.s  $f4, $f18, $f16
/* 0180 */ swc1   $f4, 0x28($s0)
/* 0184 */ lwc1   $f2, 0x4($v0)
.L188:
/* 0188 */ lwc1   $f6, 0x24($s0)
/* 018C */ lw     $at, GOT_D_8008C958($gp)
/* 0190 */ lwc1   $f18, 0x28($s0)
/* 0194 */ mul.s  $f8, $f6, $f2
/* 0198 */ lwc1   $f0, 0x0($at)
/* 019C */ lwc1   $f4, 0x2C($s0)
/* 01A0 */ lw     $t9, GOT_func_800239C0($gp)
/* 01A4 */ sw     $v0, 0xAC($sp)
/* 01A8 */ or     $a0, $s0, $zero
/* 01AC */ mul.s  $f10, $f8, $f0
/* 01B0 */ nop
/* 01B4 */ mul.s  $f16, $f18, $f0
/* 01B8 */ nop
/* 01BC */ mul.s  $f6, $f4, $f2
/* 01C0 */ mfc1   $a1, $f10
/* 01C4 */ mfc1   $a2, $f16
/* 01C8 */ mul.s  $f8, $f6, $f0
/* 01CC */ mfc1   $a3, $f8
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $t6, 0xAC($sp)
/* 01DC */ lwc1   $f10, 0x10($s0)
/* 01E0 */ lw     $gp, 0x30($sp)
/* 01E4 */ lwc1   $f0, 0x0($t6)
/* 01E8 */ addiu  $a0, $s0, 0x80
/* 01EC */ addiu  $a1, $s0, 0xC
/* 01F0 */ c.lt.s $f10, $f0
/* 01F4 */ lui    $a2, 0x4040
/* 01F8 */ or     $a3, $zero, $zero
/* 01FC */ addiu  $t7, $sp, 0x58
/* 0200 */ bc1f   .L214
/* 0204 */ addiu  $t8, $zero, 0x8
/* 0208 */ mtc1   $zero, $f18
/* 020C */ swc1   $f0, 0x10($s0)
/* 0210 */ swc1   $f18, 0x28($s0)
.L214:
/* 0214 */ addiu  $t9, $zero, -0x1
/* 0218 */ sw     $t9, 0x1C($sp)
/* 021C */ lw     $t9, GOT_func_80059C40($gp)
/* 0220 */ addiu  $t0, $zero, 0xFF
/* 0224 */ sw     $t0, 0x20($sp)
/* 0228 */ sw     $t7, 0x10($sp)
/* 022C */ sw     $s0, 0x14($sp)
/* 0230 */ sw     $t8, 0x18($sp)
/* 0234 */ jalr   $t9
/* 0238 */ sw     $zero, 0x24($sp)
/* 023C */ beqz   $v0, .L28C
/* 0240 */ lw     $gp, 0x30($sp)
/* 0244 */ lw     $t9, GOT_func_80016820($gp)
/* 0248 */ addiu  $a0, $sp, 0x74
/* 024C */ addiu  $a1, $s0, 0x24
/* 0250 */ jalr   $t9
/* 0254 */ addiu  $a2, $sp, 0x4C
/* 0258 */ lwc1   $f16, 0x4C($sp)
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ swc1   $f16, 0x24($s0)
/* 0264 */ lwc1   $f4, 0x54($sp)
/* 0268 */ lwc1   $f12, 0x24($s0)
/* 026C */ swc1   $f4, 0x2C($s0)
/* 0270 */ lw     $t9, GOT_func_800160E0($gp)
/* 0274 */ lwc1   $f14, 0x2C($s0)
/* 0278 */ neg.s  $f12, $f12
/* 027C */ jalr   $t9
/* 0280 */ neg.s  $f14, $f14
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ sh     $v0, 0x0($s0)
.L28C:
/* 028C */ lw     $t9, GOT_func_80023914($gp)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x30($sp)
/* 029C */ addiu  $a0, $v0, 0x18
/* 02A0 */ addiu  $a1, $s0, 0x18
/* 02A4 */ lw     $t9, GOT_func_800162C8($gp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lui    $at, 0x42C8
/* 02B4 */ mtc1   $at, $f6
/* 02B8 */ lw     $gp, 0x30($sp)
/* 02BC */ c.lt.s $f0, $f6
/* 02C0 */ nop
/* 02C4 */ bc1fl  .L40C
/* 02C8 */ lw     $ra, 0x34($sp)
/* 02CC */ lw     $t1, GOT_D_8008C9A4($gp)
/* 02D0 */ sw     $zero, 0x10($sp)
/* 02D4 */ sw     $zero, 0x14($sp)
/* 02D8 */ lw     $t1, 0x0($t1)
/* 02DC */ sw     $zero, 0x18($sp)
/* 02E0 */ or     $a0, $s0, $zero
/* 02E4 */ lw     $t2, 0x0($t1)
/* 02E8 */ addiu  $a1, $zero, 0x6CA
/* 02EC */ addiu  $a2, $zero, 0x7F
/* 02F0 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 02F4 */ or     $a3, $zero, $zero
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x30($sp)
/* 0304 */ addiu  $t3, $zero, -0x1
/* 0308 */ sw     $t3, 0x10($sp)
/* 030C */ lw     $t4, GOT_D_8008C9C4($gp)
/* 0310 */ sw     $zero, 0x14($sp)
/* 0314 */ or     $a0, $s0, $zero
/* 0318 */ lw     $t4, 0x0($t4)
/* 031C */ addiu  $a1, $zero, 0x51A
/* 0320 */ or     $a2, $zero, $zero
/* 0324 */ lw     $t5, 0x0($t4)
/* 0328 */ addiu  $a3, $zero, 0x1
/* 032C */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ addiu  $t6, $zero, -0x1
/* 0340 */ sw     $t6, 0x10($sp)
/* 0344 */ lw     $t7, GOT_D_8008C9C4($gp)
/* 0348 */ sw     $zero, 0x14($sp)
/* 034C */ or     $a0, $s0, $zero
/* 0350 */ lw     $t7, 0x0($t7)
/* 0354 */ addiu  $a1, $zero, 0x51A
/* 0358 */ or     $a2, $zero, $zero
/* 035C */ lw     $t8, 0x0($t7)
/* 0360 */ addiu  $a3, $zero, 0x1
/* 0364 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ addiu  $t0, $zero, -0x1
/* 0378 */ sw     $t0, 0x10($sp)
/* 037C */ lw     $t1, GOT_D_8008C9C4($gp)
/* 0380 */ sw     $zero, 0x14($sp)
/* 0384 */ or     $a0, $s0, $zero
/* 0388 */ lw     $t1, 0x0($t1)
/* 038C */ addiu  $a1, $zero, 0x51A
/* 0390 */ or     $a2, $zero, $zero
/* 0394 */ lw     $t2, 0x0($t1)
/* 0398 */ addiu  $a3, $zero, 0x1
/* 039C */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lhu    $t3, 0xB0($s0)
/* 03AC */ lh     $t5, 0x6($s0)
/* 03B0 */ lb     $v1, 0xAD($s0)
/* 03B4 */ lw     $gp, 0x30($sp)
/* 03B8 */ ori    $t4, $t3, 0x8000
/* 03BC */ ori    $t6, $t5, 0x4000
/* 03C0 */ sh     $t4, 0xB0($s0)
/* 03C4 */ bnez   $v1, .L3D4
/* 03C8 */ sh     $t6, 0x6($s0)
/* 03CC */ b      .L3D8
/* 03D0 */ or     $a1, $zero, $zero
.L3D4:
/* 03D4 */ addiu  $a1, $zero, 0x1
.L3D8:
/* 03D8 */ bnez   $v1, .L3E8
/* 03DC */ lw     $t7, 0xAC($sp)
/* 03E0 */ b      .L3EC
/* 03E4 */ addiu  $a2, $zero, 0x1
.L3E8:
/* 03E8 */ or     $a2, $zero, $zero
.L3EC:
/* 03EC */ lw     $a0, 0x8($t7)
/* 03F0 */ lw     $t8, 0x68($a0)
/* 03F4 */ lw     $t0, 0x0($t8)
/* 03F8 */ lw     $t9, 0x50($t0)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x30($sp)
/* 0408 */ lw     $ra, 0x34($sp)
.L40C:
/* 040C */ lw     $s0, 0x2C($sp)
/* 0410 */ addiu  $sp, $sp, 0xB0
/* 0414 */ jr     $ra
/* 0418 */ nop

# export 2
glabel SPScarab_update
/* 041C */ sw     $a0, 0x0($sp)
/* 0420 */ jr     $ra
/* 0424 */ nop

# export 3
glabel SPScarab_print
/* 0428 */ sw     $a0, 0x0($sp)
/* 042C */ sw     $a1, 0x4($sp)
/* 0430 */ sw     $a2, 0x8($sp)
/* 0434 */ sw     $a3, 0xC($sp)
/* 0438 */ jr     $ra
/* 043C */ nop

# export 4
glabel SPScarab_free
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ sw     $a1, 0x4($sp)
/* 0448 */ jr     $ra
/* 044C */ nop

# export 5
glabel SPScarab_getModelFlags
/* 0450 */ sw     $a0, 0x0($sp)
/* 0454 */ or     $v0, $zero, $zero
/* 0458 */ jr     $ra
/* 045C */ nop

# export 6
glabel SPScarab_getStateSize
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ sw     $a1, 0x4($sp)
/* 0468 */ addiu  $v0, $zero, 0xC
/* 046C */ jr     $ra
/* 0470 */ nop
/* 0474 */ nop
/* 0478 */ nop
/* 047C */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
