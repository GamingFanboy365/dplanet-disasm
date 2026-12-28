# DLL 600 (id 0x8187): WL_podiumgem (objects: WL_podiumgem)
# text 0x370, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_podiumgem_ctor
dll_dtor   WL_podiumgem_dtor
dll_export WL_podiumgem_setup  # 0
dll_export WL_podiumgem_control  # 1
dll_export WL_podiumgem_update  # 2
dll_export WL_podiumgem_print  # 3
dll_export WL_podiumgem_free  # 4
dll_export WL_podiumgem_getModelFlags  # 5
dll_export WL_podiumgem_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import objGetPlayer, 0x18
got_import gDLL_animseq, 0x1C
got_import objSendMessage, 0x20
got_import objPopMessage, 0x24
got_import bitTableSet, 0x28
got_import objDrawModel, 0x2C
dll_gp_relocs
    .word WL_podiumgem_setup
    .word WL_podiumgem_control
    .word WL_podiumgem_print
dll_data_relocs
dll_got_end

dll_text

glabel WL_podiumgem_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_podiumgem_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_podiumgem_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s1, 0x1C($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ jalr   $t9
/* 0054 */ addiu  $a1, $zero, 0x2
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ lw     $v1, 0x2C($sp)
/* 0060 */ lw     $t6, GOT_text($gp)
/* 0064 */ addiu  $t6, $t6, %lo(WL_podiumgem_seqCallback)
/* 0068 */ sw     $t6, 0xBC($s0)
/* 006C */ lb     $t7, 0x18($v1)
/* 0070 */ sll    $t8, $t7, 8
/* 0074 */ sh     $t8, 0x0($s0)
/* 0078 */ lw     $t9, GOT_bitTableGet($gp)
/* 007C */ lh     $a0, 0x1E($v1)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x20($sp)
/* 008C */ beqz   $v0, .LA0
/* 0090 */ lw     $v1, 0x2C($sp)
/* 0094 */ addiu  $v0, $zero, 0x1
/* 0098 */ sw     $v0, 0xDC($s0)
/* 009C */ sw     $v0, 0xE0($s0)
.LA0:
/* 00A0 */ lh     $t9, 0x1E($v1)
/* 00A4 */ sh     $t9, 0x0($s1)
/* 00A8 */ lh     $t0, 0x20($v1)
/* 00AC */ sb     $zero, 0x4($s1)
/* 00B0 */ sh     $t0, 0x2($s1)
/* 00B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00B8 */ lh     $a0, 0x2($s1)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ beqz   $v0, .LF8
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $at, GOT_ro($gp)
/* 00D0 */ addiu  $t1, $zero, 0x1
/* 00D4 */ sb     $t1, 0x4($s1)
/* 00D8 */ lwc1   $f4, %lo(ro_0)($at)
/* 00DC */ lui    $at, 0xC2CE
/* 00E0 */ mtc1   $at, $f6
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ swc1   $f4, 0xC($s0)
/* 00EC */ swc1   $f6, 0x10($s0)
/* 00F0 */ lwc1   $f8, %lo(ro_4)($at)
/* 00F4 */ swc1   $f8, 0x14($s0)
.LF8:
/* 00F8 */ lw     $ra, 0x24($sp)
/* 00FC */ lw     $s0, 0x18($sp)
/* 0100 */ lw     $s1, 0x1C($sp)
/* 0104 */ jr     $ra
/* 0108 */ addiu  $sp, $sp, 0x28

# export 1
glabel WL_podiumgem_control
/* 010C */ lui    $gp, 0x0
/* 0110 */ ori    $gp, $gp, 0x0
/* 0114 */ nop
/* 0118 */ addiu  $sp, $sp, -0x40
/* 011C */ sw     $s3, 0x24($sp)
/* 0120 */ or     $s3, $a0, $zero
/* 0124 */ sw     $ra, 0x2C($sp)
/* 0128 */ sw     $gp, 0x28($sp)
/* 012C */ sw     $s2, 0x20($sp)
/* 0130 */ sw     $s1, 0x1C($sp)
/* 0134 */ sw     $s0, 0x18($sp)
/* 0138 */ lw     $t9, GOT_objGetPlayer($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $s2, 0xB8($s3)
/* 0148 */ addiu  $at, $zero, -0x1
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ lh     $a0, 0x2($s2)
/* 0154 */ or     $s0, $v0, $zero
/* 0158 */ beql   $a0, $at, .L1B4
/* 015C */ lw     $t1, 0xDC($s3)
/* 0160 */ lbu    $t6, 0x4($s2)
/* 0164 */ bnel   $t6, $zero, .L1B4
/* 0168 */ lw     $t1, 0xDC($s3)
/* 016C */ lw     $t9, GOT_bitTableGet($gp)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ beqz   $v0, .L1B0
/* 017C */ lw     $gp, 0x28($sp)
/* 0180 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0184 */ or     $a0, $zero, $zero
/* 0188 */ or     $a1, $s3, $zero
/* 018C */ lw     $t7, 0x0($t7)
/* 0190 */ addiu  $a2, $zero, -0x1
/* 0194 */ lw     $t8, 0x0($t7)
/* 0198 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ addiu  $t0, $zero, 0x1
/* 01AC */ sb     $t0, 0x4($s2)
.L1B0:
/* 01B0 */ lw     $t1, 0xDC($s3)
.L1B4:
/* 01B4 */ bnez   $t1, .L21C
/* 01B8 */ nop
/* 01BC */ lbu    $t2, 0xAF($s3)
/* 01C0 */ andi   $t3, $t2, 0x1
/* 01C4 */ beqz   $t3, .L21C
/* 01C8 */ nop
/* 01CC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 01D0 */ lui    $t4, 0x2
/* 01D4 */ sw     $t4, 0x34($sp)
/* 01D8 */ lw     $t5, 0x0($t5)
/* 01DC */ addiu  $a0, $zero, 0x163
/* 01E0 */ or     $a1, $zero, $zero
/* 01E4 */ lw     $t6, 0x0($t5)
/* 01E8 */ or     $a2, $zero, $zero
/* 01EC */ lw     $t9, 0x7C($t6)  # gDLL_animseq[30]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x28($sp)
/* 01FC */ lui    $a1, 0x7
/* 0200 */ ori    $a1, $a1, 0xA
/* 0204 */ lw     $t9, GOT_objSendMessage($gp)
/* 0208 */ or     $a0, $s0, $zero
/* 020C */ or     $a2, $s3, $zero
/* 0210 */ jalr   $t9
/* 0214 */ lw     $a3, 0x34($sp)
/* 0218 */ lw     $gp, 0x28($sp)
.L21C:
/* 021C */ lw     $t9, GOT_objPopMessage($gp)
/* 0220 */ addiu  $s1, $sp, 0x34
/* 0224 */ or     $a1, $s1, $zero
/* 0228 */ or     $a0, $s3, $zero
/* 022C */ or     $a2, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ or     $a3, $zero, $zero
/* 0238 */ beqz   $v0, .L28C
/* 023C */ lw     $gp, 0x28($sp)
/* 0240 */ lui    $s0, 0x7
/* 0244 */ ori    $s0, $s0, 0xB
.L248:
/* 0248 */ lw     $t7, 0x34($sp)
/* 024C */ bne    $t7, $s0, .L26C
/* 0250 */ nop
/* 0254 */ lw     $t9, GOT_bitTableSet($gp)
/* 0258 */ lh     $a0, 0x0($s2)
/* 025C */ addiu  $a1, $zero, 0x1
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x28($sp)
.L26C:
/* 026C */ lw     $t9, GOT_objPopMessage($gp)
/* 0270 */ or     $a0, $s3, $zero
/* 0274 */ or     $a1, $s1, $zero
/* 0278 */ or     $a2, $zero, $zero
/* 027C */ jalr   $t9
/* 0280 */ or     $a3, $zero, $zero
/* 0284 */ bnez   $v0, .L248
/* 0288 */ lw     $gp, 0x28($sp)
.L28C:
/* 028C */ lw     $ra, 0x2C($sp)
/* 0290 */ lw     $s0, 0x18($sp)
/* 0294 */ lw     $s1, 0x1C($sp)
/* 0298 */ lw     $s2, 0x20($sp)
/* 029C */ lw     $s3, 0x24($sp)
/* 02A0 */ jr     $ra
/* 02A4 */ addiu  $sp, $sp, 0x40

# export 2
glabel WL_podiumgem_update
/* 02A8 */ sw     $a0, 0x0($sp)
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 3
glabel WL_podiumgem_print
/* 02B4 */ lui    $gp, 0x0
/* 02B8 */ ori    $gp, $gp, 0x0
/* 02BC */ nop
/* 02C0 */ addiu  $sp, $sp, -0x28
/* 02C4 */ sw     $ra, 0x24($sp)
/* 02C8 */ sw     $gp, 0x20($sp)
/* 02CC */ lb     $t6, 0x3F($sp)
/* 02D0 */ beql   $t6, $zero, .L308
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $t7, 0xE0($a0)
/* 02DC */ lw     $t8, 0x38($sp)
/* 02E0 */ lui    $at, 0x3F80
/* 02E4 */ bnel   $t7, $zero, .L308
/* 02E8 */ lw     $ra, 0x24($sp)
/* 02EC */ lw     $t9, GOT_objDrawModel($gp)
/* 02F0 */ mtc1   $at, $f18
/* 02F4 */ sw     $t8, 0x10($sp)
/* 02F8 */ jalr   $t9
/* 02FC */ swc1   $f18, 0x14($sp)
/* 0300 */ lw     $gp, 0x20($sp)
/* 0304 */ lw     $ra, 0x24($sp)
.L308:
/* 0308 */ addiu  $sp, $sp, 0x28
/* 030C */ jr     $ra
/* 0310 */ nop

# export 4
glabel WL_podiumgem_free
/* 0314 */ sw     $a0, 0x0($sp)
/* 0318 */ sw     $a1, 0x4($sp)
/* 031C */ jr     $ra
/* 0320 */ nop

# export 5
glabel WL_podiumgem_getModelFlags
/* 0324 */ sw     $a0, 0x0($sp)
/* 0328 */ or     $v0, $zero, $zero
/* 032C */ jr     $ra
/* 0330 */ nop

# export 6
glabel WL_podiumgem_getStateSize
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ sw     $a1, 0x4($sp)
/* 033C */ addiu  $v0, $zero, 0x6
/* 0340 */ jr     $ra
/* 0344 */ nop

# sequence callback; only clears a flag
glabel WL_podiumgem_seqCallback
/* 0348 */ sw     $a0, 0x0($sp)
/* 034C */ sw     $a1, 0x4($sp)
/* 0350 */ sw     $a3, 0xC($sp)
/* 0354 */ sb     $zero, 0x62($a2)
/* 0358 */ or     $v0, $zero, $zero
/* 035C */ jr     $ra
/* 0360 */ nop
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .word 0x46439000  # 12516f
ro_4:
    .word 0x4480A000  # 1029f
    .word 0x00000000
    .word 0x00000000
