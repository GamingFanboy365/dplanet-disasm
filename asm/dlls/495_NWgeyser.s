# DLL 495 (id 0x811E): NWgeyser (objects: NWgeyser)
# text 0x2B0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWgeyser_ctor
dll_dtor   NWgeyser_dtor
dll_export NWgeyser_setup  # 0
dll_export NWgeyser_control  # 1
dll_export NWgeyser_update  # 2
dll_export NWgeyser_print  # 3
dll_export NWgeyser_free  # 4
dll_export NWgeyser_getModelFlags  # 5
dll_export NWgeyser_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import func_800267A4, 0x14
got_import gDLL_animseq, 0x18
got_import objHitsOn, 0x1C
got_import objFindTexture, 0x20
dll_gp_relocs
    .word NWgeyser_setup
    .word NWgeyser_control
    .word NWgeyser_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel NWgeyser_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWgeyser_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWgeyser_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lhu    $t6, 0xB0($a0)
/* 0030 */ lw     $t8, GOT_text($gp)
/* 0034 */ ori    $t7, $t6, 0x6000
/* 0038 */ addiu  $t8, $t8, %lo(NWgeyser_seqCallback)
/* 003C */ sh     $t7, 0xB0($a0)
/* 0040 */ sw     $t8, 0xBC($a0)
/* 0044 */ jr     $ra
/* 0048 */ nop

