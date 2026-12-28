# DLL 718 (id 0x81FD): PerchObject (objects: PerchObject)
# text 0x5A0, rodata 0x90, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   PerchObject_ctor
dll_dtor   PerchObject_dtor
dll_export PerchObject_setup  # 0
dll_export PerchObject_control  # 1
dll_export PerchObject_update  # 2
dll_export PerchObject_print  # 3
dll_export PerchObject_free  # 4
dll_export PerchObject_getModelFlags  # 5
dll_export PerchObject_getStateSize  # 6
dll_export PerchObject_kyteCommand  # 7
dll_export PerchObject_emptyExport8  # 8
dll_export PerchObject_kyteQuery  # 9
dll_export PerchObject_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_walkgroups, 0x14
got_import objGetSidekick, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistanceSquared, 0x20
got_import vec3fDistanceSquaredXZ, 0x24
got_import gDLL_hud, 0x28
got_import bitTableSet, 0x2C
got_import objDrawModel, 0x30
got_import objFreeObjectType, 0x34
got_import bitTableGet, 0x38
dll_gp_relocs
    .word PerchObject_setup
    .word PerchObject_control
    .word PerchObject_print
    .word PerchObject_free
    .word PerchObject_kyteCommand
    .word PerchObject_kyteQuery
    .word PerchObject_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel PerchObject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel PerchObject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel PerchObject_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $a1, $zero, 0x30
