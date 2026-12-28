# DLL 550 (id 0x8155): WGbouncyVine (objects: WGbouncyVine)
# text 0x4A0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WGbouncyVine_ctor
dll_dtor   WGbouncyVine_dtor
dll_export WGbouncyVine_setup  # 0
dll_export WGbouncyVine_control  # 1
dll_export WGbouncyVine_update  # 2
dll_export WGbouncyVine_print  # 3
dll_export WGbouncyVine_free  # 4
dll_export WGbouncyVine_getModelFlags  # 5
dll_export WGbouncyVine_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80023D30, 0x14
got_import func_80023914, 0x18
got_import func_8002635C, 0x1C
got_import gDLL_amsfx, 0x20
got_import D_8008C958, 0x24
got_import func_80024108, 0x28
got_import func_80014670, 0x2C
got_import func_80035000, 0x30
dll_gp_relocs
    .word WGbouncyVine_setup
    .word WGbouncyVine_control
    .word WGbouncyVine_print
dll_data_relocs
dll_got_end

dll_text

glabel WGbouncyVine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGbouncyVine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGbouncyVine_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t6, 0x28($sp)
/* 003C */ addiu  $at, $zero, -0x1
/* 0040 */ addiu  $v1, $zero, -0x1
/* 0044 */ lw     $t7, 0xB8($t6)
/* 0048 */ addiu  $a3, $zero, -0x1
/* 004C */ sw     $t7, 0x24($sp)
/* 0050 */ lb     $t8, 0x18($a1)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x0($t6)
/* 005C */ lh     $a2, 0x1A($a1)
/* 0060 */ beql   $a2, $at, .L98
/* 0064 */ lh     $t1, 0x1C($a1)
/* 0068 */ lw     $t9, GOT_func_800147EC($gp)
/* 006C */ or     $a0, $a2, $zero
/* 0070 */ sw     $a1, 0x2C($sp)
/* 0074 */ jalr   $t9
/* 0078 */ sb     $a3, 0x22($sp)
/* 007C */ sll    $v1, $v0, 24
/* 0080 */ sra    $t0, $v1, 24
/* 0084 */ or     $v1, $t0, $zero
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $a1, 0x2C($sp)
/* 0090 */ lb     $a3, 0x22($sp)
/* 0094 */ lh     $t1, 0x1C($a1)
.L98:
/* 0098 */ addiu  $at, $zero, -0x1
/* 009C */ beq    $t1, $at, .LCC
/* 00A0 */ nop
/* 00A4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00A8 */ lh     $a0, 0x1A($a1)
/* 00AC */ sb     $v1, 0x23($sp)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ sll    $a3, $v0, 24
/* 00BC */ sra    $t2, $a3, 24
/* 00C0 */ or     $a3, $t2, $zero
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lb     $v1, 0x23($sp)
.LCC:
/* 00CC */ multu  $v1, $a3
/* 00D0 */ addu   $t4, $v1, $a3
/* 00D4 */ mflo   $t3
/* 00D8 */ beql   $t3, $zero, .L108
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ bltz   $t4, .L104
/* 00E4 */ lw     $t7, 0x24($sp)
/* 00E8 */ addiu  $t5, $zero, 0x3
/* 00EC */ sb     $t5, 0x0($t7)
/* 00F0 */ lw     $t8, 0x28($sp)
/* 00F4 */ lw     $v0, 0x54($t8)
/* 00F8 */ lh     $t9, 0x58($v0)
/* 00FC */ andi   $t6, $t9, 0xFFFE
/* 0100 */ sh     $t6, 0x58($v0)
.L104:
/* 0104 */ lw     $ra, 0x1C($sp)
.L108:
/* 0108 */ addiu  $sp, $sp, 0x28
/* 010C */ jr     $ra
/* 0110 */ nop