# export 1
glabel NWgeyser_control
/* 004C */ lui    $gp, 0x0
/* 0050 */ ori    $gp, $gp, 0x0
/* 0054 */ nop
/* 0058 */ addiu  $sp, $sp, -0x20
/* 005C */ sw     $ra, 0x1C($sp)
/* 0060 */ sw     $gp, 0x18($sp)
/* 0064 */ or     $a1, $a0, $zero
/* 0068 */ lw     $t9, GOT_bitTableGet($gp)
/* 006C */ addiu  $a0, $zero, 0xA
/* 0070 */ sw     $a1, 0x20($sp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ beqz   $v0, .LB4
/* 0084 */ lw     $a1, 0x20($sp)
/* 0088 */ lhu    $t7, 0xB0($a1)
/* 008C */ addiu  $t6, $zero, 0x4000
/* 0090 */ sh     $t6, 0x6($a1)
/* 0094 */ ori    $t8, $t7, 0x8000
/* 0098 */ sh     $t8, 0xB0($a1)
/* 009C */ lw     $t9, GOT_func_800267A4($gp)
/* 00A0 */ or     $a0, $a1, $zero
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ b      .LF0
/* 00B0 */ lw     $gp, 0x18($sp)
.LB4:
/* 00B4 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00B8 */ sw     $a1, 0x20($sp)
/* 00BC */ or     $a0, $zero, $zero
/* 00C0 */ lw     $t9, 0x0($t9)
/* 00C4 */ addiu  $a2, $zero, -0x1
/* 00C8 */ lw     $t0, 0x0($t9)
/* 00CC */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ lw     $a0, 0x20($sp)
/* 00E0 */ lw     $t9, GOT_objHitsOn($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x18($sp)
.LF0:
/* 00F0 */ lw     $ra, 0x1C($sp)
/* 00F4 */ addiu  $sp, $sp, 0x20
/* 00F8 */ jr     $ra
/* 00FC */ nop

# export 2
glabel NWgeyser_update
/* 0100 */ sw     $a0, 0x0($sp)
/* 0104 */ jr     $ra
/* 0108 */ nop

# export 3
glabel NWgeyser_print
/* 010C */ sw     $a0, 0x0($sp)
/* 0110 */ sw     $a1, 0x4($sp)
/* 0114 */ sw     $a2, 0x8($sp)
/* 0118 */ sw     $a3, 0xC($sp)
/* 011C */ jr     $ra
/* 0120 */ nop

# export 4
glabel NWgeyser_free
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ sw     $a1, 0x4($sp)
/* 012C */ jr     $ra
/* 0130 */ nop

# export 5
glabel NWgeyser_getModelFlags
/* 0134 */ sw     $a0, 0x0($sp)
/* 0138 */ or     $v0, $zero, $zero
/* 013C */ jr     $ra
/* 0140 */ nop

# export 6
glabel NWgeyser_getStateSize
/* 0144 */ sw     $a0, 0x0($sp)
/* 0148 */ sw     $a1, 0x4($sp)
/* 014C */ or     $v0, $zero, $zero
/* 0150 */ jr     $ra
/* 0154 */ nop

# Scrolls the water textures; bit 0x0A asks for the sequence to go on.
glabel NWgeyser_seqCallback
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x20
/* 0168 */ sw     $a3, 0x2C($sp)
/* 016C */ or     $a3, $a2, $zero
/* 0170 */ sw     $ra, 0x1C($sp)
/* 0174 */ sw     $gp, 0x18($sp)
/* 0178 */ sw     $a0, 0x20($sp)
/* 017C */ sw     $a1, 0x24($sp)
/* 0180 */ sw     $a2, 0x28($sp)
/* 0184 */ lw     $t9, GOT_bitTableGet($gp)
/* 0188 */ addiu  $a0, $zero, 0xA
/* 018C */ sw     $a3, 0x28($sp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ beqz   $v0, .L1B0
/* 01A0 */ lw     $a3, 0x28($sp)
/* 01A4 */ lbu    $t6, 0x9D($a3)
/* 01A8 */ ori    $t7, $t6, 0x4
/* 01AC */ sb     $t7, 0x9D($a3)
.L1B0:
/* 01B0 */ lw     $t9, GOT_objFindTexture($gp)
/* 01B4 */ lw     $a0, 0x20($sp)
/* 01B8 */ or     $a1, $zero, $zero
/* 01BC */ or     $a2, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ sw     $a3, 0x28($sp)
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ beqz   $v0, .L22C
/* 01D0 */ lw     $a3, 0x28($sp)
/* 01D4 */ lh     $a0, 0x8($v0)
/* 01D8 */ addiu  $a0, $a0, 0x20
/* 01DC */ sll    $t8, $a0, 16
/* 01E0 */ sra    $t9, $t8, 16
/* 01E4 */ slti   $at, $t9, 0x801
/* 01E8 */ bnez   $at, .L1FC
/* 01EC */ or     $a0, $t9, $zero
/* 01F0 */ addiu  $a0, $t9, -0x800
/* 01F4 */ sll    $t0, $a0, 16
/* 01F8 */ sra    $a0, $t0, 16
.L1FC:
/* 01FC */ lh     $v1, 0xA($v0)
/* 0200 */ sh     $a0, 0x8($v0)
/* 0204 */ addiu  $v1, $v1, 0xA0
/* 0208 */ sll    $t2, $v1, 16
/* 020C */ sra    $t3, $t2, 16
/* 0210 */ slti   $at, $t3, 0x801
/* 0214 */ bnez   $at, .L228
/* 0218 */ or     $v1, $t3, $zero
/* 021C */ addiu  $v1, $t3, -0x800
/* 0220 */ sll    $t4, $v1, 16
/* 0224 */ sra    $v1, $t4, 16
.L228:
/* 0228 */ sh     $v1, 0xA($v0)
.L22C:
/* 022C */ lw     $t9, GOT_objFindTexture($gp)
/* 0230 */ lw     $a0, 0x20($sp)
/* 0234 */ addiu  $a1, $zero, 0x1
/* 0238 */ or     $a2, $zero, $zero
/* 023C */ jalr   $t9
/* 0240 */ sw     $a3, 0x28($sp)
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ beqz   $v0, .L280
/* 024C */ lw     $a3, 0x28($sp)
/* 0250 */ lh     $v1, 0xA($v0)
/* 0254 */ addiu  $v1, $v1, 0x100
/* 0258 */ sll    $t6, $v1, 16
/* 025C */ sra    $t7, $t6, 16
/* 0260 */ slti   $at, $t7, 0x801
/* 0264 */ bnez   $at, .L27C
/* 0268 */ or     $v1, $t7, $zero
/* 026C */ addiu  $v1, $t7, -0x800
/* 0270 */ sll    $t8, $v1, 16
/* 0274 */ sra    $t9, $t8, 16
/* 0278 */ or     $v1, $t9, $zero
.L27C:
/* 027C */ sh     $v1, 0xA($v0)
.L280:
/* 0280 */ lh     $t0, 0x7C($a3)
/* 0284 */ sb     $zero, 0x62($a3)
/* 0288 */ or     $v0, $zero, $zero
/* 028C */ andi   $t1, $t0, 0xFFBF
/* 0290 */ sh     $t1, 0x7A($a3)
/* 0294 */ lw     $ra, 0x1C($sp)
/* 0298 */ addiu  $sp, $sp, 0x20
/* 029C */ jr     $ra
/* 02A0 */ nop
/* 02A4 */ nop
/* 02A8 */ nop
/* 02AC */ nop
