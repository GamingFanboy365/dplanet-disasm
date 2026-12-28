# DLL 571 (id 0x816A): DIMbosscrackpar (objects: DIMbosscrackpar)
# text 0x2A0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMbosscrackpar_ctor
dll_dtor   DIMbosscrackpar_dtor
dll_export DIMbosscrackpar_setup  # 0
dll_export DIMbosscrackpar_control  # 1
dll_export DIMbosscrackpar_update  # 2
dll_export DIMbosscrackpar_print  # 3
dll_export DIMbosscrackpar_free  # 4
dll_export DIMbosscrackpar_getModelFlags  # 5
dll_export DIMbosscrackpar_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_partfx, 0x14
got_import gDLL_expgfx, 0x18
dll_gp_relocs
    .word DIMbosscrackpar_setup
    .word DIMbosscrackpar_control
    .word DIMbosscrackpar_free
    .word DIMbosscrackpar_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DIMbosscrackpar_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMbosscrackpar_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMbosscrackpar_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $at, GOT_ro($gp)
/* 002C */ lw     $t6, GOT_text($gp)
/* 0030 */ sh     $zero, 0x0($a0)
/* 0034 */ lwc1   $f4, %lo(ro_0)($at)
/* 0038 */ addiu  $t6, $t6, %lo(DIMbosscrackpar_seqCallback)
/* 003C */ sw     $t6, 0xBC($a0)
/* 0040 */ swc1   $f4, 0x8($a0)
/* 0044 */ lb     $t7, 0x24($a1)
/* 0048 */ sll    $t8, $t7, 8
/* 004C */ sh     $t8, 0x0($a0)
/* 0050 */ lb     $t9, 0x23($a1)
/* 0054 */ sll    $t0, $t9, 8
/* 0058 */ sh     $t0, 0x2($a0)
/* 005C */ lb     $t1, 0x22($a1)
/* 0060 */ sll    $t2, $t1, 8
/* 0064 */ sh     $t2, 0x4($a0)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 1
glabel DIMbosscrackpar_control
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ addiu  $sp, $sp, -0x30
/* 0080 */ sw     $ra, 0x24($sp)
/* 0084 */ sw     $gp, 0x20($sp)
/* 0088 */ sw     $a0, 0x30($sp)
/* 008C */ lw     $t6, 0x30($sp)
/* 0090 */ lw     $t9, GOT_bitTableGet($gp)
/* 0094 */ lw     $v1, 0x4C($t6)
/* 0098 */ lh     $a0, 0x1E($v1)
/* 009C */ jalr   $t9
/* 00A0 */ sw     $v1, 0x2C($sp)
/* 00A4 */ lw     $gp, 0x20($sp)
/* 00A8 */ beqz   $v0, .L124
/* 00AC */ lw     $v1, 0x2C($sp)
/* 00B0 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 00B4 */ lh     $a1, 0x1A($v1)
/* 00B8 */ addiu  $t7, $zero, -0x1
/* 00BC */ lw     $t8, 0x0($t8)
/* 00C0 */ sw     $t7, 0x10($sp)
/* 00C4 */ sw     $zero, 0x14($sp)
/* 00C8 */ lw     $t9, 0x0($t8)
/* 00CC */ lw     $a0, 0x30($sp)
/* 00D0 */ or     $a2, $zero, $zero
/* 00D4 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 00D8 */ addiu  $a3, $zero, 0x2
/* 00DC */ addiu  $a1, $a1, 0x4C6
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ addiu  $t0, $zero, -0x1
/* 00F0 */ sw     $t0, 0x10($sp)
/* 00F4 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 00F8 */ sw     $zero, 0x14($sp)
/* 00FC */ lw     $a0, 0x30($sp)
/* 0100 */ lw     $t1, 0x0($t1)
/* 0104 */ addiu  $a1, $zero, 0x4C8
/* 0108 */ or     $a2, $zero, $zero
/* 010C */ lw     $t2, 0x0($t1)
/* 0110 */ addiu  $a3, $zero, 0x2
/* 0114 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x20($sp)
.L124:
/* 0124 */ lw     $ra, 0x24($sp)
/* 0128 */ addiu  $sp, $sp, 0x30
/* 012C */ jr     $ra
/* 0130 */ nop

