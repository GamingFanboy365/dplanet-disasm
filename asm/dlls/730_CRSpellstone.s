# DLL 730 (id 0x8209): CRSpellstone (objects: CRSpellstone)
# text 0x370, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   CRSpellstone_ctor
dll_dtor   CRSpellstone_dtor
dll_export CRSpellstone_setup  # 0
dll_export CRSpellstone_control  # 1
dll_export CRSpellstone_update  # 2
dll_export CRSpellstone_print  # 3
dll_export CRSpellstone_free  # 4
dll_export CRSpellstone_getModelFlags  # 5
dll_export CRSpellstone_getStateSize  # 6
dll_export CRSpellstone_setState  # 7
dll_export CRSpellstone_isNotState2  # 8
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import objListRemove, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistance, 0x24
got_import gDLL_animseq, 0x28
got_import objDrawModel, 0x2C
got_import objFreeObjectType, 0x30
dll_gp_relocs
    .word CRSpellstone_setup
    .word CRSpellstone_control
    .word CRSpellstone_print
    .word CRSpellstone_free
    .word CRSpellstone_setState
dll_data_relocs
dll_got_end

dll_text

glabel CRSpellstone_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CRSpellstone_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CRSpellstone_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ lw     $t6, 0xB8($a0)
/* 0040 */ sw     $a0, 0x28($sp)
/* 0044 */ addiu  $a1, $zero, 0x20
/* 0048 */ jalr   $t9
/* 004C */ sw     $t6, 0x24($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $t8, 0x24($sp)
/* 0058 */ lw     $a0, 0x28($sp)
/* 005C */ lw     $t9, GOT_text($gp)
/* 0060 */ addiu  $t7, $zero, 0x1
/* 0064 */ sb     $t7, 0x0($t8)
/* 0068 */ addiu  $t9, $t9, %lo(CRSpellstone_emptySeqCallback)
/* 006C */ sw     $t9, 0xBC($a0)
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ addiu  $sp, $sp, 0x28
/* 0078 */ jr     $ra
/* 007C */ nop

# export 1
glabel CRSpellstone_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x30
/* 0090 */ sw     $s0, 0x18($sp)
/* 0094 */ or     $s0, $a0, $zero
/* 0098 */ sw     $ra, 0x24($sp)
/* 009C */ sw     $gp, 0x20($sp)
/* 00A0 */ sw     $s1, 0x1C($sp)
/* 00A4 */ lw     $v0, 0xB8($s0)
/* 00A8 */ addiu  $at, $zero, 0x2
/* 00AC */ lw     $s1, 0x4C($s0)
/* 00B0 */ lbu    $t6, 0x0($v0)
/* 00B4 */ bne    $t6, $at, .LD0
/* 00B8 */ nop
/* 00BC */ lh     $t7, 0x0($s0)
/* 00C0 */ sh     $zero, 0x2($s0)
/* 00C4 */ sh     $zero, 0x4($s0)
/* 00C8 */ addiu  $t8, $t7, 0x100
/* 00CC */ sh     $t8, 0x0($s0)
.LD0:
/* 00D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D4 */ lh     $a0, 0x1E($s1)
/* 00D8 */ sw     $v0, 0x2C($sp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ beqz   $v0, .L138
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lb     $t9, 0x19($s1)
/* 00F0 */ lw     $t1, GOT_data($gp)
/* 00F4 */ addiu  $a1, $zero, 0x1
/* 00F8 */ sll    $t0, $t9, 1
/* 00FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0100 */ addiu  $t1, $t1, %lo(data_0)
/* 0104 */ addu   $t2, $t0, $t1
/* 0108 */ jalr   $t9
/* 010C */ lh     $a0, 0x0($t2)
/* 0110 */ lh     $t3, 0x6($s0)
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ ori    $t4, $t3, 0x4000
/* 0120 */ sh     $t4, 0x6($s0)
/* 0124 */ lw     $t9, GOT_objListRemove($gp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ b      .L204
/* 0134 */ lw     $gp, 0x20($sp)
.L138:
/* 0138 */ lw     $t9, GOT_bitTableGet($gp)
/* 013C */ lh     $a0, 0x20($s1)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ beqz   $v0, .L170
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ lh     $t5, 0x6($s0)
/* 0154 */ or     $a0, $s0, $zero
/* 0158 */ ori    $t6, $t5, 0x4000
/* 015C */ sh     $t6, 0x6($s0)
/* 0160 */ lw     $t9, GOT_objListRemove($gp)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x20($sp)
.L170:
/* 0170 */ lw     $t7, 0x2C($sp)
/* 0174 */ addiu  $at, $zero, 0x2
/* 0178 */ lbu    $t8, 0x0($t7)
/* 017C */ bnel   $t8, $at, .L208
/* 0180 */ lw     $ra, 0x24($sp)
/* 0184 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ addiu  $a0, $s0, 0x18
/* 0198 */ addiu  $a1, $v0, 0x18
/* 019C */ lw     $t9, GOT_vec3fDistance($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lui    $at, 0x42D2
/* 01AC */ mtc1   $at, $f4
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ c.lt.s $f0, $f4
/* 01B8 */ nop
/* 01BC */ bc1fl  .L208
/* 01C0 */ lw     $ra, 0x24($sp)
/* 01C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01C8 */ lh     $a0, 0x1E($s1)
/* 01CC */ addiu  $a1, $zero, 0x1
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x20($sp)
/* 01DC */ or     $a0, $zero, $zero
/* 01E0 */ or     $a1, $s0, $zero
/* 01E4 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 01E8 */ addiu  $a2, $zero, -0x1
/* 01EC */ lw     $t9, 0x0($t9)
/* 01F0 */ lw     $t0, 0x0($t9)
/* 01F4 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x20($sp)
.L204:
/* 0204 */ lw     $ra, 0x24($sp)
.L208:
/* 0208 */ lw     $s0, 0x18($sp)
/* 020C */ lw     $s1, 0x1C($sp)
/* 0210 */ jr     $ra
/* 0214 */ addiu  $sp, $sp, 0x30

# export 2
glabel CRSpellstone_update
/* 0218 */ sw     $a0, 0x0($sp)
/* 021C */ jr     $ra
/* 0220 */ nop

# export 3
glabel CRSpellstone_print
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x28
/* 0234 */ sw     $ra, 0x24($sp)
/* 0238 */ sw     $gp, 0x20($sp)
/* 023C */ lb     $t6, 0x3F($sp)
/* 0240 */ lw     $v0, 0xB8($a0)
/* 0244 */ beql   $t6, $zero, .L27C
/* 0248 */ lw     $ra, 0x24($sp)
/* 024C */ lbu    $t7, 0x0($v0)
/* 0250 */ lw     $t8, 0x38($sp)
/* 0254 */ lui    $at, 0x3F80
/* 0258 */ beql   $t7, $zero, .L27C
/* 025C */ lw     $ra, 0x24($sp)
/* 0260 */ lw     $t9, GOT_objDrawModel($gp)
/* 0264 */ mtc1   $at, $f18
/* 0268 */ sw     $t8, 0x10($sp)
/* 026C */ jalr   $t9
/* 0270 */ swc1   $f18, 0x14($sp)
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ lw     $ra, 0x24($sp)
.L27C:
/* 027C */ addiu  $sp, $sp, 0x28
/* 0280 */ jr     $ra
/* 0284 */ nop

# export 4
glabel CRSpellstone_free
/* 0288 */ lui    $gp, 0x0
/* 028C */ ori    $gp, $gp, 0x0
/* 0290 */ nop
/* 0294 */ addiu  $sp, $sp, -0x20
/* 0298 */ sw     $ra, 0x1C($sp)
/* 029C */ sw     $gp, 0x18($sp)
/* 02A0 */ sw     $a1, 0x24($sp)
/* 02A4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 02A8 */ addiu  $a1, $zero, 0x20
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ lw     $ra, 0x1C($sp)
/* 02BC */ addiu  $sp, $sp, 0x20
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 5
glabel CRSpellstone_getModelFlags
/* 02C8 */ sw     $a0, 0x0($sp)
/* 02CC */ or     $v0, $zero, $zero
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 6
glabel CRSpellstone_getStateSize
/* 02D8 */ sw     $a0, 0x0($sp)
/* 02DC */ sw     $a1, 0x4($sp)
/* 02E0 */ addiu  $v0, $zero, 0x1
/* 02E4 */ jr     $ra
/* 02E8 */ nop

# stores a new state, 2 lifts it by 4; tells whether the old one was 1
# export 7
glabel CRSpellstone_setState
/* 02EC */ lui    $gp, 0x0
/* 02F0 */ ori    $gp, $gp, 0x0
/* 02F4 */ nop
/* 02F8 */ lw     $v0, 0xB8($a0)
/* 02FC */ addiu  $at, $zero, 0x2
/* 0300 */ lbu    $v1, 0x0($v0)
/* 0304 */ bne    $a1, $at, .L320
/* 0308 */ sb     $a1, 0x0($v0)
/* 030C */ lui    $at, 0x4080
/* 0310 */ mtc1   $at, $f6
/* 0314 */ lwc1   $f4, 0x10($a0)
/* 0318 */ add.s  $f8, $f4, $f6
/* 031C */ swc1   $f8, 0x10($a0)
.L320:
/* 0320 */ xori   $v0, $v1, 0x1
/* 0324 */ sltiu  $v0, $v0, 0x1
/* 0328 */ sltiu  $v0, $v0, 0x1
/* 032C */ jr     $ra
/* 0330 */ nop

# true unless state is 2
# export 8
glabel CRSpellstone_isNotState2
/* 0334 */ lw     $v1, 0xB8($a0)
/* 0338 */ lbu    $v0, 0x0($v1)
/* 033C */ xori   $t6, $v0, 0x2
/* 0340 */ sltu   $v0, $zero, $t6
/* 0344 */ jr     $ra
/* 0348 */ nop

# same code as Fall_Ladders_emptySeqCallback: sequence callback that does nothing
glabel CRSpellstone_emptySeqCallback
/* 034C */ sw     $a0, 0x0($sp)
/* 0350 */ sw     $a1, 0x4($sp)
/* 0354 */ sw     $a2, 0x8($sp)
/* 0358 */ sw     $a3, 0xC($sp)
/* 035C */ or     $v0, $zero, $zero
/* 0360 */ jr     $ra
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .asciz " DO Win BIT "
    .balign 4
    .asciz "\n\n Hit By ONVEHICLE HIT \n\n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x049A049A
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