# export 1
glabel WGbouncyVine_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x68
/* 0124 */ sw     $ra, 0x2C($sp)
/* 0128 */ sw     $gp, 0x28($sp)
/* 012C */ sw     $a0, 0x68($sp)
/* 0130 */ lw     $t6, 0x68($sp)
/* 0134 */ addiu  $t9, $zero, -0x1
/* 0138 */ addiu  $t0, $zero, -0x1
/* 013C */ lw     $t7, 0x4C($t6)
/* 0140 */ addiu  $at, $zero, 0x1
/* 0144 */ sw     $t7, 0x64($sp)
/* 0148 */ lw     $t8, 0xB8($t6)
/* 014C */ sb     $t9, 0x3F($sp)
/* 0150 */ sb     $t0, 0x3E($sp)
/* 0154 */ sb     $zero, 0x5B($sp)
/* 0158 */ sw     $t8, 0x60($sp)
/* 015C */ lbu    $v0, 0x0($t8)
/* 0160 */ beqz   $v0, .L190
/* 0164 */ nop
/* 0168 */ beq    $v0, $at, .L2F0
/* 016C */ lw     $t0, 0x60($sp)
/* 0170 */ addiu  $at, $zero, 0x2
/* 0174 */ beq    $v0, $at, .L3B0
/* 0178 */ lw     $a0, 0x68($sp)
/* 017C */ addiu  $at, $zero, 0x3
/* 0180 */ beql   $v0, $at, .L3E4
/* 0184 */ lw     $ra, 0x2C($sp)
/* 0188 */ b      .L3E4
/* 018C */ lw     $ra, 0x2C($sp)
.L190:
/* 0190 */ lw     $t9, GOT_func_800147EC($gp)
/* 0194 */ lw     $t1, 0x64($sp)
/* 0198 */ jalr   $t9
/* 019C */ lh     $a0, 0x1E($t1)
/* 01A0 */ beqz   $v0, .L200
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lw     $t9, GOT_func_80023D30($gp)
/* 01AC */ lw     $a0, 0x68($sp)
/* 01B0 */ addiu  $a1, $zero, 0x2
/* 01B4 */ addiu  $a2, $zero, 0x0
/* 01B8 */ jalr   $t9
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ lw     $t3, 0x60($sp)
/* 01C4 */ lw     $gp, 0x28($sp)
/* 01C8 */ addiu  $t2, $zero, 0x1
/* 01CC */ sb     $t2, 0x0($t3)
/* 01D0 */ lw     $t9, GOT_func_80023914($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x28($sp)
/* 01E0 */ or     $a0, $v0, $zero
/* 01E4 */ or     $a1, $zero, $zero
/* 01E8 */ lw     $t9, GOT_func_8002635C($gp)
/* 01EC */ addiu  $a2, $zero, 0x8
/* 01F0 */ addiu  $a3, $zero, 0x1
/* 01F4 */ jalr   $t9
/* 01F8 */ sw     $zero, 0x10($sp)
/* 01FC */ lw     $gp, 0x28($sp)
.L200:
/* 0200 */ lw     $t4, 0x64($sp)
/* 0204 */ addiu  $at, $zero, -0x1
/* 0208 */ lh     $a0, 0x1A($t4)
/* 020C */ beql   $a0, $at, .L22C
/* 0210 */ lw     $t5, 0x64($sp)
/* 0214 */ lw     $t9, GOT_func_800147EC($gp)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ sb     $v0, 0x3F($sp)
/* 0228 */ lw     $t5, 0x64($sp)
.L22C:
/* 022C */ addiu  $at, $zero, -0x1
/* 0230 */ lh     $t7, 0x1C($t5)
/* 0234 */ beql   $t7, $at, .L258
/* 0238 */ lb     $v1, 0x3E($sp)
/* 023C */ lw     $t9, GOT_func_800147EC($gp)
/* 0240 */ lh     $a0, 0x1A($t5)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ sb     $v0, 0x3E($sp)
/* 0254 */ lb     $v1, 0x3E($sp)
.L258:
/* 0258 */ lb     $t9, 0x3F($sp)
/* 025C */ multu  $t9, $v1
/* 0260 */ addu   $t8, $t9, $v1
/* 0264 */ mflo   $t0
/* 0268 */ beql   $t0, $zero, .L3E4
/* 026C */ lw     $ra, 0x2C($sp)
/* 0270 */ bltz   $t8, .L3E0
/* 0274 */ lw     $t1, 0x68($sp)
/* 0278 */ lw     $v0, 0x54($t1)
/* 027C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0280 */ addiu  $a1, $zero, 0xA3E
/* 0284 */ lh     $t2, 0x58($v0)
/* 0288 */ addiu  $a2, $zero, 0x7F
/* 028C */ or     $a3, $zero, $zero
/* 0290 */ andi   $t3, $t2, 0xFFFE
/* 0294 */ sh     $t3, 0x58($v0)
/* 0298 */ lw     $t4, 0x0($t4)
/* 029C */ sw     $zero, 0x18($sp)
/* 02A0 */ sw     $zero, 0x14($sp)
/* 02A4 */ sw     $zero, 0x10($sp)
/* 02A8 */ lw     $t7, 0x0($t4)
/* 02AC */ lw     $a0, 0x68($sp)
/* 02B0 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ lw     $a0, 0x68($sp)
/* 02C4 */ addiu  $a1, $zero, 0x1
/* 02C8 */ lw     $t9, GOT_func_80023D30($gp)
/* 02CC */ addiu  $a2, $zero, 0x0
/* 02D0 */ or     $a3, $zero, $zero
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $t6, 0x60($sp)
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $t5, $zero, 0x2
/* 02E8 */ b      .L3E0
/* 02EC */ sb     $t5, 0x0($t6)
.L2F0:
/* 02F0 */ lbu    $t8, 0x1($t0)
/* 02F4 */ lw     $t1, 0x68($sp)
/* 02F8 */ bnez   $t8, .L360
/* 02FC */ nop
/* 0300 */ lw     $at, GOT_ro($gp)
/* 0304 */ lwc1   $f6, 0x98($t1)
/* 0308 */ lwc1   $f4, %lo(ro_0)($at)
/* 030C */ c.lt.s $f4, $f6
/* 0310 */ nop
/* 0314 */ bc1f   .L360
/* 0318 */ nop
/* 031C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0320 */ sw     $zero, 0x10($sp)
/* 0324 */ sw     $zero, 0x14($sp)
/* 0328 */ lw     $t2, 0x0($t2)
/* 032C */ sw     $zero, 0x18($sp)
/* 0330 */ or     $a0, $t1, $zero
/* 0334 */ lw     $t3, 0x0($t2)
/* 0338 */ addiu  $a1, $zero, 0xA3F
/* 033C */ addiu  $a2, $zero, 0x7F
/* 0340 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0344 */ or     $a3, $zero, $zero
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $t7, 0x60($sp)
/* 0354 */ lw     $gp, 0x28($sp)
/* 0358 */ addiu  $t4, $zero, 0x1
/* 035C */ sb     $t4, 0x1($t7)
.L360:
/* 0360 */ lw     $t9, GOT_func_80024108($gp)
/* 0364 */ lw     $a2, GOT_D_8008C958($gp)
/* 0368 */ lui    $a1, 0x3CA3
/* 036C */ ori    $a1, $a1, 0xD70A
/* 0370 */ lw     $a0, 0x68($sp)
/* 0374 */ addiu  $a3, $sp, 0x40
/* 0378 */ jalr   $t9
/* 037C */ lw     $a2, 0x0($a2)
/* 0380 */ beqz   $v0, .L3E0
/* 0384 */ lw     $gp, 0x28($sp)
/* 0388 */ lw     $t9, GOT_func_80014670($gp)
/* 038C */ lw     $t5, 0x64($sp)
/* 0390 */ or     $a1, $zero, $zero
/* 0394 */ jalr   $t9
/* 0398 */ lh     $a0, 0x1E($t5)
/* 039C */ lw     $v0, 0x60($sp)
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ sb     $zero, 0x0($v0)
/* 03A8 */ b      .L3E0
/* 03AC */ sb     $zero, 0x1($v0)
.L3B0:
/* 03B0 */ lw     $t9, GOT_func_80024108($gp)
/* 03B4 */ lw     $a2, GOT_D_8008C958($gp)
/* 03B8 */ lui    $a1, 0x3C23
/* 03BC */ ori    $a1, $a1, 0xD70A
/* 03C0 */ addiu  $a3, $sp, 0x40
/* 03C4 */ jalr   $t9
/* 03C8 */ lw     $a2, 0x0($a2)
/* 03CC */ beqz   $v0, .L3E0
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ lw     $t0, 0x60($sp)
/* 03D8 */ addiu  $t6, $zero, 0x3
/* 03DC */ sb     $t6, 0x0($t0)
.L3E0:
/* 03E0 */ lw     $ra, 0x2C($sp)
.L3E4:
/* 03E4 */ addiu  $sp, $sp, 0x68
/* 03E8 */ jr     $ra
/* 03EC */ nop

# export 2
glabel WGbouncyVine_update
/* 03F0 */ sw     $a0, 0x0($sp)
/* 03F4 */ jr     $ra
/* 03F8 */ nop

# export 3
glabel WGbouncyVine_print
/* 03FC */ lui    $gp, 0x0
/* 0400 */ ori    $gp, $gp, 0x0
/* 0404 */ nop
/* 0408 */ addiu  $sp, $sp, -0x28
/* 040C */ sw     $ra, 0x24($sp)
/* 0410 */ sw     $gp, 0x20($sp)
/* 0414 */ lw     $v0, 0xB8($a0)
/* 0418 */ addiu  $at, $zero, 0x3
/* 041C */ lb     $t7, 0x3F($sp)
/* 0420 */ lbu    $t6, 0x0($v0)
/* 0424 */ beql   $t6, $at, .L454
/* 0428 */ lw     $ra, 0x24($sp)
/* 042C */ beqz   $t7, .L450
/* 0430 */ lw     $t8, 0x38($sp)
/* 0434 */ lw     $t9, GOT_func_80035000($gp)
/* 0438 */ lui    $at, 0x3F80
/* 043C */ mtc1   $at, $f18
/* 0440 */ sw     $t8, 0x10($sp)
/* 0444 */ jalr   $t9
/* 0448 */ swc1   $f18, 0x14($sp)
/* 044C */ lw     $gp, 0x20($sp)
.L450:
/* 0450 */ lw     $ra, 0x24($sp)
.L454:
/* 0454 */ addiu  $sp, $sp, 0x28
/* 0458 */ jr     $ra
/* 045C */ nop

# export 4
glabel WGbouncyVine_free
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ sw     $a1, 0x4($sp)
/* 0468 */ jr     $ra
/* 046C */ nop

# export 5
glabel WGbouncyVine_getModelFlags
/* 0470 */ sw     $a0, 0x0($sp)
/* 0474 */ or     $v0, $zero, $zero
/* 0478 */ jr     $ra
/* 047C */ nop

# export 6
glabel WGbouncyVine_getStateSize
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ addiu  $v0, $zero, 0x2
/* 048C */ jr     $ra
/* 0490 */ nop
/* 0494 */ nop
/* 0498 */ nop
/* 049C */ nop

dll_rodata
ro_0:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
