# DLL 361 (id 0x8098): TexFrameAnimato (objects: TexFrameAnimato)
# text 0x350, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   TexFrameAnimato_ctor
dll_dtor   TexFrameAnimato_dtor
dll_export TexFrameAnimato_setup  # 0
dll_export TexFrameAnimato_control  # 1
dll_export TexFrameAnimato_update  # 2
dll_export TexFrameAnimato_print  # 3
dll_export TexFrameAnimato_free  # 4
dll_export TexFrameAnimato_getModelFlags  # 5
dll_export TexFrameAnimato_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import trackFindBlock, 0x14
got_import trackGetBlockByIndex, 0x18
got_import blockFindShapeByTag, 0x1C
got_import func_8004A2CC, 0x20
got_import D_8008C950, 0x24
got_import func_80060B20, 0x28
got_import bitTableSet, 0x2C
got_import objDrawModel, 0x30
dll_gp_relocs
    .word TexFrameAnimato_setup
    .word TexFrameAnimato_control
    .word TexFrameAnimato_print
dll_data_relocs
dll_got_end

dll_text

glabel TexFrameAnimato_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel TexFrameAnimato_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel TexFrameAnimato_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $v1, 0xB8($a2)
/* 0040 */ lb     $t6, 0x19($a1)
/* 0044 */ sw     $t6, 0x0($v1)
/* 0048 */ lh     $t7, 0x1A($a1)
/* 004C */ sll    $t8, $t7, 8
/* 0050 */ sw     $t8, 0x8($v1)
/* 0054 */ lh     $t9, 0x1C($a1)
/* 0058 */ sb     $t9, 0x4($v1)
/* 005C */ lb     $t0, 0x18($a1)
/* 0060 */ sll    $t1, $t0, 8
/* 0064 */ sw     $t1, 0xC($v1)
/* 0068 */ lw     $t9, GOT_bitTableGet($gp)
/* 006C */ lh     $a0, 0x1E($a1)
/* 0070 */ sw     $a2, 0x28($sp)
/* 0074 */ jalr   $t9
/* 0078 */ sw     $v1, 0x24($sp)
/* 007C */ lw     $v1, 0x24($sp)
/* 0080 */ andi   $a0, $v0, 0x1
/* 0084 */ sll    $t2, $a0, 6
/* 0088 */ lbu    $t4, 0x14($v1)
/* 008C */ andi   $t3, $t2, 0x40
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ andi   $t5, $t4, 0xFFBF
/* 0098 */ or     $t6, $t3, $t5
/* 009C */ lw     $a2, 0x28($sp)
/* 00A0 */ beqz   $a0, .LBC
/* 00A4 */ sb     $t6, 0x14($v1)
/* 00A8 */ lw     $t7, 0x8($v1)
/* 00AC */ andi   $t9, $t6, 0xDF
/* 00B0 */ ori    $t0, $t9, 0x20
/* 00B4 */ sb     $t0, 0x14($v1)
/* 00B8 */ sw     $t7, 0x10($v1)
.LBC:
/* 00BC */ lhu    $t1, 0xB0($a2)
/* 00C0 */ ori    $t4, $t1, 0x2000
/* 00C4 */ sh     $t4, 0xB0($a2)
/* 00C8 */ ori    $t3, $t4, 0x4000
/* 00CC */ sh     $t3, 0xB0($a2)
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ jr     $ra
/* 00D8 */ addiu  $sp, $sp, 0x28