/* 0040 */ sb     $zero, 0x0($v0)
/* 0044 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0048 */ sw     $a0, 0x20($sp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $a0, 0x20($sp)
/* 005C */ lw     $t6, GOT_text($gp)
/* 0060 */ addiu  $t6, $t6, %lo(PerchObject_seqCallback)
/* 0064 */ sw     $t6, 0xBC($a0)
/* 0068 */ lw     $ra, 0x1C($sp)
/* 006C */ jr     $ra
/* 0070 */ addiu  $sp, $sp, 0x20

# export 1
glabel PerchObject_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x30
/* 0084 */ sw     $ra, 0x1C($sp)
/* 0088 */ sw     $gp, 0x18($sp)
/* 008C */ lw     $v1, 0xB8($a0)
/* 0090 */ lw     $a2, 0x4C($a0)
/* 0094 */ addiu  $at, $zero, 0x1
/* 0098 */ lbu    $v0, 0x0($v1)
/* 009C */ beqz   $v0, .LB4
/* 00A0 */ nop
/* 00A4 */ beq    $v0, $at, .LF0
/* 00A8 */ nop
/* 00AC */ b      .L250
/* 00B0 */ lw     $ra, 0x1C($sp)
.LB4:
/* 00B4 */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 00B8 */ lhu    $a1, 0x1A($a2)
/* 00BC */ sw     $v1, 0x2C($sp)
/* 00C0 */ lw     $t6, 0x0($t6)
/* 00C4 */ lw     $t7, 0x0($t6)
/* 00C8 */ lw     $t9, 0x34($t7)  # gDLL_walkgroups[12]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $v1, 0x2C($sp)
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ beqz   $v0, .L24C
/* 00E0 */ sw     $v0, 0x4($v1)
/* 00E4 */ addiu  $t8, $zero, 0x1
/* 00E8 */ b      .L24C
/* 00EC */ sb     $t8, 0x0($v1)
.LF0:
/* 00F0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00F4 */ sw     $v1, 0x2C($sp)
/* 00F8 */ sw     $a2, 0x28($sp)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lw     $v1, 0x2C($sp)
/* 010C */ beqz   $v0, .L24C
/* 0110 */ sw     $v0, 0x24($sp)
/* 0114 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0118 */ sw     $v1, 0x2C($sp)
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $t0, 0x28($sp)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $v1, 0x2C($sp)
/* 0130 */ lbu    $t1, 0x1E($t0)
/* 0134 */ or     $a2, $v0, $zero
/* 0138 */ beqz   $t1, .L198
/* 013C */ nop
/* 0140 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0144 */ lw     $a1, 0x4($v1)
/* 0148 */ addiu  $a0, $v0, 0x18
/* 014C */ jalr   $t9
/* 0150 */ addiu  $a1, $a1, 0x8
/* 0154 */ lw     $t2, 0x28($sp)
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ or     $v1, $zero, $zero
/* 0160 */ lbu    $v0, 0x18($t2)
/* 0164 */ multu  $v0, $v0
/* 0168 */ mflo   $t3
/* 016C */ mtc1   $t3, $f4
/* 0170 */ nop
/* 0174 */ cvt.s.w $f6, $f4
/* 0178 */ c.le.s $f0, $f6
/* 017C */ nop
/* 0180 */ bc1fl  .L190
/* 0184 */ andi   $t4, $v1, 0xFF
/* 0188 */ addiu  $v1, $zero, 0x1
/* 018C */ andi   $t4, $v1, 0xFF
.L190:
/* 0190 */ b      .L1EC
/* 0194 */ or     $v1, $t4, $zero
.L198:
/* 0198 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 019C */ lw     $a1, 0x4($v1)
/* 01A0 */ addiu  $a0, $a2, 0x18
/* 01A4 */ jalr   $t9
/* 01A8 */ addiu  $a1, $a1, 0x8
/* 01AC */ lw     $t5, 0x28($sp)
/* 01B0 */ lw     $gp, 0x18($sp)
/* 01B4 */ or     $v1, $zero, $zero
/* 01B8 */ lbu    $v0, 0x18($t5)
/* 01BC */ multu  $v0, $v0
/* 01C0 */ mflo   $t6
/* 01C4 */ mtc1   $t6, $f8
/* 01C8 */ nop
/* 01CC */ cvt.s.w $f10, $f8
/* 01D0 */ c.le.s $f0, $f10
/* 01D4 */ nop
/* 01D8 */ bc1fl  .L1E8
/* 01DC */ andi   $t7, $v1, 0xFF
/* 01E0 */ addiu  $v1, $zero, 0x1
/* 01E4 */ andi   $t7, $v1, 0xFF
.L1E8:
/* 01E8 */ or     $v1, $t7, $zero
.L1EC:
/* 01EC */ beqz   $v1, .L24C
/* 01F0 */ lw     $a0, 0x24($sp)
/* 01F4 */ lw     $t9, 0x68($a0)
/* 01F8 */ addiu  $a1, $zero, 0x1
/* 01FC */ lw     $t8, 0x0($t9)
/* 0200 */ lw     $t9, 0x3C($t8)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x18($sp)
/* 0210 */ addiu  $a0, $zero, 0x1
/* 0214 */ lw     $t0, GOT_gDLL_hud($gp)
/* 0218 */ lw     $t0, 0x0($t0)
/* 021C */ lw     $t1, 0x0($t0)
/* 0220 */ lw     $t9, 0x20($t1)  # gDLL_hud[7]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ beqz   $v0, .L24C
/* 0230 */ lw     $gp, 0x18($sp)
/* 0234 */ lw     $t9, GOT_bitTableSet($gp)
/* 0238 */ lw     $t2, 0x28($sp)
/* 023C */ addiu  $a0, $zero, 0x46E
/* 0240 */ jalr   $t9
/* 0244 */ lhu    $a1, 0x1A($t2)
/* 0248 */ lw     $gp, 0x18($sp)
.L24C:
/* 024C */ lw     $ra, 0x1C($sp)
.L250:
/* 0250 */ addiu  $sp, $sp, 0x30
/* 0254 */ jr     $ra
/* 0258 */ nop

# export 2
glabel PerchObject_update
/* 025C */ sw     $a0, 0x0($sp)
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 3
glabel PerchObject_print
/* 0268 */ lui    $gp, 0x0
/* 026C */ ori    $gp, $gp, 0x0
/* 0270 */ nop
/* 0274 */ addiu  $sp, $sp, -0x28
/* 0278 */ sw     $ra, 0x24($sp)
/* 027C */ sw     $gp, 0x20($sp)
/* 0280 */ lb     $t6, 0x3F($sp)
/* 0284 */ lw     $t7, 0x38($sp)
/* 0288 */ lui    $at, 0x3F80
/* 028C */ beql   $t6, $zero, .L2B0
/* 0290 */ lw     $ra, 0x24($sp)
/* 0294 */ lw     $t9, GOT_objDrawModel($gp)
/* 0298 */ mtc1   $at, $f18
/* 029C */ sw     $t7, 0x10($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f18, 0x14($sp)
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ lw     $ra, 0x24($sp)
.L2B0:
/* 02B0 */ addiu  $sp, $sp, 0x28
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 4
glabel PerchObject_free
/* 02BC */ lui    $gp, 0x0
/* 02C0 */ ori    $gp, $gp, 0x0
/* 02C4 */ nop
/* 02C8 */ addiu  $sp, $sp, -0x20
/* 02CC */ sw     $ra, 0x1C($sp)
/* 02D0 */ sw     $gp, 0x18($sp)
/* 02D4 */ sw     $a1, 0x24($sp)
/* 02D8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 02DC */ addiu  $a1, $zero, 0x30
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x18($sp)
/* 02EC */ lw     $ra, 0x1C($sp)
/* 02F0 */ addiu  $sp, $sp, 0x20
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 5
glabel PerchObject_getModelFlags
/* 02FC */ sw     $a0, 0x0($sp)
/* 0300 */ or     $v0, $zero, $zero
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 6
glabel PerchObject_getStateSize
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ sw     $a1, 0x4($sp)
/* 0314 */ addiu  $v0, $zero, 0x8
/* 0318 */ jr     $ra
/* 031C */ nop

# 5: Kyte has landed: sets the bit of its spot
# export 7
glabel PerchObject_kyteCommand
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ addiu  $sp, $sp, -0x20
/* 0330 */ sw     $ra, 0x1C($sp)
/* 0334 */ sw     $gp, 0x18($sp)
/* 0338 */ addiu  $at, $zero, 0x5
/* 033C */ lw     $v0, 0xB8($a0)
/* 0340 */ bne    $a1, $at, .L374
/* 0344 */ or     $v1, $zero, $zero
/* 0348 */ lw     $t6, 0x4($v0)
/* 034C */ addiu  $at, $zero, -0x1
/* 0350 */ lh     $a0, 0x32($t6)
/* 0354 */ beql   $a0, $at, .L374
/* 0358 */ addiu  $v1, $zero, 0x1
/* 035C */ lw     $t9, GOT_bitTableSet($gp)
/* 0360 */ addiu  $a1, $zero, 0x1
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x18($sp)
/* 0370 */ addiu  $v1, $zero, 0x1
.L374:
/* 0374 */ or     $v0, $v1, $zero
/* 0378 */ lw     $ra, 0x1C($sp)
/* 037C */ addiu  $sp, $sp, 0x20
/* 0380 */ jr     $ra
/* 0384 */ nop

# returns 0
# export 8
glabel PerchObject_emptyExport8
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ sw     $a1, 0x4($sp)
/* 0390 */ sw     $a2, 0x8($sp)
/* 0394 */ or     $v0, $zero, $zero
/* 0398 */ jr     $ra
/* 039C */ nop

# 0 already used, 1 height above Kyte, 2 rest time 250, 3 no
# export 9
glabel PerchObject_kyteQuery
/* 03A0 */ lui    $gp, 0x0
/* 03A4 */ ori    $gp, $gp, 0x0
/* 03A8 */ nop
/* 03AC */ addiu  $sp, $sp, -0x20
/* 03B0 */ sw     $ra, 0x1C($sp)
/* 03B4 */ sw     $gp, 0x18($sp)
/* 03B8 */ sw     $a0, 0x20($sp)
/* 03BC */ sw     $a2, 0x28($sp)
/* 03C0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 03C4 */ sw     $a1, 0x24($sp)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $a1, 0x24($sp)
/* 03D4 */ lw     $a0, 0x20($sp)
/* 03D8 */ lw     $gp, 0x18($sp)
/* 03DC */ or     $v1, $v0, $zero
/* 03E0 */ beqz   $a1, .L40C
/* 03E4 */ lw     $a2, 0xB8($a0)
/* 03E8 */ addiu  $at, $zero, 0x1
/* 03EC */ beq    $a1, $at, .L424
/* 03F0 */ addiu  $at, $zero, 0x2
/* 03F4 */ beq    $a1, $at, .L440
/* 03F8 */ addiu  $at, $zero, 0x3
/* 03FC */ beq    $a1, $at, .L448
/* 0400 */ or     $v0, $zero, $zero
/* 0404 */ b      .L450
/* 0408 */ nop
.L40C:
/* 040C */ lw     $t9, GOT_bitTableGet($gp)
/* 0410 */ lw     $t6, 0x4($a2)
/* 0414 */ jalr   $t9
/* 0418 */ lh     $a0, 0x32($t6)
/* 041C */ b      .L450
/* 0420 */ lw     $gp, 0x18($sp)
.L424:
/* 0424 */ lwc1   $f4, 0x10($a0)
/* 0428 */ lwc1   $f6, 0x10($v1)
/* 042C */ lw     $t7, 0x28($sp)
/* 0430 */ addiu  $v0, $zero, 0x1
/* 0434 */ sub.s  $f8, $f4, $f6
/* 0438 */ b      .L450
/* 043C */ swc1   $f8, 0x0($t7)
.L440:
/* 0440 */ b      .L450
/* 0444 */ addiu  $v0, $zero, 0xFA
.L448:
/* 0448 */ b      .L450
/* 044C */ or     $v0, $zero, $zero
.L450:
/* 0450 */ lw     $ra, 0x1C($sp)
/* 0454 */ addiu  $sp, $sp, 0x20
/* 0458 */ jr     $ra
/* 045C */ nop

# 4: target for perching
# export 10
glabel PerchObject_getKyteTargetType
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ addiu  $v0, $zero, 0x4
/* 0468 */ jr     $ra
/* 046C */ nop

# player near: offers Kyte's command 1, choosing it sets bit 0x46E
glabel PerchObject_seqCallback
/* 0470 */ lui    $gp, 0x0
/* 0474 */ ori    $gp, $gp, 0x0
/* 0478 */ nop
/* 047C */ addiu  $sp, $sp, -0x30
/* 0480 */ sw     $ra, 0x1C($sp)
/* 0484 */ sw     $gp, 0x18($sp)
/* 0488 */ sw     $a0, 0x30($sp)
/* 048C */ sw     $a1, 0x34($sp)
/* 0490 */ sw     $a2, 0x38($sp)
/* 0494 */ sw     $a3, 0x3C($sp)
/* 0498 */ lw     $t9, GOT_objGetSidekick($gp)
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $v1, 0x30($sp)
/* 04A8 */ lw     $gp, 0x18($sp)
/* 04AC */ lw     $t6, 0xB8($v1)
/* 04B0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 04B4 */ sw     $t6, 0x24($sp)
/* 04B8 */ lw     $t7, 0x4C($v1)
/* 04BC */ jalr   $t9
/* 04C0 */ sw     $t7, 0x20($sp)
/* 04C4 */ beqz   $v0, .L588
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ lw     $t9, GOT_objGetPlayer($gp)
/* 04D0 */ sw     $v0, 0x28($sp)
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ lw     $t8, 0x24($sp)
/* 04E4 */ addiu  $a0, $v0, 0x18
/* 04E8 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 04EC */ lw     $a1, 0x4($t8)
/* 04F0 */ jalr   $t9
/* 04F4 */ addiu  $a1, $a1, 0x8
/* 04F8 */ lw     $t9, 0x20($sp)
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ lw     $a2, 0x28($sp)
/* 0504 */ lbu    $v0, 0x18($t9)
/* 0508 */ multu  $v0, $v0
/* 050C */ mflo   $t0
/* 0510 */ mtc1   $t0, $f4
/* 0514 */ nop
/* 0518 */ cvt.s.w $f6, $f4
/* 051C */ c.le.s $f0, $f6
/* 0520 */ nop
/* 0524 */ bc1fl  .L58C
/* 0528 */ or     $v0, $zero, $zero
/* 052C */ lw     $t1, 0x68($a2)
/* 0530 */ or     $a0, $a2, $zero
/* 0534 */ addiu  $a1, $zero, 0x1
/* 0538 */ lw     $t2, 0x0($t1)
/* 053C */ lw     $t9, 0x3C($t2)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x18($sp)
/* 054C */ addiu  $a0, $zero, 0x1
/* 0550 */ lw     $t3, GOT_gDLL_hud($gp)
/* 0554 */ lw     $t3, 0x0($t3)
/* 0558 */ lw     $t4, 0x0($t3)
/* 055C */ lw     $t9, 0x20($t4)  # gDLL_hud[7]
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ beqz   $v0, .L588
/* 056C */ lw     $gp, 0x18($sp)
/* 0570 */ lw     $t9, GOT_bitTableSet($gp)
/* 0574 */ lw     $t5, 0x20($sp)
/* 0578 */ addiu  $a0, $zero, 0x46E
/* 057C */ jalr   $t9
/* 0580 */ lhu    $a1, 0x1A($t5)
/* 0584 */ lw     $gp, 0x18($sp)
.L588:
/* 0588 */ or     $v0, $zero, $zero
.L58C:
/* 058C */ lw     $ra, 0x1C($sp)
/* 0590 */ addiu  $sp, $sp, 0x30
/* 0594 */ jr     $ra
/* 0598 */ nop
/* 059C */ nop

dll_rodata
ro_0:
    .asciz " Could Not Find node %i "
    .balign 4
    .asciz "should activate the command\n"
    .balign 4
    .asciz " Kyte Landed Action "
    .balign 4
    .asciz "\n\n Setting Used Bit \n\n"
    .balign 4
    .asciz "should activate the command\n"
    .balign 4
    .word 0x00000000
