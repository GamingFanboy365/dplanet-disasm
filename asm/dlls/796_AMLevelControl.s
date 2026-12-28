# DLL 796 (id 0x824B): AMLevelControl (objects: AMLevelControl)
# text 0x210, rodata 0x0, data 0x60, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   AMLevelControl_ctor
dll_dtor   AMLevelControl_dtor
dll_export AMLevelControl_setup  # 0
dll_export AMLevelControl_control  # 1
dll_export AMLevelControl_update  # 2
dll_export AMLevelControl_print  # 3
dll_export AMLevelControl_free  # 4
dll_export AMLevelControl_getModelFlags  # 5
dll_export AMLevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import mainGetNewGameStage, 0x10
got_import gDLL_gameplay, 0x14
got_import bitTableSet, 0x18
got_import mainNextNewGameStage, 0x1C
got_import mainStartNextNewGameStage, 0x20
got_import objDrawModel, 0x24
dll_gp_relocs
    .word AMLevelControl_setup
    .word AMLevelControl_control
    .word AMLevelControl_print
dll_data_relocs
dll_got_end

dll_text

glabel AMLevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel AMLevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel AMLevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ addiu  $t6, $t6, %lo(AMLevelControl_seqCallback)
/* 0040 */ sw     $t6, 0xBC($a0)
/* 0044 */ lw     $t9, GOT_mainGetNewGameStage($gp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ sb     $v0, 0x27($sp)
/* 0058 */ addiu  $a0, $zero, 0x5
/* 005C */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0060 */ andi   $a1, $v0, 0xFF
/* 0064 */ addiu  $a2, $zero, 0x1
/* 0068 */ lw     $t7, 0x0($t7)
/* 006C */ lw     $t8, 0x0($t7)
/* 0070 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lbu    $t0, 0x27($sp)
/* 0084 */ addiu  $a1, $zero, 0x1
/* 0088 */ lw     $t2, GOT_data($gp)
/* 008C */ lw     $t9, GOT_bitTableSet($gp)
/* 0090 */ sll    $t1, $t0, 1
/* 0094 */ addiu  $t2, $t2, %lo(data_0)
/* 0098 */ addu   $t3, $t1, $t2
/* 009C */ jalr   $t9
/* 00A0 */ lh     $a0, 0x0($t3)
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ addiu  $sp, $sp, 0x28
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# export 1
glabel AMLevelControl_control
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x20
/* 00C8 */ sw     $ra, 0x1C($sp)
/* 00CC */ sw     $gp, 0x18($sp)
/* 00D0 */ sw     $a0, 0x20($sp)
/* 00D4 */ lw     $t6, 0x20($sp)
/* 00D8 */ lw     $t7, 0xDC($t6)
/* 00DC */ beql   $t7, $zero, .L148
/* 00E0 */ lw     $ra, 0x1C($sp)
/* 00E4 */ lw     $t9, GOT_mainNextNewGameStage($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ andi   $a0, $v0, 0xFF
/* 00F8 */ sll    $t8, $a0, 2
/* 00FC */ lw     $t9, GOT_data($gp)
/* 0100 */ subu   $t8, $t8, $a0
/* 0104 */ lw     $t1, GOT_data($gp)
/* 0108 */ sll    $t8, $t8, 2
/* 010C */ addiu  $t9, $t9, %lo(data_18)
/* 0110 */ addu   $v1, $t8, $t9
/* 0114 */ lw     $t9, GOT_mainStartNextNewGameStage($gp)
/* 0118 */ sll    $t0, $a0, 1
/* 011C */ addiu  $t1, $t1, %lo(data_C)
/* 0120 */ addu   $t2, $t0, $t1
/* 0124 */ lh     $a3, 0x0($t2)
/* 0128 */ lwc1   $f12, 0x0($v1)
/* 012C */ lwc1   $f14, 0x4($v1)
/* 0130 */ jalr   $t9
/* 0134 */ lw     $a2, 0x8($v1)
/* 0138 */ lw     $t3, 0x20($sp)
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ sw     $zero, 0xDC($t3)
/* 0144 */ lw     $ra, 0x1C($sp)
.L148:
/* 0148 */ addiu  $sp, $sp, 0x20
/* 014C */ jr     $ra
/* 0150 */ nop

# export 2
glabel AMLevelControl_update
/* 0154 */ sw     $a0, 0x0($sp)
/* 0158 */ jr     $ra
/* 015C */ nop

# export 3
glabel AMLevelControl_print
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ addiu  $sp, $sp, -0x28
/* 0170 */ sw     $ra, 0x24($sp)
/* 0174 */ sw     $gp, 0x20($sp)
/* 0178 */ lb     $t6, 0x3F($sp)
/* 017C */ lw     $t7, 0x38($sp)
/* 0180 */ lui    $at, 0x3F80
/* 0184 */ beql   $t6, $zero, .L1A8
/* 0188 */ lw     $ra, 0x24($sp)
/* 018C */ lw     $t9, GOT_objDrawModel($gp)
/* 0190 */ mtc1   $at, $f18
/* 0194 */ sw     $t7, 0x10($sp)
/* 0198 */ jalr   $t9
/* 019C */ swc1   $f18, 0x14($sp)
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ lw     $ra, 0x24($sp)
.L1A8:
/* 01A8 */ addiu  $sp, $sp, 0x28
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 4
glabel AMLevelControl_free
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ sw     $a1, 0x4($sp)
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 5
glabel AMLevelControl_getModelFlags
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ or     $v0, $zero, $zero
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 6
glabel AMLevelControl_getStateSize
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ sw     $a1, 0x4($sp)
/* 01DC */ or     $v0, $zero, $zero
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# sequence callback: only sets field 0xDC
glabel AMLevelControl_seqCallback
/* 01E8 */ sw     $a1, 0x4($sp)
/* 01EC */ sw     $a2, 0x8($sp)
/* 01F0 */ sw     $a3, 0xC($sp)
/* 01F4 */ addiu  $t6, $zero, 0x1
/* 01F8 */ sw     $t6, 0xDC($a0)
/* 01FC */ or     $v0, $zero, $zero
/* 0200 */ jr     $ra
/* 0204 */ nop
/* 0208 */ nop
/* 020C */ nop

dll_data
data_0:
    .word 0x07D707D8
    .word 0x07D907DA
    .word 0x07DB0000
data_C:
    .word 0x00010001
    .word 0x00000001
    .word 0x00000000
data_18:
    .word 0x4642A466
    .word 0xC4B85CCD  # -1474.9f
    .word 0xC5D11333
    .word 0x4642A466
    .word 0xC4B85CCD  # -1474.9f
    .word 0xC5D11333
    .word 0x462EB400
    .word 0xC4976CCD  # -1211.4f
    .word 0xC5F8659A
    .word 0x46464D33
    .word 0xBFF33333  # -1.9f
    .word 0xC6061266
    .word 0x46464D33
    .word 0xBFF33333  # -1.9f
    .word 0xC6061266
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
