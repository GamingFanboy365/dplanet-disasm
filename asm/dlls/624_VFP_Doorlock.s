# DLL 624 (id 0x819F): VFP_Doorlock (objects: VFP_Doorlock)
# text 0x580, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_Doorlock_ctor
dll_dtor   VFP_Doorlock_dtor
dll_export VFP_Doorlock_setup  # 0
dll_export VFP_Doorlock_control  # 1
dll_export VFP_Doorlock_update  # 2
dll_export VFP_Doorlock_print  # 3
dll_export VFP_Doorlock_free  # 4
dll_export VFP_Doorlock_getModelFlags  # 5
dll_export VFP_Doorlock_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80014670, 0x14
got_import gDLL_expgfx, 0x18
dll_gp_relocs
    .word VFP_Doorlock_control
    .word VFP_Doorlock_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_Doorlock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_Doorlock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_Doorlock_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($a0)
/* 002C */ lh     $t8, 0x1E($a1)
/* 0030 */ sh     $t8, 0x0($v0)
/* 0034 */ lhu    $t9, 0xB0($a0)
/* 0038 */ ori    $t0, $t9, 0x6000
/* 003C */ sh     $t0, 0xB0($a0)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 1
glabel VFP_Doorlock_control
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x28
/* 0058 */ sw     $s0, 0x14($sp)
/* 005C */ or     $s0, $a0, $zero
/* 0060 */ sw     $ra, 0x1C($sp)
/* 0064 */ sw     $gp, 0x18($sp)
/* 0068 */ lw     $t6, 0x4C($s0)
/* 006C */ addiu  $at, $zero, 0x1
/* 0070 */ sw     $t6, 0x24($sp)
/* 0074 */ lb     $t8, 0x19($t6)
/* 0078 */ lw     $v1, 0xB8($s0)
/* 007C */ bne    $t8, $at, .L2AC
/* 0080 */ nop
/* 0084 */ lw     $t9, GOT_func_800147EC($gp)
/* 0088 */ lh     $a0, 0x0($v1)
/* 008C */ sw     $v1, 0x20($sp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ beqz   $v0, .L19C
/* 00A0 */ lw     $v1, 0x20($sp)
/* 00A4 */ lw     $t9, 0x24($sp)
/* 00A8 */ lui    $at, 0x4270
/* 00AC */ mtc1   $at, $f6
/* 00B0 */ lwc1   $f4, 0x10($t9)
/* 00B4 */ lwc1   $f0, 0x14($s0)
/* 00B8 */ sub.s  $f8, $f4, $f6
/* 00BC */ c.lt.s $f8, $f0
/* 00C0 */ nop
/* 00C4 */ bc1f   .L19C
/* 00C8 */ nop
/* 00CC */ lw     $at, GOT_ro($gp)
/* 00D0 */ addiu  $a0, $zero, 0x503
/* 00D4 */ lwc1   $f10, %lo(ro_0)($at)
/* 00D8 */ sub.s  $f16, $f0, $f10
/* 00DC */ swc1   $f16, 0x14($s0)
/* 00E0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ beqz   $v0, .L124
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00F8 */ addiu  $a0, $zero, 0x504
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ beqz   $v0, .L124
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ lw     $t9, GOT_func_80014670($gp)
/* 0110 */ addiu  $a0, $zero, 0x4ED
/* 0114 */ addiu  $a1, $zero, 0x1
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x18($sp)
.L124:
/* 0124 */ lw     $t0, 0x24($sp)
/* 0128 */ lui    $at, 0x4270
/* 012C */ mtc1   $at, $f4
/* 0130 */ lwc1   $f18, 0x10($t0)
/* 0134 */ lwc1   $f6, 0x14($s0)
/* 0138 */ sub.s  $f0, $f18, $f4
/* 013C */ c.le.s $f6, $f0
/* 0140 */ nop
/* 0144 */ bc1fl  .L4D4
/* 0148 */ lw     $ra, 0x1C($sp)
/* 014C */ swc1   $f0, 0x14($s0)
/* 0150 */ lw     $t9, GOT_func_800147EC($gp)
/* 0154 */ addiu  $a0, $zero, 0x503
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ beqz   $v0, .L4D0
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ lw     $t9, GOT_func_800147EC($gp)
/* 016C */ addiu  $a0, $zero, 0x504
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ beqz   $v0, .L4D0
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $t9, GOT_func_80014670($gp)
/* 0184 */ addiu  $a0, $zero, 0x4EC
/* 0188 */ addiu  $a1, $zero, 0x1
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ b      .L4D0
/* 0198 */ lw     $gp, 0x18($sp)
.L19C:
/* 019C */ lw     $t9, GOT_func_800147EC($gp)
/* 01A0 */ lh     $a0, 0x0($v1)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ bnez   $v0, .L4D0
/* 01B0 */ lw     $gp, 0x18($sp)
/* 01B4 */ lw     $t1, 0x24($sp)
/* 01B8 */ lwc1   $f0, 0x14($s0)
/* 01BC */ lwc1   $f8, 0x10($t1)
/* 01C0 */ c.lt.s $f0, $f8
/* 01C4 */ nop
/* 01C8 */ bc1fl  .L4D4
/* 01CC */ lw     $ra, 0x1C($sp)
/* 01D0 */ lw     $at, GOT_ro($gp)
/* 01D4 */ addiu  $a0, $zero, 0x503
/* 01D8 */ lwc1   $f10, %lo(ro_4)($at)
/* 01DC */ sub.s  $f16, $f0, $f10
/* 01E0 */ swc1   $f16, 0x14($s0)
/* 01E4 */ lw     $t9, GOT_func_800147EC($gp)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ beqz   $v0, .L228
/* 01F4 */ lw     $gp, 0x18($sp)
/* 01F8 */ lw     $t9, GOT_func_800147EC($gp)
/* 01FC */ addiu  $a0, $zero, 0x504
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ beqz   $v0, .L228
/* 020C */ lw     $gp, 0x18($sp)
/* 0210 */ lw     $t9, GOT_func_80014670($gp)
/* 0214 */ addiu  $a0, $zero, 0x4ED
/* 0218 */ addiu  $a1, $zero, 0x1
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x18($sp)
.L228:
/* 0228 */ lw     $t2, 0x24($sp)
/* 022C */ lwc1   $f18, 0x14($s0)
/* 0230 */ lwc1   $f0, 0x10($t2)
/* 0234 */ c.lt.s $f0, $f18
/* 0238 */ nop
/* 023C */ bc1fl  .L4D4
/* 0240 */ lw     $ra, 0x1C($sp)
/* 0244 */ swc1   $f0, 0x14($s0)
/* 0248 */ lw     $t9, GOT_func_800147EC($gp)
/* 024C */ addiu  $a0, $zero, 0x503
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ bnez   $v0, .L4D0
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ lw     $t9, GOT_func_800147EC($gp)
/* 0264 */ addiu  $a0, $zero, 0x504
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ bnez   $v0, .L4D0
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ lw     $t9, GOT_func_80014670($gp)
/* 027C */ addiu  $a0, $zero, 0x4EA
/* 0280 */ or     $a1, $zero, $zero
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ addiu  $a0, $zero, 0x4EC
/* 0294 */ or     $a1, $zero, $zero
/* 0298 */ lw     $t9, GOT_func_80014670($gp)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ b      .L4D0
/* 02A8 */ lw     $gp, 0x18($sp)
.L2AC:
/* 02AC */ lw     $t9, GOT_func_800147EC($gp)
/* 02B0 */ lh     $a0, 0x0($v1)
/* 02B4 */ sw     $v1, 0x20($sp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x18($sp)
/* 02C4 */ beqz   $v0, .L3C4
/* 02C8 */ lw     $v1, 0x20($sp)
/* 02CC */ lw     $t3, 0x24($sp)
/* 02D0 */ lui    $at, 0x4270
/* 02D4 */ mtc1   $at, $f6
/* 02D8 */ lwc1   $f4, 0x10($t3)
/* 02DC */ lwc1   $f0, 0x14($s0)
/* 02E0 */ add.s  $f8, $f4, $f6
/* 02E4 */ c.lt.s $f0, $f8
/* 02E8 */ nop
/* 02EC */ bc1f   .L3C4
/* 02F0 */ nop
/* 02F4 */ lw     $at, GOT_ro($gp)
/* 02F8 */ addiu  $a0, $zero, 0x503
/* 02FC */ lwc1   $f10, %lo(ro_8)($at)
/* 0300 */ add.s  $f16, $f0, $f10
/* 0304 */ swc1   $f16, 0x14($s0)
/* 0308 */ lw     $t9, GOT_func_800147EC($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ beqz   $v0, .L34C
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $t9, GOT_func_800147EC($gp)
/* 0320 */ addiu  $a0, $zero, 0x504
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ beqz   $v0, .L34C
/* 0330 */ lw     $gp, 0x18($sp)
/* 0334 */ lw     $t9, GOT_func_80014670($gp)
/* 0338 */ addiu  $a0, $zero, 0x4ED
/* 033C */ addiu  $a1, $zero, 0x1
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x18($sp)
.L34C:
/* 034C */ lw     $t4, 0x24($sp)
/* 0350 */ lui    $at, 0x4270
/* 0354 */ mtc1   $at, $f4
/* 0358 */ lwc1   $f18, 0x10($t4)
/* 035C */ lwc1   $f6, 0x14($s0)
/* 0360 */ add.s  $f0, $f18, $f4
/* 0364 */ c.le.s $f0, $f6
/* 0368 */ nop
/* 036C */ bc1fl  .L4D4
/* 0370 */ lw     $ra, 0x1C($sp)
/* 0374 */ swc1   $f0, 0x14($s0)
/* 0378 */ lw     $t9, GOT_func_800147EC($gp)
/* 037C */ addiu  $a0, $zero, 0x503
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ beqz   $v0, .L4D0
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ lw     $t9, GOT_func_800147EC($gp)
/* 0394 */ addiu  $a0, $zero, 0x504
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ beqz   $v0, .L4D0
/* 03A4 */ lw     $gp, 0x18($sp)
/* 03A8 */ lw     $t9, GOT_func_80014670($gp)
/* 03AC */ addiu  $a0, $zero, 0x4EC
/* 03B0 */ addiu  $a1, $zero, 0x1
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ b      .L4D0
/* 03C0 */ lw     $gp, 0x18($sp)
.L3C4:
/* 03C4 */ lw     $t9, GOT_func_800147EC($gp)
/* 03C8 */ lh     $a0, 0x0($v1)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ bnez   $v0, .L4D0
/* 03D8 */ lw     $gp, 0x18($sp)
/* 03DC */ lw     $t5, 0x24($sp)
/* 03E0 */ lwc1   $f0, 0x14($s0)
/* 03E4 */ lwc1   $f8, 0x10($t5)
/* 03E8 */ c.lt.s $f8, $f0
/* 03EC */ nop
/* 03F0 */ bc1fl  .L4D4
/* 03F4 */ lw     $ra, 0x1C($sp)
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ addiu  $a0, $zero, 0x503
/* 0400 */ lwc1   $f10, %lo(ro_C)($at)
/* 0404 */ sub.s  $f16, $f0, $f10
/* 0408 */ swc1   $f16, 0x14($s0)
/* 040C */ lw     $t9, GOT_func_800147EC($gp)
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ beqz   $v0, .L450
/* 041C */ lw     $gp, 0x18($sp)
/* 0420 */ lw     $t9, GOT_func_800147EC($gp)
/* 0424 */ addiu  $a0, $zero, 0x504
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ beqz   $v0, .L450
/* 0434 */ lw     $gp, 0x18($sp)
/* 0438 */ lw     $t9, GOT_func_80014670($gp)
/* 043C */ addiu  $a0, $zero, 0x4ED
/* 0440 */ addiu  $a1, $zero, 0x1
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x18($sp)
.L450:
/* 0450 */ lw     $t6, 0x24($sp)
/* 0454 */ lwc1   $f18, 0x14($s0)
/* 0458 */ lwc1   $f0, 0x10($t6)
/* 045C */ c.lt.s $f18, $f0
/* 0460 */ nop
/* 0464 */ bc1fl  .L4D4
/* 0468 */ lw     $ra, 0x1C($sp)
/* 046C */ swc1   $f0, 0x14($s0)
/* 0470 */ lw     $t9, GOT_func_800147EC($gp)
/* 0474 */ addiu  $a0, $zero, 0x503
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ bnez   $v0, .L4D0
/* 0484 */ lw     $gp, 0x18($sp)
/* 0488 */ lw     $t9, GOT_func_800147EC($gp)
/* 048C */ addiu  $a0, $zero, 0x504
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ bnez   $v0, .L4D0
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ lw     $t9, GOT_func_80014670($gp)
/* 04A4 */ addiu  $a0, $zero, 0x4EA
/* 04A8 */ or     $a1, $zero, $zero
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ lw     $gp, 0x18($sp)
/* 04B8 */ addiu  $a0, $zero, 0x4EC
/* 04BC */ or     $a1, $zero, $zero
/* 04C0 */ lw     $t9, GOT_func_80014670($gp)
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x18($sp)
.L4D0:
/* 04D0 */ lw     $ra, 0x1C($sp)
.L4D4:
/* 04D4 */ lw     $s0, 0x14($sp)
/* 04D8 */ addiu  $sp, $sp, 0x28
/* 04DC */ jr     $ra
/* 04E0 */ nop

# export 2
glabel VFP_Doorlock_update
/* 04E4 */ sw     $a0, 0x0($sp)
/* 04E8 */ jr     $ra
/* 04EC */ nop

# export 3
glabel VFP_Doorlock_print
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ sw     $a1, 0x4($sp)
/* 04F8 */ sw     $a2, 0x8($sp)
/* 04FC */ sw     $a3, 0xC($sp)
/* 0500 */ jr     $ra
/* 0504 */ nop

# export 4
glabel VFP_Doorlock_free
/* 0508 */ lui    $gp, 0x0
/* 050C */ ori    $gp, $gp, 0x0
/* 0510 */ nop
/* 0514 */ addiu  $sp, $sp, -0x20
/* 0518 */ sw     $ra, 0x1C($sp)
/* 051C */ sw     $gp, 0x18($sp)
/* 0520 */ sw     $a1, 0x24($sp)
/* 0524 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0528 */ lw     $t6, 0x0($t6)
/* 052C */ lw     $t7, 0x0($t6)
/* 0530 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x18($sp)
/* 0540 */ lw     $ra, 0x1C($sp)
/* 0544 */ addiu  $sp, $sp, 0x20
/* 0548 */ jr     $ra
/* 054C */ nop

# export 5
glabel VFP_Doorlock_getModelFlags
/* 0550 */ sw     $a0, 0x0($sp)
/* 0554 */ or     $v0, $zero, $zero
/* 0558 */ jr     $ra
/* 055C */ nop

# export 6
glabel VFP_Doorlock_getStateSize
/* 0560 */ sw     $a0, 0x0($sp)
/* 0564 */ sw     $a1, 0x4($sp)
/* 0568 */ addiu  $v0, $zero, 0x4
/* 056C */ jr     $ra
/* 0570 */ nop
/* 0574 */ nop
/* 0578 */ nop
/* 057C */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3ECCCCCD  # 0.4f
ro_8:
    .word 0x3ECCCCCD  # 0.4f
ro_C:
    .word 0x3ECCCCCD  # 0.4f