# export 1
glabel TexFrameAnimato_control
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x38
/* 00EC */ sw     $ra, 0x1C($sp)
/* 00F0 */ sw     $gp, 0x18($sp)
/* 00F4 */ sw     $s0, 0x14($sp)
/* 00F8 */ or     $a1, $a0, $zero
/* 00FC */ lw     $t6, 0x4C($a1)
/* 0100 */ lw     $s0, 0xB8($a1)
/* 0104 */ sw     $t6, 0x24($sp)
/* 0108 */ lw     $t7, 0x14($s0)
/* 010C */ sll    $t9, $t7, 2
/* 0110 */ bltzl  $t9, .L15C
/* 0114 */ lw     $t7, 0x14($s0)
/* 0118 */ lw     $t9, GOT_bitTableGet($gp)
/* 011C */ lh     $a0, 0x20($t6)
/* 0120 */ sw     $a1, 0x38($sp)
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ beqz   $v0, .L158
/* 0134 */ lw     $a1, 0x38($sp)
/* 0138 */ lw     $t1, 0x14($s0)
/* 013C */ sll    $t3, $t1, 1
/* 0140 */ bltzl  $t3, .L15C
/* 0144 */ lw     $t7, 0x14($s0)
/* 0148 */ lbu    $t5, 0x14($s0)
/* 014C */ sw     $zero, 0x10($s0)
/* 0150 */ ori    $t6, $t5, 0x20
/* 0154 */ sb     $t6, 0x14($s0)
.L158:
/* 0158 */ lw     $t7, 0x14($s0)
.L15C:
/* 015C */ sll    $t8, $t7, 2
/* 0160 */ srl    $t9, $t8, 31
/* 0164 */ beql   $t9, $zero, .L2A8
/* 0168 */ lw     $ra, 0x1C($sp)
/* 016C */ lw     $t0, 0x0($s0)
/* 0170 */ beql   $t0, $zero, .L2A8
/* 0174 */ lw     $ra, 0x1C($sp)
/* 0178 */ lw     $t9, GOT_trackFindBlock($gp)
/* 017C */ lwc1   $f12, 0xC($a1)
/* 0180 */ lwc1   $f14, 0x10($a1)
/* 0184 */ jalr   $t9
/* 0188 */ lw     $a2, 0x14($a1)
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ or     $a0, $v0, $zero
/* 0194 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ beqz   $v0, .L2A4
/* 01A8 */ or     $a0, $v0, $zero
/* 01AC */ lh     $t1, 0x30($v0)
/* 01B0 */ andi   $t2, $t1, 0x8
/* 01B4 */ beql   $t2, $zero, .L2A8
/* 01B8 */ lw     $ra, 0x1C($sp)
/* 01BC */ lw     $t9, GOT_blockFindShapeByTag($gp)
/* 01C0 */ lw     $a1, 0x0($s0)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ beqz   $v0, .L2A4
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ lw     $t9, GOT_func_8004A2CC($gp)
/* 01D8 */ lh     $a0, 0x0($v0)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ sw     $v0, 0x28($sp)
/* 01EC */ lbu    $t3, 0x4($s0)
/* 01F0 */ lw     $t4, GOT_D_8008C950($gp)
/* 01F4 */ lw     $t6, 0x10($s0)
/* 01F8 */ lw     $a0, GOT_ro($gp)
/* 01FC */ lbu    $t4, 0x0($t4)
/* 0200 */ addiu  $a0, $a0, %lo(ro_24)
/* 0204 */ multu  $t3, $t4
/* 0208 */ mflo   $t5
/* 020C */ addu   $a1, $t6, $t5
/* 0210 */ sw     $a1, 0x10($s0)
/* 0214 */ lw     $t9, GOT_func_80060B20($gp)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $v1, 0x10($s0)
/* 0224 */ lw     $gp, 0x18($sp)
/* 0228 */ bgezl  $v1, .L240
/* 022C */ lw     $t8, 0x8($s0)
/* 0230 */ sw     $zero, 0x10($s0)
/* 0234 */ b      .L29C
/* 0238 */ or     $v1, $zero, $zero
/* 023C */ lw     $t8, 0x8($s0)
.L240:
/* 0240 */ slt    $at, $t8, $v1
/* 0244 */ beql   $at, $zero, .L2A0
/* 0248 */ lw     $t7, 0x28($sp)
/* 024C */ lw     $t9, 0x24($sp)
/* 0250 */ addiu  $at, $zero, -0x1
/* 0254 */ lh     $a0, 0x1E($t9)
/* 0258 */ beql   $a0, $at, .L298
/* 025C */ lw     $v1, 0xC($s0)
/* 0260 */ lw     $t9, GOT_bitTableSet($gp)
/* 0264 */ addiu  $a1, $zero, 0x1
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lbu    $t0, 0x14($s0)
/* 0274 */ lw     $v1, 0x8($s0)
/* 0278 */ lw     $gp, 0x18($sp)
/* 027C */ andi   $t3, $t0, 0xFFDF
/* 0280 */ sb     $t3, 0x14($s0)
/* 0284 */ ori    $t4, $t3, 0x40
/* 0288 */ sb     $t4, 0x14($s0)
/* 028C */ b      .L29C
/* 0290 */ sw     $v1, 0x10($s0)
/* 0294 */ lw     $v1, 0xC($s0)
.L298:
/* 0298 */ sw     $v1, 0x10($s0)
.L29C:
/* 029C */ lw     $t7, 0x28($sp)
.L2A0:
/* 02A0 */ sw     $v1, 0x4($t7)
.L2A4:
/* 02A4 */ lw     $ra, 0x1C($sp)
.L2A8:
/* 02A8 */ lw     $s0, 0x14($sp)
/* 02AC */ addiu  $sp, $sp, 0x38
/* 02B0 */ jr     $ra
/* 02B4 */ nop

# export 2
glabel TexFrameAnimato_update
/* 02B8 */ sw     $a0, 0x0($sp)
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 3
glabel TexFrameAnimato_print
/* 02C4 */ lui    $gp, 0x0
/* 02C8 */ ori    $gp, $gp, 0x0
/* 02CC */ nop
/* 02D0 */ addiu  $sp, $sp, -0x28
/* 02D4 */ sw     $ra, 0x24($sp)
/* 02D8 */ sw     $gp, 0x20($sp)
/* 02DC */ lb     $t6, 0x3F($sp)
/* 02E0 */ lw     $t7, 0x38($sp)
/* 02E4 */ lui    $at, 0x3F80
/* 02E8 */ beql   $t6, $zero, .L30C
/* 02EC */ lw     $ra, 0x24($sp)
/* 02F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02F4 */ mtc1   $at, $f18
/* 02F8 */ sw     $t7, 0x10($sp)
/* 02FC */ jalr   $t9
/* 0300 */ swc1   $f18, 0x14($sp)
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ lw     $ra, 0x24($sp)
.L30C:
/* 030C */ addiu  $sp, $sp, 0x28
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 4
glabel TexFrameAnimato_free
/* 0318 */ sw     $a0, 0x0($sp)
/* 031C */ sw     $a1, 0x4($sp)
/* 0320 */ jr     $ra
/* 0324 */ nop

# export 5
glabel TexFrameAnimato_getModelFlags
/* 0328 */ sw     $a0, 0x0($sp)
/* 032C */ or     $v0, $zero, $zero
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 6
glabel TexFrameAnimato_getStateSize
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ sw     $a1, 0x4($sp)
/* 0340 */ addiu  $v0, $zero, 0x18
/* 0344 */ jr     $ra
/* 0348 */ nop
/* 034C */ nop

dll_rodata
ro_0:
    .asciz " TFRAME ANIMATOR: no speed give \n"
    .balign 4
ro_24:
    .asciz " TEXFRAMEANIM %i "
    .balign 4
    .asciz " Set bit %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000