# export 2
glabel DIMbosscrackpar_update
/* 0134 */ sw     $a0, 0x0($sp)
/* 0138 */ jr     $ra
/* 013C */ nop

# export 3
glabel DIMbosscrackpar_print
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ sw     $a1, 0x4($sp)
/* 0148 */ sw     $a2, 0x8($sp)
/* 014C */ sw     $a3, 0xC($sp)
/* 0150 */ jr     $ra
/* 0154 */ nop

# export 4
glabel DIMbosscrackpar_free
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x20
/* 0168 */ sw     $ra, 0x1C($sp)
/* 016C */ sw     $gp, 0x18($sp)
/* 0170 */ sw     $a1, 0x24($sp)
/* 0174 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0178 */ lw     $t6, 0x0($t6)
/* 017C */ lw     $t7, 0x0($t6)
/* 0180 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lw     $ra, 0x1C($sp)
/* 0194 */ addiu  $sp, $sp, 0x20
/* 0198 */ jr     $ra
/* 019C */ nop

# export 5
glabel DIMbosscrackpar_getModelFlags
/* 01A0 */ sw     $a0, 0x0($sp)
/* 01A4 */ or     $v0, $zero, $zero
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 6
glabel DIMbosscrackpar_getStateSize
/* 01B0 */ sw     $a0, 0x0($sp)
/* 01B4 */ sw     $a1, 0x4($sp)
/* 01B8 */ or     $v0, $zero, $zero
/* 01BC */ jr     $ra
/* 01C0 */ nop

# sequence callback; two particle effects while its bit is set
glabel DIMbosscrackpar_seqCallback
/* 01C4 */ lui    $gp, 0x0
/* 01C8 */ ori    $gp, $gp, 0x0
/* 01CC */ nop
/* 01D0 */ addiu  $sp, $sp, -0x30
/* 01D4 */ sw     $ra, 0x24($sp)
/* 01D8 */ sw     $gp, 0x20($sp)
/* 01DC */ sw     $a0, 0x30($sp)
/* 01E0 */ sw     $a1, 0x34($sp)
/* 01E4 */ sw     $a2, 0x38($sp)
/* 01E8 */ sw     $a3, 0x3C($sp)
/* 01EC */ lw     $t6, 0x30($sp)
/* 01F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01F4 */ lw     $v1, 0x4C($t6)
/* 01F8 */ lh     $a0, 0x1E($v1)
/* 01FC */ jalr   $t9
/* 0200 */ sw     $v1, 0x2C($sp)
/* 0204 */ lw     $gp, 0x20($sp)
/* 0208 */ bnez   $v0, .L218
/* 020C */ lw     $v1, 0x2C($sp)
/* 0210 */ b      .L290
/* 0214 */ or     $v0, $zero, $zero
.L218:
/* 0218 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 021C */ lh     $a1, 0x1A($v1)
/* 0220 */ addiu  $t7, $zero, -0x1
/* 0224 */ lw     $t8, 0x0($t8)
/* 0228 */ sw     $t7, 0x10($sp)
/* 022C */ sw     $zero, 0x14($sp)
/* 0230 */ lw     $t9, 0x0($t8)
/* 0234 */ lw     $a0, 0x30($sp)
/* 0238 */ or     $a2, $zero, $zero
/* 023C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0240 */ addiu  $a3, $zero, 0x2
/* 0244 */ addiu  $a1, $a1, 0x4C6
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x20($sp)
/* 0254 */ addiu  $t0, $zero, -0x1
/* 0258 */ sw     $t0, 0x10($sp)
/* 025C */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0260 */ sw     $zero, 0x14($sp)
/* 0264 */ lw     $a0, 0x30($sp)
/* 0268 */ lw     $t1, 0x0($t1)
/* 026C */ addiu  $a1, $zero, 0x4C8
/* 0270 */ or     $a2, $zero, $zero
/* 0274 */ lw     $t2, 0x0($t1)
/* 0278 */ addiu  $a3, $zero, 0x2
/* 027C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ or     $v0, $zero, $zero
.L290:
/* 0290 */ lw     $ra, 0x24($sp)
/* 0294 */ addiu  $sp, $sp, 0x30
/* 0298 */ jr     $ra
/* 029C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
