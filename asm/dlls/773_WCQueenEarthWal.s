# DLL 773 (id 0x8234): WCQueenEarthWal (objects: WCQueenEarthWal)
# text 0x590, rodata 0x10, data 0x10, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WCQueenEarthWal_ctor
dll_dtor   WCQueenEarthWal_dtor
dll_export WCQueenEarthWal_setup  # 0
dll_export WCQueenEarthWal_control  # 1
dll_export WCQueenEarthWal_update  # 2
dll_export WCQueenEarthWal_print  # 3
dll_export WCQueenEarthWal_free  # 4
dll_export WCQueenEarthWal_getModelFlags  # 5
dll_export WCQueenEarthWal_getStateSize  # 6
dll_header_end

dll_got
got_import menuSet, 0x10
got_import D_8008CA24, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistanceXZ, 0x1C
got_import D_8008C958, 0x20
got_import gDLL_objfsa, 0x24
got_import objBlinkEyes, 0x28
got_import objDrawModel, 0x2C
got_import mtxfFromTransform, 0x30
got_import mtxfTransformPoint, 0x34
got_import shadowSetPosition, 0x38
got_import objSetAnim, 0x3C
dll_gp_relocs
    .word WCQueenEarthWal_fillStateTables
    .word WCQueenEarthWal_ctor
    .word WCQueenEarthWal_setup
    .word WCQueenEarthWal_control
    .word WCQueenEarthWal_print
    .word WCQueenEarthWal_placeShadow
    .word WCQueenEarthWal_stateIdle
    .word WCQueenEarthWal_thinkWait
dll_data_relocs
dll_got_end

dll_text

# called by ctor: 2 body states and 3 behaviour states
glabel WCQueenEarthWal_fillStateTables
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_8)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ addiu  $t6, $t6, %lo(WCQueenEarthWal_stateEmpty)
/* 0034 */ addiu  $t7, $t7, %lo(WCQueenEarthWal_stateIdle)
/* 0038 */ addiu  $t8, $t8, %lo(WCQueenEarthWal_thinkStart)
/* 003C */ addiu  $t9, $t9, %lo(WCQueenEarthWal_thinkWait)
/* 0040 */ addiu  $t0, $t0, %lo(WCQueenEarthWal_thinkWatch)
/* 0044 */ sw     $t6, 0x0($v0)
/* 0048 */ sw     $t7, 0x4($v0)
/* 004C */ sw     $t8, 0x0($v1)
/* 0050 */ sw     $t9, 0x4($v1)
/* 0054 */ sw     $t0, 0x8($v1)
/* 0058 */ jr     $ra
/* 005C */ nop

glabel WCQueenEarthWal_ctor
/* 0060 */ lui    $gp, 0x0
/* 0064 */ ori    $gp, $gp, 0x0
/* 0068 */ nop
/* 006C */ addiu  $sp, $sp, -0x20
/* 0070 */ sw     $ra, 0x1C($sp)
/* 0074 */ sw     $gp, 0x18($sp)
/* 0078 */ sw     $a0, 0x20($sp)
/* 007C */ lw     $t9, GOT_text($gp)
/* 0080 */ addiu  $t9, $t9, %lo(WCQueenEarthWal_fillStateTables)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ lw     $ra, 0x1C($sp)
/* 0094 */ addiu  $sp, $sp, 0x20
/* 0098 */ jr     $ra
/* 009C */ nop

