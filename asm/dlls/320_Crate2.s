# DLL 320 (id 0x806F): Crate2 (objects: Crate2)
# text 0x500, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Crate2_ctor
dll_dtor   Crate2_dtor
dll_export Crate2_setup  # 0
dll_export Crate2_control  # 1
dll_export Crate2_update  # 2
dll_export Crate2_print  # 3
dll_export Crate2_free  # 4
dll_export Crate2_getModelFlags  # 5
dll_export Crate2_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_800147EC, 0x14
got_import func_80025F40, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_80023A18, 0x20
got_import func_80014670, 0x24
got_import func_80031238, 0x28
got_import func_80036F6C, 0x2C
got_import func_80035000, 0x30
got_import dllFree, 0x34
dll_gp_relocs
    .word Crate2_setup
    .word Crate2_control
    .word Crate2_print
    .word Crate2_free
dll_data_relocs
dll_got_end

dll_text

glabel Crate2_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Crate2_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Crate2_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ lw     $at, GOT_ro($gp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a0, $zero
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a0, 0x28($sp)
/* 0040 */ or     $a3, $a1, $zero
/* 0044 */ lwc1   $f2, %lo(ro_0)($at)
/* 0048 */ lw     $t6, 0xB8($a2)
/* 004C */ lui    $at, 0x4F80
/* 0050 */ addiu  $a0, $zero, 0x1003
/* 0054 */ sw     $t6, 0x24($sp)
/* 0058 */ lbu    $t7, 0x18($a3)
/* 005C */ lhu    $t4, 0xB0($a2)
/* 0060 */ addiu  $a1, $zero, 0x1
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($a2)
/* 006C */ lbu    $t9, 0x19($a3)
/* 0070 */ ori    $t5, $t4, 0x2000
/* 0074 */ sll    $t0, $t9, 8
/* 0078 */ sh     $t0, 0x2($a2)
/* 007C */ lbu    $t1, 0x1A($a3)
/* 0080 */ sll    $t2, $t1, 8
/* 0084 */ sh     $t2, 0x4($a2)
/* 0088 */ lbu    $t3, 0x1B($a3)
/* 008C */ sh     $t5, 0xB0($a2)
/* 0090 */ sb     $t3, 0xAD($a2)
/* 0094 */ lbu    $t6, 0x1E($a3)
/* 0098 */ mtc1   $t6, $f4
/* 009C */ bgez   $t6, .LB0
/* 00A0 */ cvt.s.w $f6, $f4
/* 00A4 */ mtc1   $at, $f8
/* 00A8 */ nop
/* 00AC */ add.s  $f6, $f6, $f8
.LB0:
/* 00B0 */ lui    $at, 0x3C80
/* 00B4 */ mtc1   $at, $f10
/* 00B8 */ nop
/* 00BC */ mul.s  $f0, $f6, $f10
/* 00C0 */ c.lt.s $f0, $f2
/* 00C4 */ nop
/* 00C8 */ bc1f   .LD4
/* 00CC */ nop
/* 00D0 */ mov.s  $f0, $f2
.LD4:
/* 00D4 */ lw     $t9, GOT_dllLoad($gp)
/* 00D8 */ sw     $a2, 0x28($sp)
/* 00DC */ sw     $a3, 0x2C($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ swc1   $f0, 0x20($sp)
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ lw     $a2, 0x28($sp)
/* 00F0 */ lw     $a3, 0x2C($sp)
/* 00F4 */ lw     $at, GOT_data($gp)
/* 00F8 */ lwc1   $f0, 0x20($sp)
/* 00FC */ sw     $v0, %lo(data_0)($at)
/* 0100 */ lw     $v1, 0x64($a2)
/* 0104 */ beql   $v1, $zero, .L148
/* 0108 */ lw     $t2, 0x24($sp)
/* 010C */ lw     $t7, 0x30($v1)
/* 0110 */ lui    $at, 0x3F00
/* 0114 */ mtc1   $at, $f8
/* 0118 */ ori    $t8, $t7, 0x810
/* 011C */ sw     $t8, 0x30($v1)
/* 0120 */ lw     $t9, 0x50($a2)
/* 0124 */ lw     $t0, 0x64($a2)
/* 0128 */ lwc1   $f16, 0x0($t9)
/* 012C */ mul.s  $f18, $f16, $f0
/* 0130 */ swc1   $f18, 0x0($t0)
/* 0134 */ lw     $v1, 0x64($a2)
/* 0138 */ lwc1   $f4, 0x0($v1)
/* 013C */ mul.s  $f6, $f4, $f8
/* 0140 */ swc1   $f6, 0x2C($v1)
/* 0144 */ lw     $t2, 0x24($sp)
.L148:
/* 0148 */ addiu  $t1, $zero, 0x2
/* 014C */ sb     $t1, 0x1($t2)
/* 0150 */ lw     $t9, GOT_func_800147EC($gp)
/* 0154 */ lh     $a0, 0x1C($a3)
/* 0158 */ swc1   $f0, 0x20($sp)
/* 015C */ jalr   $t9
/* 0160 */ sw     $a2, 0x28($sp)
/* 0164 */ lw     $t3, 0x24($sp)
/* 0168 */ lw     $a2, 0x28($sp)
/* 016C */ lwc1   $f0, 0x20($sp)
/* 0170 */ lw     $gp, 0x18($sp)
/* 0174 */ sb     $v0, 0x0($t3)
/* 0178 */ lw     $t4, 0x50($a2)
/* 017C */ lw     $v1, 0x54($a2)
/* 0180 */ lwc1   $f10, 0x4($t4)
/* 0184 */ mul.s  $f16, $f10, $f0
/* 0188 */ swc1   $f16, 0x8($a2)
/* 018C */ lh     $t5, 0x52($v1)
/* 0190 */ mtc1   $t5, $f18
/* 0194 */ nop
/* 0198 */ cvt.s.w $f4, $f18
/* 019C */ mul.s  $f8, $f4, $f0
/* 01A0 */ trunc.w.s $f6, $f8
/* 01A4 */ mfc1   $t7, $f6
/* 01A8 */ nop
/* 01AC */ sh     $t7, 0x52($v1)
/* 01B0 */ lw     $ra, 0x1C($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ addiu  $sp, $sp, 0x28

# export 1
glabel Crate2_control
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ addiu  $sp, $sp, -0x50
/* 01CC */ sw     $s0, 0x24($sp)
/* 01D0 */ or     $s0, $a0, $zero
/* 01D4 */ sw     $ra, 0x2C($sp)
/* 01D8 */ sw     $gp, 0x28($sp)
/* 01DC */ lw     $v1, 0xB8($s0)
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ or     $a1, $zero, $zero
/* 01E8 */ lb     $t6, 0x0($v1)
/* 01EC */ beqz   $t6, .L204
/* 01F0 */ nop
/* 01F4 */ lbu    $t7, 0xAF($s0)
/* 01F8 */ ori    $t8, $t7, 0x8
/* 01FC */ b      .L3C0
/* 0200 */ sb     $t8, 0xAF($s0)
.L204:
/* 0204 */ lw     $t9, GOT_func_80025F40($gp)
/* 0208 */ or     $a2, $zero, $zero
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ jalr   $t9
/* 0214 */ sw     $v1, 0x48($sp)
/* 0218 */ lw     $gp, 0x28($sp)
/* 021C */ beqz   $v0, .L29C
/* 0220 */ lw     $v1, 0x48($sp)
/* 0224 */ lb     $t9, 0x1($v1)
/* 0228 */ addiu  $t0, $t9, -0x1
/* 022C */ sb     $t0, 0x1($v1)
/* 0230 */ lb     $t1, 0x1($v1)
/* 0234 */ blezl  $t1, .L2A0
/* 0238 */ lb     $t6, 0x1($v1)
/* 023C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0240 */ sw     $zero, 0x10($sp)
/* 0244 */ sw     $zero, 0x14($sp)
/* 0248 */ lw     $t2, 0x0($t2)
/* 024C */ sw     $zero, 0x18($sp)
/* 0250 */ sw     $v1, 0x48($sp)
/* 0254 */ lw     $t3, 0x0($t2)
/* 0258 */ or     $a0, $s0, $zero
/* 025C */ addiu  $a1, $zero, 0x372
/* 0260 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0264 */ addiu  $a2, $zero, 0x7F
/* 0268 */ or     $a3, $zero, $zero
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x28($sp)
/* 0278 */ lw     $v1, 0x48($sp)
/* 027C */ addiu  $t5, $zero, 0x2
/* 0280 */ lw     $t9, GOT_func_80023A18($gp)
/* 0284 */ lb     $t4, 0x1($v1)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ jalr   $t9
/* 0290 */ subu   $a1, $t5, $t4
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ lw     $v1, 0x48($sp)
.L29C:
/* 029C */ lb     $t6, 0x1($v1)
.L2A0:
/* 02A0 */ bgtzl  $t6, .L3C4
/* 02A4 */ lw     $ra, 0x2C($sp)
/* 02A8 */ lw     $t7, 0x4C($s0)
/* 02AC */ addiu  $t8, $zero, 0x1
/* 02B0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02B4 */ sw     $t7, 0x40($sp)
/* 02B8 */ sb     $t8, 0x0($v1)
/* 02BC */ lw     $v0, 0x54($s0)
/* 02C0 */ or     $a0, $s0, $zero
/* 02C4 */ addiu  $a1, $zero, 0x371
/* 02C8 */ lh     $t0, 0x58($v0)
/* 02CC */ addiu  $a2, $zero, 0x7F
/* 02D0 */ or     $a3, $zero, $zero
/* 02D4 */ andi   $t1, $t0, 0xFFFE
/* 02D8 */ sh     $t1, 0x58($v0)
/* 02DC */ lw     $t2, 0x0($t2)
/* 02E0 */ sw     $zero, 0x18($sp)
/* 02E4 */ sw     $zero, 0x14($sp)
/* 02E8 */ sw     $zero, 0x10($sp)
/* 02EC */ lw     $t3, 0x0($t2)
/* 02F0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $t5, 0x40($sp)
/* 0300 */ addiu  $at, $zero, -0x1
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ lh     $a0, 0x1C($t5)
/* 030C */ beq    $a0, $at, .L328
/* 0310 */ nop
/* 0314 */ lw     $t9, GOT_func_80014670($gp)
/* 0318 */ addiu  $a1, $zero, 0x1
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
.L328:
/* 0328 */ lw     $t9, GOT_func_80031238($gp)
/* 032C */ lui    $at, 0x4248
/* 0330 */ mtc1   $at, $f4
/* 0334 */ addiu  $a0, $zero, 0x5
/* 0338 */ or     $a1, $s0, $zero
/* 033C */ addiu  $a2, $sp, 0x3C
/* 0340 */ jalr   $t9
/* 0344 */ swc1   $f4, 0x3C($sp)
/* 0348 */ beqz   $v0, .L388
/* 034C */ lw     $gp, 0x28($sp)
/* 0350 */ lwc1   $f0, 0xC($s0)
/* 0354 */ lui    $at, 0x4170
/* 0358 */ mtc1   $at, $f8
/* 035C */ swc1   $f0, 0x18($v0)
/* 0360 */ swc1   $f0, 0xC($v0)
/* 0364 */ lwc1   $f6, 0x10($s0)
/* 0368 */ add.s  $f0, $f6, $f8
/* 036C */ swc1   $f0, 0x1C($v0)
/* 0370 */ swc1   $f0, 0x10($v0)
/* 0374 */ lwc1   $f0, 0x14($s0)
/* 0378 */ swc1   $f0, 0x20($v0)
/* 037C */ swc1   $f0, 0x14($v0)
/* 0380 */ lh     $t4, 0x0($s0)
/* 0384 */ sh     $t4, 0x0($v0)
.L388:
/* 0388 */ lw     $t7, GOT_data($gp)
/* 038C */ addiu  $t6, $zero, -0x1
/* 0390 */ sw     $t6, 0x10($sp)
/* 0394 */ lw     $t7, %lo(data_0)($t7)
/* 0398 */ sw     $zero, 0x14($sp)
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ lw     $t8, 0x0($t7)
/* 03A4 */ addiu  $a1, $zero, 0x1
/* 03A8 */ or     $a2, $zero, $zero
/* 03AC */ lw     $t9, 0x4($t8)
/* 03B0 */ addiu  $a3, $zero, 0x2
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $gp, 0x28($sp)
.L3C0:
/* 03C0 */ lw     $ra, 0x2C($sp)
.L3C4:
/* 03C4 */ lw     $s0, 0x24($sp)
/* 03C8 */ addiu  $sp, $sp, 0x50
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 2
glabel Crate2_update
/* 03D4 */ sw     $a0, 0x0($sp)
/* 03D8 */ jr     $ra
/* 03DC */ nop

# export 3
glabel Crate2_print
/* 03E0 */ lui    $gp, 0x0
/* 03E4 */ ori    $gp, $gp, 0x0
/* 03E8 */ nop
/* 03EC */ addiu  $sp, $sp, -0x28
/* 03F0 */ sw     $ra, 0x24($sp)
/* 03F4 */ sw     $gp, 0x20($sp)
/* 03F8 */ sw     $a0, 0x28($sp)
/* 03FC */ sw     $a1, 0x2C($sp)
/* 0400 */ sw     $a2, 0x30($sp)
/* 0404 */ sw     $a3, 0x34($sp)
/* 0408 */ lw     $t6, 0x28($sp)
/* 040C */ lb     $t8, 0x3F($sp)
/* 0410 */ lw     $v0, 0xB8($t6)
/* 0414 */ lb     $t7, 0x0($v0)
/* 0418 */ bnel   $t7, $zero, .L48C
/* 041C */ lw     $ra, 0x24($sp)
/* 0420 */ beql   $t8, $zero, .L48C
/* 0424 */ lw     $ra, 0x24($sp)
/* 0428 */ lw     $t9, 0x28($sp)
/* 042C */ lw     $v0, 0x4C($t9)
/* 0430 */ lbu    $t0, 0x1F($v0)
/* 0434 */ andi   $t1, $t0, 0x1
/* 0438 */ beqz   $t1, .L458
/* 043C */ nop
/* 0440 */ lw     $t9, GOT_func_80036F6C($gp)
/* 0444 */ lbu    $a0, 0x20($v0)
/* 0448 */ lbu    $a1, 0x21($v0)
/* 044C */ jalr   $t9
/* 0450 */ lbu    $a2, 0x22($v0)
/* 0454 */ lw     $gp, 0x20($sp)
.L458:
/* 0458 */ lw     $t9, GOT_func_80035000($gp)
/* 045C */ lui    $at, 0x3F80
/* 0460 */ mtc1   $at, $f4
/* 0464 */ lw     $t2, 0x38($sp)
/* 0468 */ lw     $a0, 0x28($sp)
/* 046C */ lw     $a1, 0x2C($sp)
/* 0470 */ lw     $a2, 0x30($sp)
/* 0474 */ lw     $a3, 0x34($sp)
/* 0478 */ sw     $t2, 0x10($sp)
/* 047C */ jalr   $t9
/* 0480 */ swc1   $f4, 0x14($sp)
/* 0484 */ lw     $gp, 0x20($sp)
/* 0488 */ lw     $ra, 0x24($sp)
.L48C:
/* 048C */ addiu  $sp, $sp, 0x28
/* 0490 */ jr     $ra
/* 0494 */ nop

# export 4
glabel Crate2_free
/* 0498 */ lui    $gp, 0x0
/* 049C */ ori    $gp, $gp, 0x0
/* 04A0 */ nop
/* 04A4 */ addiu  $sp, $sp, -0x20
/* 04A8 */ sw     $ra, 0x1C($sp)
/* 04AC */ sw     $gp, 0x18($sp)
/* 04B0 */ sw     $a0, 0x20($sp)
/* 04B4 */ sw     $a1, 0x24($sp)
/* 04B8 */ lw     $t9, GOT_dllFree($gp)
/* 04BC */ lw     $a0, GOT_data($gp)
/* 04C0 */ jalr   $t9
/* 04C4 */ lw     $a0, %lo(data_0)($a0)
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ lw     $ra, 0x1C($sp)
/* 04D0 */ addiu  $sp, $sp, 0x20
/* 04D4 */ jr     $ra
/* 04D8 */ nop

# export 5
glabel Crate2_getModelFlags
/* 04DC */ sw     $a0, 0x0($sp)
/* 04E0 */ addiu  $v0, $zero, 0x2
/* 04E4 */ jr     $ra
/* 04E8 */ nop

# export 6
glabel Crate2_getStateSize
/* 04EC */ sw     $a0, 0x0($sp)
/* 04F0 */ sw     $a1, 0x4($sp)
/* 04F4 */ addiu  $v0, $zero, 0x2
/* 04F8 */ jr     $ra
/* 04FC */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
