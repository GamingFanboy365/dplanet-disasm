# DLL 633 (id 0x81A8): VFP_PodiumPoint (objects: VFP_PodiumPoint)
# text 0x470, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFP_PodiumPoint_ctor
dll_dtor   VFP_PodiumPoint_dtor
dll_export VFP_PodiumPoint_setup  # 0
dll_export VFP_PodiumPoint_control  # 1
dll_export VFP_PodiumPoint_update  # 2
dll_export VFP_PodiumPoint_print  # 3
dll_export VFP_PodiumPoint_free  # 4
dll_export VFP_PodiumPoint_getModelFlags  # 5
dll_export VFP_PodiumPoint_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import objUpdateDefPoints, 0x14
got_import objGetPlayer, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_hud, 0x20
got_import vec3fDistance, 0x24
got_import gDLL_animseq, 0x28
got_import bitTableSet, 0x2C
dll_gp_relocs
    .word VFP_PodiumPoint_setup
    .word VFP_PodiumPoint_control
    .word VFP_PodiumPoint_update
    .word VFP_PodiumPoint_checkItem
    .word VFP_PodiumPoint_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel VFP_PodiumPoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_PodiumPoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_PodiumPoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lb     $t6, 0x18($a1)
/* 002C */ lw     $t8, GOT_text($gp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ addiu  $t8, $t8, %lo(VFP_PodiumPoint_seqCallback)
/* 003C */ sh     $t7, 0x0($a0)
/* 0040 */ sw     $t8, 0xBC($a0)
/* 0044 */ lh     $t9, 0x1E($a1)
/* 0048 */ sh     $t9, 0x0($v0)
/* 004C */ lh     $t0, 0x20($a1)
/* 0050 */ sh     $t0, 0x2($v0)
/* 0054 */ lbu    $t1, 0xAF($a0)
/* 0058 */ ori    $t2, $t1, 0x8
/* 005C */ sb     $t2, 0xAF($a0)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel VFP_PodiumPoint_control
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x20
/* 0078 */ sw     $ra, 0x1C($sp)
/* 007C */ sw     $gp, 0x18($sp)
/* 0080 */ sw     $a0, 0x20($sp)
/* 0084 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0088 */ lw     $t6, 0x20($sp)
/* 008C */ lw     $t7, 0x0($t7)
/* 0090 */ lb     $a0, 0xAC($t6)
/* 0094 */ lw     $t8, 0x0($t7)
/* 0098 */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ addiu  $at, $zero, 0x1
/* 00A8 */ beq    $v0, $at, .LD4
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ addiu  $at, $zero, 0x2
/* 00B4 */ beq    $v0, $at, .LE4
/* 00B8 */ addiu  $at, $zero, 0x3
/* 00BC */ beq    $v0, $at, .LF4
/* 00C0 */ nop
/* 00C4 */ lw     $at, GOT_data($gp)
/* 00C8 */ addiu  $t0, $zero, 0x123
/* 00CC */ b      .L100
/* 00D0 */ sw     $t0, %lo(data_0)($at)
.LD4:
/* 00D4 */ lw     $at, GOT_data($gp)
/* 00D8 */ addiu  $t1, $zero, 0x123
/* 00DC */ b      .L100
/* 00E0 */ sw     $t1, %lo(data_0)($at)
.LE4:
/* 00E4 */ lw     $at, GOT_data($gp)
/* 00E8 */ addiu  $t2, $zero, 0x83B
/* 00EC */ b      .L100
/* 00F0 */ sw     $t2, %lo(data_0)($at)
.LF4:
/* 00F4 */ lw     $at, GOT_data($gp)
/* 00F8 */ addiu  $t3, $zero, 0x83C
/* 00FC */ sw     $t3, %lo(data_0)($at)
.L100:
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ lw     $a0, 0x20($sp)
/* 0108 */ addiu  $t9, $t9, %lo(VFP_PodiumPoint_checkItem)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $ra, 0x1C($sp)
/* 011C */ addiu  $sp, $sp, 0x20
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 2
glabel VFP_PodiumPoint_update
/* 0128 */ lui    $gp, 0x0
/* 012C */ ori    $gp, $gp, 0x0
/* 0130 */ nop
/* 0134 */ addiu  $sp, $sp, -0x20
/* 0138 */ sw     $ra, 0x1C($sp)
/* 013C */ sw     $gp, 0x18($sp)
/* 0140 */ lw     $t6, 0x74($a0)
/* 0144 */ beql   $t6, $zero, .L160
/* 0148 */ lw     $ra, 0x1C($sp)
/* 014C */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ lw     $ra, 0x1C($sp)
.L160:
/* 0160 */ addiu  $sp, $sp, 0x20
/* 0164 */ jr     $ra
/* 0168 */ nop

# export 3
glabel VFP_PodiumPoint_print
/* 016C */ sw     $a0, 0x0($sp)
/* 0170 */ sw     $a1, 0x4($sp)
/* 0174 */ sw     $a2, 0x8($sp)
/* 0178 */ sw     $a3, 0xC($sp)
/* 017C */ jr     $ra
/* 0180 */ nop

# export 4
glabel VFP_PodiumPoint_free
/* 0184 */ sw     $a0, 0x0($sp)
/* 0188 */ sw     $a1, 0x4($sp)
/* 018C */ jr     $ra
/* 0190 */ nop

# export 5
glabel VFP_PodiumPoint_getModelFlags
/* 0194 */ sw     $a0, 0x0($sp)
/* 0198 */ or     $v0, $zero, $zero
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 6
glabel VFP_PodiumPoint_getStateSize
/* 01A4 */ sw     $a0, 0x0($sp)
/* 01A8 */ sw     $a1, 0x4($sp)
/* 01AC */ addiu  $v0, $zero, 0x6
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# starts sequence 0 and sets its bit when the item for the act is used within 100
glabel VFP_PodiumPoint_checkItem
/* 01B8 */ lui    $gp, 0x0
/* 01BC */ ori    $gp, $gp, 0x0
/* 01C0 */ nop
/* 01C4 */ addiu  $sp, $sp, -0x38
/* 01C8 */ sw     $s0, 0x18($sp)
/* 01CC */ or     $s0, $a0, $zero
/* 01D0 */ sw     $ra, 0x24($sp)
/* 01D4 */ sw     $gp, 0x20($sp)
/* 01D8 */ sw     $s1, 0x1C($sp)
/* 01DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01E0 */ lw     $s1, 0xB8($s0)
/* 01E4 */ addiu  $t6, $zero, 0x1
/* 01E8 */ jalr   $t9
/* 01EC */ sh     $t6, 0x32($sp)
/* 01F0 */ lw     $gp, 0x20($sp)
/* 01F4 */ beqz   $v0, .L310
/* 01F8 */ sw     $v0, 0x2C($sp)
/* 01FC */ lh     $a0, 0x2($s1)
/* 0200 */ addiu  $at, $zero, -0x1
/* 0204 */ beq    $a0, $at, .L220
/* 0208 */ nop
/* 020C */ lw     $t9, GOT_bitTableGet($gp)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x20($sp)
/* 021C */ sh     $v0, 0x32($sp)
.L220:
/* 0220 */ lw     $t9, GOT_bitTableGet($gp)
/* 0224 */ lh     $a0, 0x0($s1)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ sll    $t7, $v0, 16
/* 0234 */ sra    $t8, $t7, 16
/* 0238 */ bnez   $t8, .L310
/* 023C */ lw     $gp, 0x20($sp)
/* 0240 */ lbu    $t9, 0x4($s1)
/* 0244 */ lh     $t0, 0x32($sp)
/* 0248 */ bnel   $t9, $zero, .L314
/* 024C */ lw     $ra, 0x24($sp)
/* 0250 */ beql   $t0, $zero, .L314
/* 0254 */ lw     $ra, 0x24($sp)
/* 0258 */ lbu    $t1, 0xAF($s0)
/* 025C */ lw     $t3, GOT_gDLL_hud($gp)
/* 0260 */ lw     $a0, GOT_data($gp)
/* 0264 */ andi   $t2, $t1, 0xFFF7
/* 0268 */ sb     $t2, 0xAF($s0)
/* 026C */ lw     $t3, 0x0($t3)
/* 0270 */ lw     $a0, %lo(data_0)($a0)
/* 0274 */ lw     $t4, 0x0($t3)
/* 0278 */ lw     $t9, 0x20($t4)  # gDLL_hud[7]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ beqz   $v0, .L310
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0290 */ lw     $a1, 0x2C($sp)
/* 0294 */ addiu  $a0, $s0, 0x18
/* 0298 */ jalr   $t9
/* 029C */ addiu  $a1, $a1, 0x18
/* 02A0 */ lui    $at, 0x42C8
/* 02A4 */ mtc1   $at, $f4
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ c.lt.s $f0, $f4
/* 02B0 */ nop
/* 02B4 */ bc1fl  .L314
/* 02B8 */ lw     $ra, 0x24($sp)
/* 02BC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 02C0 */ or     $a0, $zero, $zero
/* 02C4 */ or     $a1, $s0, $zero
/* 02C8 */ lw     $t5, 0x0($t5)
/* 02CC */ addiu  $a2, $zero, -0x1
/* 02D0 */ lw     $t6, 0x0($t5)
/* 02D4 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x20($sp)
/* 02E4 */ lh     $a0, 0x0($s1)
/* 02E8 */ addiu  $a1, $zero, 0x1
/* 02EC */ lw     $t9, GOT_bitTableSet($gp)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x20($sp)
/* 02FC */ addiu  $t7, $zero, 0x1
/* 0300 */ sb     $t7, 0x4($s1)
/* 0304 */ lbu    $t8, 0xAF($s0)
/* 0308 */ ori    $t0, $t8, 0x8
/* 030C */ sb     $t0, 0xAF($s0)
.L310:
/* 0310 */ lw     $ra, 0x24($sp)
.L314:
/* 0314 */ lw     $s0, 0x18($sp)
/* 0318 */ lw     $s1, 0x1C($sp)
/* 031C */ jr     $ra
/* 0320 */ addiu  $sp, $sp, 0x38

# sequence callback; event 1 sets bit 0x514, 0x515 or 0x516 by the act
glabel VFP_PodiumPoint_seqCallback
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x40
/* 0334 */ sw     $s4, 0x28($sp)
/* 0338 */ sw     $s3, 0x24($sp)
/* 033C */ or     $s3, $a2, $zero
/* 0340 */ or     $s4, $a0, $zero
/* 0344 */ sw     $ra, 0x3C($sp)
/* 0348 */ sw     $gp, 0x38($sp)
/* 034C */ sw     $s7, 0x34($sp)
/* 0350 */ sw     $s6, 0x30($sp)
/* 0354 */ sw     $s5, 0x2C($sp)
/* 0358 */ sw     $s2, 0x20($sp)
/* 035C */ sw     $s1, 0x1C($sp)
/* 0360 */ sw     $s0, 0x18($sp)
/* 0364 */ sw     $a1, 0x44($sp)
/* 0368 */ sw     $a3, 0x4C($sp)
/* 036C */ lbu    $v0, 0x98($s3)
/* 0370 */ or     $s1, $zero, $zero
/* 0374 */ or     $s0, $s3, $zero
/* 0378 */ blez   $v0, .L438
/* 037C */ addiu  $s7, $zero, 0x3
/* 0380 */ addiu  $s6, $zero, 0x2
/* 0384 */ lw     $s5, GOT_gDLL_gameplay($gp)
/* 0388 */ addiu  $s2, $zero, 0x1
.L38C:
/* 038C */ lbu    $t6, 0x8E($s0)
/* 0390 */ bnel   $s2, $t6, .L42C
/* 0394 */ addiu  $s1, $s1, 0x1
/* 0398 */ lw     $t7, 0x0($s5)
/* 039C */ lb     $a0, 0xAC($s4)
/* 03A0 */ lw     $t8, 0x0($t7)
/* 03A4 */ lw     $t9, 0x40($t8)  # gDLL_gameplay[15]
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ beq    $s2, $v0, .L3D0
/* 03B4 */ lw     $gp, 0x38($sp)
/* 03B8 */ beq    $v0, $s6, .L3EC
/* 03BC */ nop
/* 03C0 */ beq    $v0, $s7, .L408
/* 03C4 */ nop
/* 03C8 */ b      .L424
/* 03CC */ sb     $zero, 0x8E($s0)
.L3D0:
/* 03D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 03D4 */ addiu  $a0, $zero, 0x514
/* 03D8 */ addiu  $a1, $zero, 0x1
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ b      .L420
/* 03E8 */ lw     $gp, 0x38($sp)
.L3EC:
/* 03EC */ lw     $t9, GOT_bitTableSet($gp)
/* 03F0 */ addiu  $a0, $zero, 0x515
/* 03F4 */ addiu  $a1, $zero, 0x1
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ b      .L420
/* 0404 */ lw     $gp, 0x38($sp)
.L408:
/* 0408 */ lw     $t9, GOT_bitTableSet($gp)
/* 040C */ addiu  $a0, $zero, 0x516
/* 0410 */ addiu  $a1, $zero, 0x1
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x38($sp)
.L420:
/* 0420 */ sb     $zero, 0x8E($s0)
.L424:
/* 0424 */ lbu    $v0, 0x98($s3)
/* 0428 */ addiu  $s1, $s1, 0x1
.L42C:
/* 042C */ slt    $at, $s1, $v0
/* 0430 */ bnez   $at, .L38C
/* 0434 */ addiu  $s0, $s0, 0x1
.L438:
/* 0438 */ or     $v0, $zero, $zero
/* 043C */ lw     $ra, 0x3C($sp)
/* 0440 */ lw     $s0, 0x18($sp)
/* 0444 */ lw     $s1, 0x1C($sp)
/* 0448 */ lw     $s2, 0x20($sp)
/* 044C */ lw     $s3, 0x24($sp)
/* 0450 */ lw     $s4, 0x28($sp)
/* 0454 */ lw     $s5, 0x2C($sp)
/* 0458 */ lw     $s6, 0x30($sp)
/* 045C */ lw     $s7, 0x34($sp)
/* 0460 */ jr     $ra
/* 0464 */ addiu  $sp, $sp, 0x40
/* 0468 */ nop
/* 046C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
