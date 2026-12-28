# DLL 681 (id 0x81D8): DBNatShield (objects: DBNatShield)
# text 0x490, rodata 0x30, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBNatShield_ctor
dll_dtor   DBNatShield_dtor
dll_export DBNatShield_setup  # 0
dll_export DBNatShield_control  # 1
dll_export DBNatShield_update  # 2
dll_export DBNatShield_print  # 3
dll_export DBNatShield_free  # 4
dll_export DBNatShield_getModelFlags  # 5
dll_export DBNatShield_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_8002683C, 0x14
got_import func_80023D30, 0x18
got_import func_80025F40, 0x1C
got_import D_8008C958, 0x20
got_import func_80024108, 0x24
got_import dllLoad, 0x28
got_import dllFree, 0x2C
got_import gDLL_amsfx, 0x30
got_import func_80014670, 0x34
got_import func_80022274, 0x38
got_import func_80035000, 0x3C
dll_gp_relocs
    .word DBNatShield_setup
    .word DBNatShield_update
    .word DBNatShield_print
    .word DBNatShield_free
dll_data_relocs
dll_got_end

dll_text

glabel DBNatShield_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBNatShield_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBNatShield_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t6, 0x28($sp)
/* 003C */ lw     $t9, GOT_func_800147EC($gp)
/* 0040 */ lh     $a0, 0x1E($a1)
/* 0044 */ lw     $v1, 0xB8($t6)
/* 0048 */ jalr   $t9
/* 004C */ sw     $v1, 0x24($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ beqz   $v0, .L68
/* 0058 */ lw     $v1, 0x24($sp)
/* 005C */ addiu  $t7, $zero, 0x1
/* 0060 */ b      .L6C
/* 0064 */ sb     $t7, 0x4($v1)
.L68:
/* 0068 */ sb     $zero, 0x4($v1)
.L6C:
/* 006C */ lw     $t0, GOT_data($gp)
/* 0070 */ andi   $t8, $zero, 0xFF
/* 0074 */ sll    $t9, $t8, 2
/* 0078 */ addiu  $t0, $t0, %lo(data_0)
/* 007C */ sb     $zero, 0x5($v1)
/* 0080 */ addu   $t1, $t9, $t0
/* 0084 */ lwc1   $f4, 0x0($t1)
/* 0088 */ lw     $t9, GOT_func_8002683C($gp)
/* 008C */ sw     $v1, 0x24($sp)
/* 0090 */ trunc.w.s $f6, $f4
/* 0094 */ lw     $a0, 0x28($sp)
/* 0098 */ addiu  $a2, $zero, -0x5
/* 009C */ addiu  $a3, $zero, 0x28
/* 00A0 */ mfc1   $a1, $f6
/* 00A4 */ nop
/* 00A8 */ sll    $t3, $a1, 16
/* 00AC */ jalr   $t9
/* 00B0 */ sra    $a1, $t3, 16
/* 00B4 */ lw     $t5, 0x28($sp)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $v1, 0x24($sp)
/* 00C0 */ lw     $v0, 0x54($t5)
/* 00C4 */ or     $a1, $zero, $zero
/* 00C8 */ addiu  $a2, $zero, 0x0
/* 00CC */ lh     $t6, 0x58($v0)
/* 00D0 */ or     $a3, $zero, $zero
/* 00D4 */ ori    $t7, $t6, 0x1
/* 00D8 */ sh     $t7, 0x58($v0)
/* 00DC */ sw     $zero, 0x0($v1)
/* 00E0 */ lw     $t9, GOT_func_80023D30($gp)
/* 00E4 */ lw     $a0, 0x28($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ addiu  $sp, $sp, 0x28
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 1
glabel DBNatShield_control
/* 0104 */ sw     $a0, 0x0($sp)
/* 0108 */ jr     $ra
/* 010C */ nop

# export 2
glabel DBNatShield_update
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x80
/* 0120 */ sw     $s0, 0x28($sp)
/* 0124 */ or     $s0, $a0, $zero
/* 0128 */ sw     $ra, 0x34($sp)
/* 012C */ sw     $gp, 0x30($sp)
/* 0130 */ sw     $s1, 0x2C($sp)
/* 0134 */ lw     $t6, 0x4C($s0)
/* 0138 */ lw     $t8, GOT_data($gp)
/* 013C */ lw     $s1, 0xB8($s0)
/* 0140 */ sw     $t6, 0x78($sp)
/* 0144 */ addiu  $t8, $t8, %lo(data_18)
/* 0148 */ lw     $at, 0x0($t8)
/* 014C */ addiu  $t7, $sp, 0x64
/* 0150 */ or     $a0, $s0, $zero
/* 0154 */ sw     $at, 0x0($t7)
/* 0158 */ lhu    $at, 0x4($t8)
/* 015C */ addiu  $a1, $sp, 0x6C
/* 0160 */ or     $a2, $zero, $zero
/* 0164 */ sh     $at, 0x4($t7)
/* 0168 */ lw     $t9, GOT_func_80025F40($gp)
/* 016C */ or     $a3, $zero, $zero
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ addiu  $at, $zero, 0x12
/* 017C */ bne    $v0, $at, .L388
/* 0180 */ lw     $gp, 0x30($sp)
/* 0184 */ lw     $t3, 0x6C($sp)
/* 0188 */ addiu  $t2, $zero, 0x34D
/* 018C */ sh     $t2, 0x46($t3)
/* 0190 */ lw     $t4, 0x6C($sp)
/* 0194 */ lh     $t5, 0x46($t4)
/* 0198 */ beql   $t5, $zero, .L1C0
/* 019C */ lbu    $v0, 0x5($s1)
/* 01A0 */ lw     $t6, 0x68($t4)
/* 01A4 */ or     $a0, $t4, $zero
/* 01A8 */ lw     $t0, 0x0($t6)
/* 01AC */ lw     $t9, 0x2C($t0)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x30($sp)
/* 01BC */ lbu    $v0, 0x5($s1)
.L1C0:
/* 01C0 */ addiu  $at, $zero, 0x3
/* 01C4 */ div    $zero, $v0, $at
/* 01C8 */ mfhi   $v1
/* 01CC */ sltiu  $t7, $v1, 0x1
/* 01D0 */ addiu  $t8, $v0, 0x1
/* 01D4 */ beqz   $t7, .L388
/* 01D8 */ sb     $t8, 0x5($s1)
/* 01DC */ lw     $t1, 0x78($sp)
/* 01E0 */ lw     $at, GOT_D_8008C958($gp)
/* 01E4 */ lw     $t9, GOT_func_80024108($gp)
/* 01E8 */ lh     $t2, 0x1A($t1)
/* 01EC */ lwc1   $f0, 0x0($at)
/* 01F0 */ lw     $at, GOT_ro($gp)
/* 01F4 */ mtc1   $t2, $f6
/* 01F8 */ mfc1   $a2, $f0
/* 01FC */ lwc1   $f4, %lo(ro_28)($at)
/* 0200 */ cvt.s.w $f8, $f6
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ or     $a3, $zero, $zero
/* 020C */ div.s  $f10, $f4, $f8
/* 0210 */ div.s  $f2, $f10, $f0
/* 0214 */ mfc1   $a1, $f2
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ addiu  $a0, $zero, 0x104C
/* 0228 */ addiu  $a1, $zero, 0x1
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ lw     $t9, GOT_dllLoad($gp)
/* 0234 */ lwc1   $f16, %lo(ro_2C)($at)
/* 0238 */ lui    $at, 0x41A0
/* 023C */ mtc1   $at, $f18
/* 0240 */ swc1   $f16, 0x50($sp)
/* 0244 */ jalr   $t9
/* 0248 */ swc1   $f18, 0x58($sp)
/* 024C */ addiu  $t3, $zero, -0x1
/* 0250 */ addiu  $t5, $sp, 0x64
/* 0254 */ sw     $v0, 0x60($sp)
/* 0258 */ sw     $t5, 0x14($sp)
/* 025C */ sw     $t3, 0x10($sp)
/* 0260 */ lw     $t4, 0x0($v0)
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ or     $a0, $s0, $zero
/* 026C */ lw     $t9, 0x4($t4)
/* 0270 */ or     $a1, $zero, $zero
/* 0274 */ addiu  $a2, $sp, 0x48
/* 0278 */ jalr   $t9
/* 027C */ addiu  $a3, $zero, 0x2
/* 0280 */ lw     $gp, 0x30($sp)
/* 0284 */ lw     $a0, 0x60($sp)
/* 0288 */ lw     $t9, GOT_dllFree($gp)
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x30($sp)
/* 0298 */ sw     $zero, 0x10($sp)
/* 029C */ sw     $zero, 0x14($sp)
/* 02A0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02A4 */ sw     $zero, 0x18($sp)
/* 02A8 */ or     $a0, $s0, $zero
/* 02AC */ lw     $t6, 0x0($t6)
/* 02B0 */ addiu  $a1, $zero, 0xA31
/* 02B4 */ addiu  $a2, $zero, 0x7F
/* 02B8 */ lw     $t0, 0x0($t6)
/* 02BC */ or     $a3, $zero, $zero
/* 02C0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lbu    $v1, 0x5($s1)
/* 02D0 */ addiu  $at, $zero, 0x3
/* 02D4 */ lw     $gp, 0x30($sp)
/* 02D8 */ div    $zero, $v1, $at
/* 02DC */ lw     $t1, GOT_data($gp)
/* 02E0 */ mflo   $t7
/* 02E4 */ sll    $t8, $t7, 2
/* 02E8 */ addiu  $t1, $t1, %lo(data_0)
/* 02EC */ addu   $t2, $t8, $t1
/* 02F0 */ lwc1   $f6, 0x0($t2)
/* 02F4 */ lw     $t9, GOT_func_8002683C($gp)
/* 02F8 */ sw     $t7, 0x70($sp)
/* 02FC */ trunc.w.s $f4, $f6
/* 0300 */ or     $a0, $s0, $zero
/* 0304 */ addiu  $a2, $zero, -0x5
/* 0308 */ addiu  $a3, $zero, 0x28
/* 030C */ mfc1   $a1, $f4
/* 0310 */ nop
/* 0314 */ sll    $t5, $a1, 16
/* 0318 */ jalr   $t9
/* 031C */ sra    $a1, $t5, 16
/* 0320 */ lw     $t6, 0x78($sp)
/* 0324 */ lw     $v1, 0x70($sp)
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ lh     $t0, 0x1A($t6)
/* 0330 */ bnel   $v1, $t0, .L38C
/* 0334 */ lw     $ra, 0x34($sp)
/* 0338 */ addiu  $t9, $zero, 0x1
/* 033C */ sb     $t9, 0x4($s1)
/* 0340 */ lw     $v0, 0x54($s0)
/* 0344 */ addiu  $a1, $zero, 0x1
/* 0348 */ lh     $t7, 0x58($v0)
/* 034C */ andi   $t8, $t7, 0xFFFE
/* 0350 */ sh     $t8, 0x58($v0)
/* 0354 */ lh     $t1, 0x6($s0)
/* 0358 */ ori    $t2, $t1, 0x4000
/* 035C */ sh     $t2, 0x6($s0)
/* 0360 */ lw     $t9, GOT_func_80014670($gp)
/* 0364 */ lw     $t3, 0x78($sp)
/* 0368 */ jalr   $t9
/* 036C */ lh     $a0, 0x1E($t3)
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ or     $a0, $s0, $zero
/* 0378 */ lw     $t9, GOT_func_80022274($gp)
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x30($sp)
.L388:
/* 0388 */ lw     $ra, 0x34($sp)
.L38C:
/* 038C */ lw     $s0, 0x28($sp)
/* 0390 */ lw     $s1, 0x2C($sp)
/* 0394 */ jr     $ra
/* 0398 */ addiu  $sp, $sp, 0x80

# export 3
glabel DBNatShield_print
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0x28
/* 03AC */ sw     $ra, 0x24($sp)
/* 03B0 */ sw     $gp, 0x20($sp)
/* 03B4 */ lb     $t6, 0x3F($sp)
/* 03B8 */ lw     $v0, 0xB8($a0)
/* 03BC */ beql   $t6, $zero, .L3F8
/* 03C0 */ lw     $ra, 0x24($sp)
/* 03C4 */ lbu    $t7, 0x4($v0)
/* 03C8 */ addiu  $at, $zero, 0x1
/* 03CC */ lw     $t8, 0x38($sp)
/* 03D0 */ beql   $t7, $at, .L3F8
/* 03D4 */ lw     $ra, 0x24($sp)
/* 03D8 */ lw     $t9, GOT_func_80035000($gp)
/* 03DC */ lui    $at, 0x3F80
/* 03E0 */ mtc1   $at, $f18
/* 03E4 */ sw     $t8, 0x10($sp)
/* 03E8 */ jalr   $t9
/* 03EC */ swc1   $f18, 0x14($sp)
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ lw     $ra, 0x24($sp)
.L3F8:
/* 03F8 */ addiu  $sp, $sp, 0x28
/* 03FC */ jr     $ra
/* 0400 */ nop

# export 4
glabel DBNatShield_free
/* 0404 */ lui    $gp, 0x0
/* 0408 */ ori    $gp, $gp, 0x0
/* 040C */ nop
/* 0410 */ addiu  $sp, $sp, -0x20
/* 0414 */ sw     $ra, 0x1C($sp)
/* 0418 */ sw     $gp, 0x18($sp)
/* 041C */ sw     $a1, 0x24($sp)
/* 0420 */ lw     $v0, 0xB8($a0)
/* 0424 */ lw     $a1, 0x0($v0)
/* 0428 */ beql   $a1, $zero, .L454
/* 042C */ lw     $ra, 0x1C($sp)
/* 0430 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0434 */ or     $a0, $a1, $zero
/* 0438 */ lw     $t6, 0x0($t6)
/* 043C */ lw     $t7, 0x0($t6)
/* 0440 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x18($sp)
/* 0450 */ lw     $ra, 0x1C($sp)
.L454:
/* 0454 */ addiu  $sp, $sp, 0x20
/* 0458 */ jr     $ra
/* 045C */ nop

# export 5
glabel DBNatShield_getModelFlags
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ or     $v0, $zero, $zero
/* 0468 */ jr     $ra
/* 046C */ nop

# export 6
glabel DBNatShield_getStateSize
/* 0470 */ sw     $a0, 0x0($sp)
/* 0474 */ sw     $a1, 0x4($sp)
/* 0478 */ addiu  $v0, $zero, 0x8
/* 047C */ jr     $ra
/* 0480 */ nop
/* 0484 */ nop
/* 0488 */ nop
/* 048C */ nop

dll_rodata
ro_0:
    .asciz " Shield Han no %i "
    .balign 4
    .asciz " Killing Bullet "
    .balign 4
ro_28:
    .word 0x3F733333  # 0.95f
ro_2C:
    .word 0x3F4CCCCD  # 0.8f

dll_data
data_0:
    .word 0x42180000  # 38f
    .word 0x42080000  # 34f
    .word 0x41F00000  # 30f
    .word 0x41E00000  # 28f
    .word 0x41D00000  # 26f
    .word 0x41A00000  # 20f
data_18:
    .word 0x000A000F
    .word 0x00000000