glabel WCQueenEarthWal_dtor
/* 00A0 */ sw     $a0, 0x0($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 0
glabel WCQueenEarthWal_setup
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x38
/* 00BC */ sw     $ra, 0x24($sp)
/* 00C0 */ sw     $gp, 0x20($sp)
/* 00C4 */ sw     $a0, 0x38($sp)
/* 00C8 */ sw     $a1, 0x3C($sp)
/* 00CC */ sw     $a2, 0x40($sp)
/* 00D0 */ lw     $t9, GOT_data($gp)
/* 00D4 */ lw     $t6, 0x38($sp)
/* 00D8 */ lw     $t8, GOT_data($gp)
/* 00DC */ lw     $t9, %lo(data_4)($t9)
/* 00E0 */ lw     $t7, 0xB8($t6)
/* 00E4 */ lw     $t8, %lo(data_0)($t8)
/* 00E8 */ sw     $t9, 0x2C($sp)
/* 00EC */ lw     $t9, GOT_menuSet($gp)
/* 00F0 */ addiu  $a0, $zero, 0x35
/* 00F4 */ sw     $t7, 0x34($sp)
/* 00F8 */ jalr   $t9
/* 00FC */ sw     $t8, 0x30($sp)
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ lw     $a1, 0x34($sp)
/* 0108 */ addiu  $t0, $zero, 0x2
/* 010C */ lw     $t1, GOT_D_8008CA24($gp)
/* 0110 */ addiu  $a1, $a1, 0x34C
/* 0114 */ sw     $a1, 0x28($sp)
/* 0118 */ lw     $t1, 0x4($t1)
/* 011C */ sw     $t0, 0x10($sp)
/* 0120 */ lw     $a0, 0x38($sp)
/* 0124 */ lw     $t2, 0x0($t1)
/* 0128 */ addiu  $a2, $zero, -0x1FFF
/* 012C */ addiu  $a3, $zero, 0x31C6
/* 0130 */ lw     $t9, 0xC($t2)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ lw     $a0, 0x28($sp)
/* 0144 */ or     $a1, $zero, $zero
/* 0148 */ lw     $t3, GOT_D_8008CA24($gp)
/* 014C */ addiu  $a2, $sp, 0x30
/* 0150 */ addiu  $a3, $zero, 0x2
/* 0154 */ lw     $t3, 0x4($t3)
/* 0158 */ lw     $t4, 0x0($t3)
/* 015C */ lw     $t9, 0x1C($t4)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $v0, 0x34($sp)
/* 016C */ lw     $gp, 0x20($sp)
/* 0170 */ lbu    $t5, 0x7F5($v0)
/* 0174 */ ori    $t6, $t5, 0x2
/* 0178 */ sb     $t6, 0x7F5($v0)
/* 017C */ lw     $ra, 0x24($sp)
/* 0180 */ jr     $ra
/* 0184 */ addiu  $sp, $sp, 0x38

# export 1
glabel WCQueenEarthWal_control
/* 0188 */ lui    $gp, 0x0
/* 018C */ ori    $gp, $gp, 0x0
/* 0190 */ nop
/* 0194 */ addiu  $sp, $sp, -0x30
/* 0198 */ sw     $s1, 0x24($sp)
/* 019C */ or     $s1, $a0, $zero
/* 01A0 */ sw     $ra, 0x2C($sp)
/* 01A4 */ sw     $gp, 0x28($sp)
/* 01A8 */ sw     $s0, 0x20($sp)
/* 01AC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01B0 */ lw     $s0, 0xB8($s1)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ addiu  $a0, $s1, 0x18
/* 01C4 */ addiu  $a1, $v0, 0x18
/* 01C8 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ swc1   $f0, 0x828($s0)
/* 01DC */ or     $a0, $s1, $zero
/* 01E0 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 01E4 */ lw     $t6, GOT_bss($gp)
/* 01E8 */ lw     $t7, GOT_bss($gp)
/* 01EC */ lw     $t8, 0x0($t8)
/* 01F0 */ lw     $at, GOT_D_8008C958($gp)
/* 01F4 */ addiu  $t6, $t6, %lo(bss_0)
/* 01F8 */ addiu  $t7, $t7, %lo(bss_8)
/* 01FC */ sw     $t7, 0x14($sp)
/* 0200 */ sw     $t6, 0x10($sp)
/* 0204 */ lw     $t9, 0x0($t8)
/* 0208 */ lwc1   $f2, 0x0($at)
/* 020C */ or     $a1, $s0, $zero
/* 0210 */ lw     $t9, 0x8($t9)  # gDLL_objfsa[1]
/* 0214 */ mfc1   $a2, $f2
/* 0218 */ mfc1   $a3, $f2
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ or     $a0, $s1, $zero
/* 022C */ addiu  $a1, $s0, 0x34C
/* 0230 */ lw     $t0, GOT_D_8008CA24($gp)
/* 0234 */ lw     $t0, 0x4($t0)
/* 0238 */ lw     $t1, 0x0($t0)
/* 023C */ lw     $t9, 0x4($t1)
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ addiu  $a1, $s0, 0x804
/* 0254 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ or     $a0, $s1, $zero
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ addiu  $t9, $t9, %lo(WCQueenEarthWal_placeShadow)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x28($sp)
/* 027C */ lw     $ra, 0x2C($sp)
/* 0280 */ lw     $s0, 0x20($sp)
/* 0284 */ lw     $s1, 0x24($sp)
/* 0288 */ jr     $ra
/* 028C */ addiu  $sp, $sp, 0x30

# export 2
glabel WCQueenEarthWal_update
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ jr     $ra
/* 0298 */ nop

# export 3
glabel WCQueenEarthWal_print
/* 029C */ lui    $gp, 0x0
/* 02A0 */ ori    $gp, $gp, 0x0
/* 02A4 */ nop
/* 02A8 */ addiu  $sp, $sp, -0x30
/* 02AC */ sw     $ra, 0x24($sp)
/* 02B0 */ sw     $gp, 0x20($sp)
/* 02B4 */ lb     $t6, 0x47($sp)
/* 02B8 */ lw     $v0, 0xB8($a0)
/* 02BC */ lw     $t7, 0x40($sp)
/* 02C0 */ beqz   $t6, .L314
/* 02C4 */ lui    $at, 0x3F80
/* 02C8 */ lw     $t9, GOT_objDrawModel($gp)
/* 02CC */ mtc1   $at, $f4
/* 02D0 */ sw     $t7, 0x10($sp)
/* 02D4 */ sw     $v0, 0x2C($sp)
/* 02D8 */ sw     $a0, 0x30($sp)
/* 02DC */ jalr   $t9
/* 02E0 */ swc1   $f4, 0x14($sp)
/* 02E4 */ lw     $gp, 0x20($sp)
/* 02E8 */ lw     $v0, 0x2C($sp)
/* 02EC */ lw     $a0, 0x30($sp)
/* 02F0 */ lw     $t8, GOT_D_8008CA24($gp)
/* 02F4 */ or     $a2, $zero, $zero
/* 02F8 */ addiu  $a1, $v0, 0x34C
/* 02FC */ lw     $t8, 0x4($t8)
/* 0300 */ lw     $t9, 0x0($t8)
/* 0304 */ lw     $t9, 0x10($t9)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x20($sp)
.L314:
/* 0314 */ lw     $ra, 0x24($sp)
/* 0318 */ addiu  $sp, $sp, 0x30
/* 031C */ jr     $ra
/* 0320 */ nop

# export 4
glabel WCQueenEarthWal_free
/* 0324 */ sw     $a0, 0x0($sp)
/* 0328 */ sw     $a1, 0x4($sp)
/* 032C */ jr     $ra
/* 0330 */ nop

# export 5
glabel WCQueenEarthWal_getModelFlags
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ or     $v0, $zero, $zero
/* 033C */ jr     $ra
/* 0340 */ nop

# export 6
glabel WCQueenEarthWal_getStateSize
/* 0344 */ sw     $a0, 0x0($sp)
/* 0348 */ sw     $a1, 0x4($sp)
/* 034C */ addiu  $v0, $zero, 0x82C
/* 0350 */ jr     $ra
/* 0354 */ nop

# shadow at a point 8 in front of it
glabel WCQueenEarthWal_placeShadow
/* 0358 */ lui    $gp, 0x0
/* 035C */ ori    $gp, $gp, 0x0
/* 0360 */ nop
/* 0364 */ addiu  $sp, $sp, -0x98
/* 0368 */ sw     $s0, 0x24($sp)
/* 036C */ or     $s0, $a0, $zero
/* 0370 */ sw     $ra, 0x2C($sp)
/* 0374 */ sw     $gp, 0x28($sp)
/* 0378 */ lwc1   $f4, 0xC($s0)
/* 037C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0380 */ lui    $at, 0x3F80
/* 0384 */ swc1   $f4, 0x8C($sp)
/* 0388 */ lwc1   $f6, 0x10($s0)
/* 038C */ mtc1   $at, $f10
/* 0390 */ addiu  $a0, $sp, 0x40
/* 0394 */ swc1   $f6, 0x90($sp)
/* 0398 */ lwc1   $f8, 0x14($s0)
/* 039C */ addiu  $a1, $sp, 0x80
/* 03A0 */ swc1   $f8, 0x94($sp)
/* 03A4 */ lh     $t6, 0x0($s0)
/* 03A8 */ sh     $t6, 0x80($sp)
/* 03AC */ lh     $t7, 0x2($s0)
/* 03B0 */ sh     $t7, 0x82($sp)
/* 03B4 */ lh     $t8, 0x4($s0)
/* 03B8 */ swc1   $f10, 0x88($sp)
/* 03BC */ jalr   $t9
/* 03C0 */ sh     $t8, 0x84($sp)
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ mtc1   $zero, $f0
/* 03CC */ addiu  $t9, $sp, 0x3C
/* 03D0 */ sw     $t9, 0x10($sp)
/* 03D4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 03D8 */ addiu  $t0, $sp, 0x38
/* 03DC */ addiu  $t1, $sp, 0x34
/* 03E0 */ mfc1   $a1, $f0
/* 03E4 */ mfc1   $a2, $f0
/* 03E8 */ sw     $t1, 0x18($sp)
/* 03EC */ sw     $t0, 0x14($sp)
/* 03F0 */ addiu  $a0, $sp, 0x40
/* 03F4 */ jalr   $t9
/* 03F8 */ lui    $a3, 0x4100
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ or     $a0, $s0, $zero
/* 0404 */ lw     $a1, 0x3C($sp)
/* 0408 */ lw     $t9, GOT_shadowSetPosition($gp)
/* 040C */ lw     $a2, 0x38($sp)
/* 0410 */ lw     $a3, 0x34($sp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x28($sp)
/* 0420 */ lw     $ra, 0x2C($sp)
/* 0424 */ lw     $s0, 0x24($sp)
/* 0428 */ addiu  $sp, $sp, 0x98
/* 042C */ jr     $ra
/* 0430 */ nop

# body state 0: returns 0
glabel WCQueenEarthWal_stateEmpty
/* 0434 */ sw     $a0, 0x0($sp)
/* 0438 */ sw     $a1, 0x4($sp)
/* 043C */ sw     $a2, 0x8($sp)
/* 0440 */ or     $v0, $zero, $zero
/* 0444 */ jr     $ra
/* 0448 */ nop

# body state 1: animation 0x1C
glabel WCQueenEarthWal_stateIdle
/* 044C */ lui    $gp, 0x0
/* 0450 */ ori    $gp, $gp, 0x0
/* 0454 */ nop
/* 0458 */ addiu  $sp, $sp, -0x20
/* 045C */ sw     $ra, 0x1C($sp)
/* 0460 */ sw     $gp, 0x18($sp)
/* 0464 */ sw     $a1, 0x24($sp)
/* 0468 */ sw     $a2, 0x28($sp)
/* 046C */ lw     $t6, 0x24($sp)
/* 0470 */ lb     $t7, 0x272($t6)
/* 0474 */ beql   $t7, $zero, .L4A8
/* 0478 */ or     $v0, $zero, $zero
/* 047C */ lw     $t9, GOT_objSetAnim($gp)
/* 0480 */ addiu  $a1, $zero, 0x1C
/* 0484 */ addiu  $a2, $zero, 0x0
/* 0488 */ jalr   $t9
/* 048C */ or     $a3, $zero, $zero
/* 0490 */ lw     $gp, 0x18($sp)
/* 0494 */ lw     $t8, 0x24($sp)
/* 0498 */ lw     $at, GOT_ro($gp)
/* 049C */ lwc1   $f4, %lo(ro_0)($at)
/* 04A0 */ swc1   $f4, 0x298($t8)
/* 04A4 */ or     $v0, $zero, $zero
.L4A8:
/* 04A8 */ lw     $ra, 0x1C($sp)
/* 04AC */ addiu  $sp, $sp, 0x20
/* 04B0 */ jr     $ra
/* 04B4 */ nop

# behaviour 0: goes to behaviour 1
glabel WCQueenEarthWal_thinkStart
/* 04B8 */ sw     $a0, 0x0($sp)
/* 04BC */ sw     $a1, 0x4($sp)
/* 04C0 */ sw     $a2, 0x8($sp)
/* 04C4 */ addiu  $v0, $zero, 0x2
/* 04C8 */ jr     $ra
/* 04CC */ nop

# behaviour 1: no head turning until field 0x828 is under 100
glabel WCQueenEarthWal_thinkWait
/* 04D0 */ lui    $gp, 0x0
/* 04D4 */ ori    $gp, $gp, 0x0
/* 04D8 */ nop
/* 04DC */ addiu  $sp, $sp, -0x28
/* 04E0 */ sw     $ra, 0x1C($sp)
/* 04E4 */ sw     $gp, 0x18($sp)
/* 04E8 */ sw     $a2, 0x30($sp)
/* 04EC */ lb     $t6, 0x273($a1)
/* 04F0 */ lw     $v0, 0xB8($a0)
/* 04F4 */ beql   $t6, $zero, .L534
/* 04F8 */ lui    $at, 0x42C8
/* 04FC */ lbu    $t7, 0x7F5($v0)
/* 0500 */ lw     $t9, GOT_gDLL_objfsa($gp)
/* 0504 */ addiu  $a2, $zero, 0x1
/* 0508 */ ori    $t8, $t7, 0x1
/* 050C */ sb     $t8, 0x7F5($v0)
/* 0510 */ lw     $t9, 0x0($t9)
/* 0514 */ sw     $v0, 0x24($sp)
/* 0518 */ lw     $t0, 0x0($t9)
/* 051C */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x18($sp)
/* 052C */ lw     $v0, 0x24($sp)
/* 0530 */ lui    $at, 0x42C8
.L534:
/* 0534 */ mtc1   $at, $f6
/* 0538 */ lwc1   $f4, 0x828($v0)
/* 053C */ or     $v0, $zero, $zero
/* 0540 */ lw     $ra, 0x1C($sp)
/* 0544 */ c.lt.s $f4, $f6
/* 0548 */ nop
/* 054C */ bc1f   .L55C
/* 0550 */ nop
/* 0554 */ b      .L55C
/* 0558 */ addiu  $v0, $zero, 0x3
.L55C:
/* 055C */ jr     $ra
/* 0560 */ addiu  $sp, $sp, 0x28

# behaviour 2: allows the head to turn
glabel WCQueenEarthWal_thinkWatch
/* 0564 */ sw     $a2, 0x8($sp)
/* 0568 */ lb     $t6, 0x273($a1)
/* 056C */ lw     $v0, 0xB8($a0)
/* 0570 */ beql   $t6, $zero, .L588
/* 0574 */ or     $v0, $zero, $zero
/* 0578 */ lbu    $t7, 0x7F5($v0)
/* 057C */ andi   $t8, $t7, 0xFFFE
/* 0580 */ sb     $t8, 0x7F5($v0)
/* 0584 */ or     $v0, $zero, $zero
.L588:
/* 0588 */ jr     $ra
/* 058C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000008
data_4:
    .word 0x000A0023
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x18
