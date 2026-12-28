# DLL 551 (id 0x8156): WGsunDialVane (objects: WGsunDialVane)
# text 0x4F0, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WGsunDialVane_ctor
dll_dtor   WGsunDialVane_dtor
dll_export WGsunDialVane_setup  # 0
dll_export WGsunDialVane_control  # 1
dll_export WGsunDialVane_update  # 2
dll_export WGsunDialVane_print  # 3
dll_export WGsunDialVane_free  # 4
dll_export WGsunDialVane_getModelFlags  # 5
dll_export WGsunDialVane_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindTexture, 0x14
got_import func_80060B20, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import bitTableSet, 0x24
got_import objGetPlayer, 0x28
got_import vec3fDistanceSquared, 0x2C
got_import joyGetPressed, 0x30
got_import joyMaskButtons, 0x34
dll_gp_relocs
    .word WGsunDialVane_setup
    .word WGsunDialVane_control
    .word WGsunDialVane_print
    .word WGsunDialVane_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WGsunDialVane_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGsunDialVane_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGsunDialVane_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $t6, 0x2C($sp)
/* 0040 */ addiu  $at, $zero, -0x1
/* 0044 */ lw     $v1, 0xB8($a3)
/* 0048 */ lh     $a2, 0x1A($t6)
/* 004C */ beql   $a2, $at, .L90
/* 0050 */ sb     $zero, 0x0($v1)
/* 0054 */ lw     $t9, GOT_bitTableGet($gp)
/* 0058 */ or     $a0, $a2, $zero
/* 005C */ sw     $v1, 0x20($sp)
/* 0060 */ jalr   $t9
/* 0064 */ sw     $a3, 0x28($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $v1, 0x20($sp)
/* 0070 */ beqz   $v0, .L8C
/* 0074 */ lw     $a3, 0x28($sp)
/* 0078 */ addiu  $t7, $zero, 0x2
/* 007C */ addiu  $t8, $zero, 0x1
/* 0080 */ sb     $t7, 0x0($v1)
/* 0084 */ b      .L94
/* 0088 */ sb     $t8, 0x1($v1)
.L8C:
/* 008C */ sb     $zero, 0x0($v1)
.L90:
/* 0090 */ sb     $zero, 0x1($v1)
.L94:
/* 0094 */ lw     $t9, 0x2C($sp)
/* 0098 */ lw     $t2, GOT_text($gp)
/* 009C */ or     $a0, $a3, $zero
/* 00A0 */ lbu    $t0, 0x1F($t9)
/* 00A4 */ addiu  $t2, $t2, %lo(WGsunDialVane_seqCallback)
/* 00A8 */ sw     $t2, 0xBC($a3)
/* 00AC */ sll    $t1, $t0, 8
/* 00B0 */ sh     $t1, 0x0($a3)
/* 00B4 */ lw     $t9, GOT_objFindTexture($gp)
/* 00B8 */ or     $a1, $zero, $zero
/* 00BC */ or     $a2, $zero, $zero
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ beqz   $v0, .LD4
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ sw     $zero, 0x0($v0)
.LD4:
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ addiu  $sp, $sp, 0x28
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 1
glabel WGsunDialVane_control
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x38
/* 00F4 */ sw     $ra, 0x24($sp)
/* 00F8 */ sw     $gp, 0x20($sp)
/* 00FC */ sw     $s1, 0x1C($sp)
/* 0100 */ sw     $s0, 0x18($sp)
/* 0104 */ or     $a1, $a0, $zero
/* 0108 */ lw     $t9, GOT_func_80060B20($gp)
/* 010C */ lw     $a0, GOT_ro($gp)
/* 0110 */ lw     $s1, 0xB8($a1)
/* 0114 */ lw     $s0, 0x4C($a1)
/* 0118 */ sw     $a1, 0x38($sp)
/* 011C */ jalr   $t9
/* 0120 */ addiu  $a0, $a0, %lo(ro_0)
/* 0124 */ lbu    $t6, 0x0($s1)
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ bnel   $t6, $zero, .L164
/* 0130 */ lbu    $t8, 0x1($s1)
/* 0134 */ lh     $a0, 0x18($s0)
/* 0138 */ addiu  $at, $zero, -0x1
/* 013C */ beql   $a0, $at, .L164
/* 0140 */ lbu    $t8, 0x1($s1)
/* 0144 */ lw     $t9, GOT_bitTableGet($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ beqz   $v0, .L160
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ addiu  $t7, $zero, 0x1
/* 015C */ sb     $t7, 0x1($s1)
.L160:
/* 0160 */ lbu    $t8, 0x1($s1)
.L164:
/* 0164 */ beql   $t8, $zero, .L1F0
/* 0168 */ lw     $ra, 0x24($sp)
/* 016C */ lh     $a1, 0x1C($s0)
/* 0170 */ addiu  $a2, $zero, -0x1
/* 0174 */ beqz   $a1, .L1B8
/* 0178 */ nop
/* 017C */ lbu    $t9, 0x0($s1)
/* 0180 */ beqz   $t9, .L1B8
/* 0184 */ nop
/* 0188 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 018C */ lbu    $a2, 0x20($s0)
/* 0190 */ lw     $a0, 0x38($sp)
/* 0194 */ lw     $t0, 0x0($t0)
/* 0198 */ sw     $a2, 0x2C($sp)
/* 019C */ lw     $t1, 0x0($t0)
/* 01A0 */ lw     $t9, 0x54($t1)  # gDLL_animseq[20]
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x20($sp)
/* 01B0 */ b      .L1B8
/* 01B4 */ lw     $a2, 0x2C($sp)
.L1B8:
/* 01B8 */ lb     $a0, 0x1E($s0)
/* 01BC */ addiu  $at, $zero, -0x1
/* 01C0 */ beql   $a0, $at, .L1EC
/* 01C4 */ sb     $zero, 0x1($s1)
/* 01C8 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 01CC */ lw     $a1, 0x38($sp)
/* 01D0 */ lw     $t2, 0x0($t2)
/* 01D4 */ lw     $t3, 0x0($t2)
/* 01D8 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ sb     $zero, 0x1($s1)
.L1EC:
/* 01EC */ lw     $ra, 0x24($sp)
.L1F0:
/* 01F0 */ lw     $s0, 0x18($sp)
/* 01F4 */ lw     $s1, 0x1C($sp)
/* 01F8 */ jr     $ra
/* 01FC */ addiu  $sp, $sp, 0x38

# export 2
glabel WGsunDialVane_update
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 3
glabel WGsunDialVane_print
/* 020C */ lui    $gp, 0x0
/* 0210 */ ori    $gp, $gp, 0x0
/* 0214 */ nop
/* 0218 */ addiu  $sp, $sp, -0x28
/* 021C */ sw     $ra, 0x24($sp)
/* 0220 */ sw     $gp, 0x20($sp)
/* 0224 */ lb     $t6, 0x3F($sp)
/* 0228 */ lw     $t7, 0x38($sp)
/* 022C */ lui    $at, 0x3F80
/* 0230 */ beql   $t6, $zero, .L254
/* 0234 */ lw     $ra, 0x24($sp)
/* 0238 */ lw     $t9, GOT_objDrawModel($gp)
/* 023C */ mtc1   $at, $f18
/* 0240 */ sw     $t7, 0x10($sp)
/* 0244 */ jalr   $t9
/* 0248 */ swc1   $f18, 0x14($sp)
/* 024C */ lw     $gp, 0x20($sp)
/* 0250 */ lw     $ra, 0x24($sp)
.L254:
/* 0254 */ addiu  $sp, $sp, 0x28
/* 0258 */ jr     $ra
/* 025C */ nop

# export 4
glabel WGsunDialVane_free
/* 0260 */ sw     $a0, 0x0($sp)
/* 0264 */ sw     $a1, 0x4($sp)
/* 0268 */ jr     $ra
/* 026C */ nop

# export 5
glabel WGsunDialVane_getModelFlags
/* 0270 */ sw     $a0, 0x0($sp)
/* 0274 */ or     $v0, $zero, $zero
/* 0278 */ jr     $ra
/* 027C */ nop

# export 6
glabel WGsunDialVane_getStateSize
/* 0280 */ sw     $a0, 0x0($sp)
/* 0284 */ sw     $a1, 0x4($sp)
/* 0288 */ addiu  $v0, $zero, 0x8
/* 028C */ jr     $ra
/* 0290 */ nop

# sequence callback; waits for the A button near the player (dist < 0xBB8) before the sequence goes on
glabel WGsunDialVane_seqCallback
/* 0294 */ lui    $gp, 0x0
/* 0298 */ ori    $gp, $gp, 0x0
/* 029C */ nop
/* 02A0 */ addiu  $sp, $sp, -0x38
/* 02A4 */ sw     $s4, 0x24($sp)
/* 02A8 */ sw     $s0, 0x14($sp)
/* 02AC */ or     $s0, $a0, $zero
/* 02B0 */ or     $s4, $a2, $zero
/* 02B4 */ sw     $ra, 0x34($sp)
/* 02B8 */ sw     $gp, 0x30($sp)
/* 02BC */ sw     $s6, 0x2C($sp)
/* 02C0 */ sw     $s5, 0x28($sp)
/* 02C4 */ sw     $s3, 0x20($sp)
/* 02C8 */ sw     $s2, 0x1C($sp)
/* 02CC */ sw     $s1, 0x18($sp)
/* 02D0 */ sw     $a1, 0x3C($sp)
/* 02D4 */ sw     $a3, 0x44($sp)
/* 02D8 */ lw     $t9, GOT_func_80060B20($gp)
/* 02DC */ lw     $s5, 0xB8($s0)
/* 02E0 */ lw     $a0, GOT_ro($gp)
/* 02E4 */ lw     $s6, 0x4C($s0)
/* 02E8 */ lbu    $a1, 0x0($s5)
/* 02EC */ jalr   $t9
/* 02F0 */ addiu  $a0, $a0, %lo(ro_28)
/* 02F4 */ lbu    $v1, 0x0($s5)
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ sltiu  $at, $v1, 0x5
/* 0300 */ beql   $at, $zero, .L4AC
/* 0304 */ addiu  $at, $zero, 0x1
/* 0308 */ lw     $at, GOT_ro($gp)
/* 030C */ sll    $t6, $v1, 2
/* 0310 */ addu   $at, $at, $t6
/* 0314 */ lw     $t6, %lo(jtbl_4C)($at)
/* 0318 */ addu   $t6, $t6, $gp
/* 031C */ jr     $t6
/* 0320 */ nop
.L324:
/* 0324 */ lw     $t9, GOT_bitTableGet($gp)
/* 0328 */ lh     $a0, 0x18($s6)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ beqz   $v0, .L344
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ addiu  $t7, $zero, 0x1
/* 0340 */ sb     $t7, 0x0($s5)
.L344:
/* 0344 */ b      .L4A8
/* 0348 */ lbu    $v1, 0x0($s5)
.L34C:
/* 034C */ lbu    $t8, 0x98($s4)
/* 0350 */ or     $s0, $zero, $zero
/* 0354 */ or     $s1, $s4, $zero
/* 0358 */ blez   $t8, .L4A8
/* 035C */ addiu  $s3, $zero, -0x1
/* 0360 */ addiu  $s2, $zero, 0x2
/* 0364 */ lbu    $t9, 0x8E($s1)
.L368:
/* 0368 */ addiu  $at, $zero, 0x1
/* 036C */ bnel   $t9, $at, .L39C
/* 0370 */ lbu    $t0, 0x98($s4)
/* 0374 */ sb     $s2, 0x0($s5)
/* 0378 */ lh     $a0, 0x1A($s6)
/* 037C */ beql   $s3, $a0, .L39C
/* 0380 */ lbu    $t0, 0x98($s4)
/* 0384 */ lw     $t9, GOT_bitTableSet($gp)
/* 0388 */ addiu  $a1, $zero, 0x1
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x30($sp)
/* 0398 */ lbu    $t0, 0x98($s4)
.L39C:
/* 039C */ addiu  $s0, $s0, 0x1
/* 03A0 */ addiu  $s1, $s1, 0x1
/* 03A4 */ slt    $at, $s0, $t0
/* 03A8 */ bnel   $at, $zero, .L368
/* 03AC */ lbu    $t9, 0x8E($s1)
/* 03B0 */ b      .L4A8
/* 03B4 */ lbu    $v1, 0x0($s5)
.L3B8:
/* 03B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x30($sp)
/* 03C8 */ addiu  $a0, $s0, 0x18
/* 03CC */ addiu  $a1, $v0, 0x18
/* 03D0 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ trunc.w.s $f4, $f0
/* 03E0 */ lw     $gp, 0x30($sp)
/* 03E4 */ lw     $t9, GOT_func_80060B20($gp)
/* 03E8 */ mfc1   $a1, $f4
/* 03EC */ lw     $a0, GOT_ro($gp)
/* 03F0 */ or     $s0, $a1, $zero
/* 03F4 */ jalr   $t9
/* 03F8 */ addiu  $a0, $a0, %lo(ro_38)
/* 03FC */ slti   $at, $s0, 0xBB8
/* 0400 */ beqz   $at, .L444
/* 0404 */ lw     $gp, 0x30($sp)
/* 0408 */ lw     $t9, GOT_joyGetPressed($gp)
/* 040C */ or     $a0, $zero, $zero
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ andi   $t2, $v0, 0x8000
/* 041C */ beqz   $t2, .L444
/* 0420 */ lw     $gp, 0x30($sp)
/* 0424 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0428 */ or     $a0, $zero, $zero
/* 042C */ ori    $a1, $zero, 0x8000
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lw     $gp, 0x30($sp)
/* 043C */ addiu  $t3, $zero, 0x3
/* 0440 */ sb     $t3, 0x0($s5)
.L444:
/* 0444 */ b      .L4A8
/* 0448 */ lbu    $v1, 0x0($s5)
.L44C:
/* 044C */ lbu    $v0, 0x98($s4)
/* 0450 */ or     $s0, $zero, $zero
/* 0454 */ or     $s1, $s4, $zero
/* 0458 */ blez   $v0, .L4A8
/* 045C */ addiu  $a0, $zero, 0x4
/* 0460 */ addiu  $v1, $zero, 0x2
.L464:
/* 0464 */ lbu    $t4, 0x8E($s1)
/* 0468 */ addiu  $s0, $s0, 0x1
/* 046C */ bnel   $v1, $t4, .L480
/* 0470 */ slt    $at, $s0, $v0
/* 0474 */ sb     $a0, 0x0($s5)
/* 0478 */ lbu    $v0, 0x98($s4)
/* 047C */ slt    $at, $s0, $v0
.L480:
/* 0480 */ bnez   $at, .L464
/* 0484 */ addiu  $s1, $s1, 0x1
/* 0488 */ b      .L4A8
/* 048C */ lbu    $v1, 0x0($s5)
.L490:
/* 0490 */ lw     $t9, GOT_func_80060B20($gp)
/* 0494 */ lw     $a0, GOT_ro($gp)
/* 0498 */ jalr   $t9
/* 049C */ addiu  $a0, $a0, %lo(ro_44)
/* 04A0 */ lw     $gp, 0x30($sp)
/* 04A4 */ lbu    $v1, 0x0($s5)
.L4A8:
/* 04A8 */ addiu  $at, $zero, 0x1
.L4AC:
/* 04AC */ beq    $v1, $at, .L4C0
/* 04B0 */ lw     $s0, 0x14($sp)
/* 04B4 */ addiu  $at, $zero, 0x3
/* 04B8 */ bne    $v1, $at, .L4C8
/* 04BC */ addiu  $v0, $zero, 0x1
.L4C0:
/* 04C0 */ b      .L4C8
/* 04C4 */ or     $v0, $zero, $zero
.L4C8:
/* 04C8 */ lw     $ra, 0x34($sp)
/* 04CC */ lw     $s1, 0x18($sp)
/* 04D0 */ lw     $s2, 0x1C($sp)
/* 04D4 */ lw     $s3, 0x20($sp)
/* 04D8 */ lw     $s4, 0x24($sp)
/* 04DC */ lw     $s5, 0x28($sp)
/* 04E0 */ lw     $s6, 0x2C($sp)
/* 04E4 */ jr     $ra
/* 04E8 */ addiu  $sp, $sp, 0x38
/* 04EC */ nop

dll_rodata
ro_0:
    .asciz "control\n"
    .balign 4
    .asciz " PREMPT %i seqtime %i \n\n"
    .balign 4
ro_28:
    .asciz "override %d\n"
    .balign 4
ro_38:
    .asciz "dist %d\n"
    .balign 4
ro_44:
    .asciz "timer\n"
    .balign 4
jtbl_4C:
    .gpword .L324
    .gpword .L34C
    .gpword .L3B8
    .gpword .L44C
    .gpword .L490
