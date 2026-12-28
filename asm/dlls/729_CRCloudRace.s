# DLL 729 (id 0x8208): CRCloudRace (objects: CRCloudRace)
# text 0x540, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CRCloudRace_ctor
dll_dtor   CRCloudRace_dtor
dll_export CRCloudRace_setup  # 0
dll_export CRCloudRace_control  # 1
dll_export CRCloudRace_update  # 2
dll_export CRCloudRace_print  # 3
dll_export CRCloudRace_free  # 4
dll_export CRCloudRace_getModelFlags  # 5
dll_export CRCloudRace_getStateSize  # 6
dll_header_end

dll_got
got_import viSetMinFrames, 0x10
got_import objDrawModel, 0x14
got_import objGetPlayer, 0x18
got_import bitTableGet, 0x1C
got_import bitTableSet, 0x20
got_import envLightFxStart, 0x24
got_import gDLL_gameplay, 0x28
got_import objFindNearestInGroup, 0x2C
dll_gp_relocs
    .word CRCloudRace_setup
    .word CRCloudRace_control
    .word CRCloudRace_print
    .word CRCloudRace_runStates
    .word CRCloudRace_stateRacing
dll_data_relocs
dll_got_end

dll_text

glabel CRCloudRace_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CRCloudRace_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CRCloudRace_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $t6, GOT_text($gp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ addiu  $t7, $zero, 0x2
/* 0038 */ addiu  $t6, $t6, %lo(CRCloudRace_seqCallback)
/* 003C */ sw     $t6, 0xBC($a0)
/* 0040 */ sb     $t7, 0x4($v0)
/* 0044 */ jr     $ra
/* 0048 */ nop

# export 1
glabel CRCloudRace_control
/* 004C */ lui    $gp, 0x0
/* 0050 */ ori    $gp, $gp, 0x0
/* 0054 */ nop
/* 0058 */ addiu  $sp, $sp, -0x28
/* 005C */ sw     $ra, 0x1C($sp)
/* 0060 */ sw     $gp, 0x18($sp)
/* 0064 */ sw     $a0, 0x28($sp)
/* 0068 */ lw     $t6, 0x28($sp)
/* 006C */ lw     $t9, GOT_viSetMinFrames($gp)
/* 0070 */ addiu  $a0, $zero, 0x1
/* 0074 */ lw     $t7, 0xB8($t6)
/* 0078 */ jalr   $t9
/* 007C */ sw     $t7, 0x24($sp)
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $a0, 0x28($sp)
/* 0088 */ lw     $t9, GOT_text($gp)
/* 008C */ addiu  $t9, $t9, %lo(CRCloudRace_runStates)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $v0, 0x24($sp)
/* 009C */ addiu  $at, $zero, -0x2
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lbu    $t8, 0x5($v0)
/* 00A8 */ and    $t9, $t8, $at
/* 00AC */ sb     $t9, 0x5($v0)
/* 00B0 */ lw     $ra, 0x1C($sp)
/* 00B4 */ jr     $ra
/* 00B8 */ addiu  $sp, $sp, 0x28

# export 2
glabel CRCloudRace_update
/* 00BC */ sw     $a0, 0x0($sp)
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 3
glabel CRCloudRace_print
/* 00C8 */ lui    $gp, 0x0
/* 00CC */ ori    $gp, $gp, 0x0
/* 00D0 */ nop
/* 00D4 */ addiu  $sp, $sp, -0x28
/* 00D8 */ sw     $ra, 0x24($sp)
/* 00DC */ sw     $gp, 0x20($sp)
/* 00E0 */ lb     $t6, 0x3F($sp)
/* 00E4 */ lw     $t7, 0x38($sp)
/* 00E8 */ lui    $at, 0x3F80
/* 00EC */ beql   $t6, $zero, .L110
/* 00F0 */ lw     $ra, 0x24($sp)
/* 00F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 00F8 */ mtc1   $at, $f18
/* 00FC */ sw     $t7, 0x10($sp)
/* 0100 */ jalr   $t9
/* 0104 */ swc1   $f18, 0x14($sp)
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ lw     $ra, 0x24($sp)
.L110:
/* 0110 */ addiu  $sp, $sp, 0x28
/* 0114 */ jr     $ra
/* 0118 */ nop

# export 4
glabel CRCloudRace_free
/* 011C */ sw     $a0, 0x0($sp)
/* 0120 */ sw     $a1, 0x4($sp)
/* 0124 */ jr     $ra
/* 0128 */ nop

# export 5
glabel CRCloudRace_getModelFlags
/* 012C */ sw     $a0, 0x0($sp)
/* 0130 */ or     $v0, $zero, $zero
/* 0134 */ jr     $ra
/* 0138 */ nop

# export 6
glabel CRCloudRace_getStateSize
/* 013C */ sw     $a0, 0x0($sp)
/* 0140 */ sw     $a1, 0x4($sp)
/* 0144 */ addiu  $v0, $zero, 0x8
/* 0148 */ jr     $ra
/* 014C */ nop

# sequence callback: only sets flag 1
glabel CRCloudRace_seqCallback
/* 0150 */ sw     $a1, 0x4($sp)
/* 0154 */ sw     $a2, 0x8($sp)
/* 0158 */ sw     $a3, 0xC($sp)
/* 015C */ lw     $v1, 0xB8($a0)
/* 0160 */ or     $v0, $zero, $zero
/* 0164 */ lbu    $t6, 0x5($v1)
/* 0168 */ ori    $t7, $t6, 0x1
/* 016C */ sb     $t7, 0x5($v1)
/* 0170 */ jr     $ra
/* 0174 */ nop

# race state: 2 waits until the player rides, 3 running, 4 finished, 5 back to 2
glabel CRCloudRace_runStates
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x30
/* 0188 */ sw     $ra, 0x24($sp)
/* 018C */ sw     $gp, 0x20($sp)
/* 0190 */ sw     $a0, 0x30($sp)
/* 0194 */ lw     $t6, 0x30($sp)
/* 0198 */ lw     $t9, GOT_objGetPlayer($gp)
/* 019C */ lw     $t7, 0xB8($t6)
/* 01A0 */ jalr   $t9
/* 01A4 */ sw     $t7, 0x2C($sp)
/* 01A8 */ lw     $a1, 0x2C($sp)
/* 01AC */ sw     $v0, 0x28($sp)
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ lbu    $t8, 0x4($a1)
/* 01B8 */ sltiu  $at, $t8, 0x6
/* 01BC */ beql   $at, $zero, .L2F4
/* 01C0 */ addiu  $t4, $zero, 0x2
/* 01C4 */ lw     $at, GOT_ro($gp)
/* 01C8 */ sll    $t8, $t8, 2
/* 01CC */ addu   $at, $at, $t8
/* 01D0 */ lw     $t8, %lo(jtbl_0)($at)
/* 01D4 */ addu   $t8, $t8, $gp
/* 01D8 */ jr     $t8
/* 01DC */ nop
.L1E0:
/* 01E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01E4 */ addiu  $a0, $zero, 0x4A0
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ beqz   $v0, .L210
/* 01F4 */ lw     $gp, 0x20($sp)
/* 01F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01FC */ addiu  $a0, $zero, 0x4BA
/* 0200 */ addiu  $a1, $zero, 0x1
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x20($sp)
.L210:
/* 0210 */ lw     $a0, 0x28($sp)
/* 0214 */ lw     $t9, 0x68($a0)
/* 0218 */ lw     $t0, 0x0($t9)
/* 021C */ lw     $t9, 0x20($t0)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ beqz   $v0, .L2F8
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ lw     $t9, GOT_bitTableSet($gp)
/* 0234 */ addiu  $a0, $zero, 0x49D
/* 0238 */ addiu  $a1, $zero, 0x1
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ addiu  $a0, $zero, 0x497
/* 024C */ addiu  $a1, $zero, 0x1
/* 0250 */ lw     $t9, GOT_bitTableSet($gp)
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $t2, 0x2C($sp)
/* 0260 */ lw     $gp, 0x20($sp)
/* 0264 */ addiu  $t1, $zero, 0x3
/* 0268 */ b      .L2F8
/* 026C */ sb     $t1, 0x4($t2)
.L270:
/* 0270 */ lw     $t9, GOT_text($gp)
/* 0274 */ lw     $a0, 0x30($sp)
/* 0278 */ addiu  $t9, $t9, %lo(CRCloudRace_stateRacing)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ b      .L2F8
/* 0288 */ lw     $gp, 0x20($sp)
.L28C:
/* 028C */ lw     $t9, GOT_bitTableSet($gp)
/* 0290 */ addiu  $a0, $zero, 0x4BA
/* 0294 */ or     $a1, $zero, $zero
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x20($sp)
/* 02A4 */ addiu  $a0, $zero, 0x49F
/* 02A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ beqz   $v0, .L2F8
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ lw     $t9, GOT_envLightFxStart($gp)
/* 02C0 */ lw     $a0, 0x30($sp)
/* 02C4 */ lw     $a1, 0x28($sp)
/* 02C8 */ addiu  $a2, $zero, 0x1D0
/* 02CC */ or     $a3, $zero, $zero
/* 02D0 */ sw     $zero, 0x10($sp)
/* 02D4 */ jalr   $t9
/* 02D8 */ sw     $zero, 0x14($sp)
/* 02DC */ b      .L2F8
/* 02E0 */ lw     $gp, 0x20($sp)
.L2E4:
/* 02E4 */ addiu  $t3, $zero, 0x2
/* 02E8 */ b      .L2F8
/* 02EC */ sb     $t3, 0x4($a1)
.L2F0:
/* 02F0 */ addiu  $t4, $zero, 0x2
.L2F4:
/* 02F4 */ sb     $t4, 0x4($a1)
.L2F8:
/* 02F8 */ lw     $ra, 0x24($sp)
/* 02FC */ addiu  $sp, $sp, 0x30
/* 0300 */ jr     $ra
/* 0304 */ nop

# bit 0x2E8 ends the race; player off his mount with 0x4A9: resets all race bits
glabel CRCloudRace_stateRacing
/* 0308 */ lui    $gp, 0x0
/* 030C */ ori    $gp, $gp, 0x0
/* 0310 */ nop
/* 0314 */ addiu  $sp, $sp, -0x30
/* 0318 */ sw     $ra, 0x1C($sp)
/* 031C */ sw     $gp, 0x18($sp)
/* 0320 */ sw     $a0, 0x30($sp)
/* 0324 */ sw     $a1, 0x34($sp)
/* 0328 */ lw     $at, GOT_ro($gp)
/* 032C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0330 */ lwc1   $f4, %lo(ro_18)($at)
/* 0334 */ jalr   $t9
/* 0338 */ swc1   $f4, 0x2C($sp)
/* 033C */ lw     $gp, 0x18($sp)
/* 0340 */ sw     $v0, 0x24($sp)
/* 0344 */ addiu  $a0, $zero, 0x499
/* 0348 */ lw     $t9, GOT_bitTableGet($gp)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ bnez   $v0, .L3E0
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lw     $t9, GOT_bitTableGet($gp)
/* 0360 */ addiu  $a0, $zero, 0x2E8
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ beqz   $v0, .L524
/* 0370 */ lw     $gp, 0x18($sp)
/* 0374 */ lw     $t7, 0x34($sp)
/* 0378 */ addiu  $t6, $zero, 0x4
/* 037C */ addiu  $a0, $zero, 0x497
/* 0380 */ sb     $t6, 0x4($t7)
/* 0384 */ lw     $t9, GOT_bitTableSet($gp)
/* 0388 */ or     $a1, $zero, $zero
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ addiu  $a0, $zero, 0x49D
/* 039C */ or     $a1, $zero, $zero
/* 03A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x18($sp)
/* 03B0 */ lw     $t8, 0x30($sp)
/* 03B4 */ addiu  $a1, $zero, 0x2
/* 03B8 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 03BC */ or     $a2, $zero, $zero
/* 03C0 */ lb     $a0, 0xAC($t8)
/* 03C4 */ lw     $t9, 0x0($t9)
/* 03C8 */ lw     $t0, 0x0($t9)
/* 03CC */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ b      .L524
/* 03DC */ lw     $gp, 0x18($sp)
.L3E0:
/* 03E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 03E4 */ addiu  $a0, $zero, 0x499
/* 03E8 */ addiu  $a1, $zero, 0x1
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x18($sp)
/* 03F8 */ addiu  $a0, $zero, 0x4A9
/* 03FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ beqz   $v0, .L524
/* 040C */ lw     $gp, 0x18($sp)
/* 0410 */ lw     $a0, 0x24($sp)
/* 0414 */ lw     $t1, 0x68($a0)
/* 0418 */ lw     $t2, 0x0($t1)
/* 041C */ lw     $t9, 0x20($t2)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ bnez   $v0, .L524
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $t9, GOT_bitTableSet($gp)
/* 0434 */ addiu  $a0, $zero, 0x497
/* 0438 */ or     $a1, $zero, $zero
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ addiu  $a0, $zero, 0x49D
/* 044C */ or     $a1, $zero, $zero
/* 0450 */ lw     $t9, GOT_bitTableSet($gp)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x18($sp)
/* 0460 */ addiu  $a0, $zero, 0x49E
/* 0464 */ or     $a1, $zero, $zero
/* 0468 */ lw     $t9, GOT_bitTableSet($gp)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x18($sp)
/* 0478 */ addiu  $a0, $zero, 0x499
/* 047C */ or     $a1, $zero, $zero
/* 0480 */ lw     $t9, GOT_bitTableSet($gp)
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x18($sp)
/* 0490 */ addiu  $a0, $zero, 0x4A9
/* 0494 */ or     $a1, $zero, $zero
/* 0498 */ lw     $t9, GOT_bitTableSet($gp)
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x18($sp)
/* 04A8 */ addiu  $a0, $zero, 0x4B6
/* 04AC */ or     $a1, $zero, $zero
/* 04B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ lw     $gp, 0x18($sp)
/* 04C0 */ addiu  $a0, $zero, 0x4B5
/* 04C4 */ addiu  $a1, $zero, 0x1
/* 04C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x18($sp)
/* 04D8 */ addiu  $a0, $zero, 0x20
/* 04DC */ lw     $a1, 0x30($sp)
/* 04E0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 04E4 */ addiu  $a2, $sp, 0x2C
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x18($sp)
/* 04F4 */ beqz   $v0, .L518
/* 04F8 */ or     $a0, $v0, $zero
/* 04FC */ lw     $t3, 0x68($v0)
/* 0500 */ addiu  $a1, $zero, 0x1
/* 0504 */ lw     $t4, 0x0($t3)
/* 0508 */ lw     $t9, 0x20($t4)
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x18($sp)
.L518:
/* 0518 */ lw     $t6, 0x34($sp)
/* 051C */ addiu  $t5, $zero, 0x5
/* 0520 */ sb     $t5, 0x4($t6)
.L524:
/* 0524 */ lw     $ra, 0x1C($sp)
/* 0528 */ addiu  $sp, $sp, 0x30
/* 052C */ jr     $ra
/* 0530 */ nop
/* 0534 */ nop
/* 0538 */ nop
/* 053C */ nop

dll_rodata
jtbl_0:
    .gpword .L2F8
    .gpword .L2F0
    .gpword .L1E0
    .gpword .L270
    .gpword .L28C
    .gpword .L2E4
ro_18:
    .word 0x4C3EBC20  # 5e+07f
    .word 0x00000000
