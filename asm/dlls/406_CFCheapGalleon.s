# DLL 406 (id 0x80C5): CFCheapGalleon (objects: CFCheapGalleon)
# text 0x320, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFCheapGalleon_ctor
dll_dtor   CFCheapGalleon_dtor
dll_export CFCheapGalleon_setup  # 0
dll_export CFCheapGalleon_control  # 1
dll_export CFCheapGalleon_update  # 2
dll_export CFCheapGalleon_print  # 3
dll_export CFCheapGalleon_free  # 4
dll_export CFCheapGalleon_getModelFlags  # 5
dll_export CFCheapGalleon_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import camDistanceToActive, 0x14
got_import gDLL_gameplay, 0x18
got_import func_80014670, 0x1C
got_import D_8008C958, 0x20
got_import func_80024108, 0x24
got_import D_8008C950, 0x28
dll_gp_relocs
    .word CFCheapGalleon_control
dll_data_relocs
dll_got_end

dll_text

glabel CFCheapGalleon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFCheapGalleon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFCheapGalleon_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ addiu  $t8, $zero, 0x4
/* 0028 */ sll    $t7, $t6, 8
/* 002C */ sh     $t7, 0x0($a0)
/* 0030 */ addiu  $t9, $zero, 0xB6
/* 0034 */ sb     $t8, 0x0($v0)
/* 0038 */ sh     $t9, 0x4($a0)
/* 003C */ addiu  $t0, $zero, -0x1
/* 0040 */ sb     $t0, 0x1($v0)
/* 0044 */ lhu    $t1, 0xB0($a0)
/* 0048 */ ori    $t2, $t1, 0x4000
/* 004C */ sh     $t2, 0xB0($a0)
/* 0050 */ jr     $ra
/* 0054 */ nop

# export 1
glabel CFCheapGalleon_control
/* 0058 */ lui    $gp, 0x0
/* 005C */ ori    $gp, $gp, 0x0
/* 0060 */ nop
/* 0064 */ addiu  $sp, $sp, -0x38
/* 0068 */ sw     $s1, 0x1C($sp)
/* 006C */ or     $s1, $a0, $zero
/* 0070 */ sw     $ra, 0x24($sp)
/* 0074 */ sw     $gp, 0x20($sp)
/* 0078 */ sw     $s0, 0x18($sp)
/* 007C */ lw     $v0, 0x4C($s1)
/* 0080 */ lw     $t9, GOT_func_800147EC($gp)
/* 0084 */ lw     $s0, 0xB8($s1)
/* 0088 */ lh     $a0, 0x1E($v0)
/* 008C */ jalr   $t9
/* 0090 */ sw     $v0, 0x34($sp)
/* 0094 */ beqz   $v0, .LA8
/* 0098 */ lw     $gp, 0x20($sp)
/* 009C */ addiu  $t6, $zero, 0xFF
/* 00A0 */ b      .L23C
/* 00A4 */ sb     $t6, 0x36($s1)
.LA8:
/* 00A8 */ lw     $t9, GOT_camDistanceToActive($gp)
/* 00AC */ lwc1   $f12, 0xC($s1)
/* 00B0 */ lwc1   $f14, 0x10($s1)
/* 00B4 */ jalr   $t9
/* 00B8 */ lw     $a2, 0x14($s1)
/* 00BC */ lbu    $t7, 0x0($s0)
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ mov.s  $f2, $f0
/* 00C8 */ andi   $t8, $t7, 0x4
/* 00CC */ beqz   $t8, .L170
/* 00D0 */ nop
/* 00D4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00D8 */ addiu  $a0, $zero, 0x590
/* 00DC */ swc1   $f2, 0x2C($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ bnez   $v0, .L120
/* 00F0 */ lwc1   $f2, 0x2C($sp)
/* 00F4 */ lui    $at, 0x4220
/* 00F8 */ mtc1   $at, $f4
/* 00FC */ nop
/* 0100 */ c.lt.s $f2, $f4
/* 0104 */ nop
/* 0108 */ bc1f   .L1A8
/* 010C */ nop
/* 0110 */ lb     $t9, 0x1($s0)
/* 0114 */ addiu  $at, $zero, -0x1
/* 0118 */ bne    $t9, $at, .L1A8
/* 011C */ nop
.L120:
/* 0120 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0124 */ lw     $t0, 0x34($sp)
/* 0128 */ lb     $a0, 0xAC($s1)
/* 012C */ lw     $t1, 0x0($t1)
/* 0130 */ addiu  $a2, $zero, 0x1
/* 0134 */ lb     $a1, 0x19($t0)
/* 0138 */ lw     $t2, 0x0($t1)
/* 013C */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x20($sp)
/* 014C */ addiu  $t3, $zero, 0x3C
/* 0150 */ sb     $t3, 0x1($s0)
/* 0154 */ lw     $t9, GOT_func_80014670($gp)
/* 0158 */ addiu  $a0, $zero, 0x590
/* 015C */ or     $a1, $zero, $zero
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ b      .L1A8
/* 016C */ lw     $gp, 0x20($sp)
.L170:
/* 0170 */ lw     $t9, GOT_func_800147EC($gp)
/* 0174 */ addiu  $a0, $zero, 0x591
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ beqz   $v0, .L1A8
/* 0184 */ lw     $gp, 0x20($sp)
/* 0188 */ addiu  $t4, $zero, 0x1E
/* 018C */ sb     $t4, 0x1($s0)
/* 0190 */ lw     $t9, GOT_func_80014670($gp)
/* 0194 */ addiu  $a0, $zero, 0x591
/* 0198 */ or     $a1, $zero, $zero
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x20($sp)
.L1A8:
/* 01A8 */ lw     $t9, GOT_func_80024108($gp)
/* 01AC */ lw     $a2, GOT_D_8008C958($gp)
/* 01B0 */ lui    $a1, 0x3BA3
/* 01B4 */ ori    $a1, $a1, 0xD70A
/* 01B8 */ or     $a0, $s1, $zero
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ lw     $a2, 0x0($a2)
/* 01C8 */ lb     $v1, 0x1($s0)
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ bltzl  $v1, .L240
/* 01D4 */ lw     $ra, 0x24($sp)
/* 01D8 */ lw     $t5, GOT_D_8008C950($gp)
/* 01DC */ lbu    $t5, 0x0($t5)
/* 01E0 */ subu   $t6, $v1, $t5
/* 01E4 */ sb     $t6, 0x1($s0)
/* 01E8 */ lb     $t7, 0x1($s0)
/* 01EC */ bgtzl  $t7, .L240
/* 01F0 */ lw     $ra, 0x24($sp)
/* 01F4 */ lbu    $t0, 0x0($s0)
/* 01F8 */ addiu  $t8, $zero, -0x1
/* 01FC */ sb     $t8, 0x1($s0)
/* 0200 */ xori   $t2, $t0, 0x4
/* 0204 */ andi   $t9, $t2, 0x4
/* 0208 */ beqz   $t9, .L23C
/* 020C */ sb     $t2, 0x0($s0)
/* 0210 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0214 */ lw     $t3, 0x34($sp)
/* 0218 */ lb     $a0, 0xAC($s1)
/* 021C */ lw     $t4, 0x0($t4)
/* 0220 */ or     $a2, $zero, $zero
/* 0224 */ lb     $a1, 0x19($t3)
/* 0228 */ lw     $t5, 0x0($t4)
/* 022C */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x20($sp)
.L23C:
/* 023C */ lw     $ra, 0x24($sp)
.L240:
/* 0240 */ lw     $s0, 0x18($sp)
/* 0244 */ lw     $s1, 0x1C($sp)
/* 0248 */ jr     $ra
/* 024C */ addiu  $sp, $sp, 0x38

# export 2
glabel CFCheapGalleon_update
/* 0250 */ lw     $v0, 0xB8($a0)
/* 0254 */ lbu    $t6, 0x0($v0)
/* 0258 */ andi   $t7, $t6, 0x4
/* 025C */ beql   $t7, $zero, .L29C
/* 0260 */ lb     $v1, 0x1($v0)
/* 0264 */ lb     $v1, 0x1($v0)
/* 0268 */ addiu  $at, $zero, 0x3C
/* 026C */ addiu  $t0, $zero, 0xFF
/* 0270 */ bltz   $v1, .L290
/* 0274 */ sll    $t8, $v1, 8
/* 0278 */ subu   $t8, $t8, $v1
/* 027C */ div    $zero, $t8, $at
/* 0280 */ mflo   $t9
/* 0284 */ sb     $t9, 0x36($a0)
/* 0288 */ jr     $ra
/* 028C */ nop
.L290:
/* 0290 */ jr     $ra
/* 0294 */ sb     $t0, 0x36($a0)
/* 0298 */ lb     $v1, 0x1($v0)
.L29C:
/* 029C */ addiu  $at, $zero, 0x1E
/* 02A0 */ bltz   $v1, .L2C8
/* 02A4 */ negu   $t1, $v1
/* 02A8 */ sll    $t2, $t1, 8
/* 02AC */ subu   $t2, $t2, $t1
/* 02B0 */ addiu  $t3, $t2, 0x3BC4
/* 02B4 */ div    $zero, $t3, $at
/* 02B8 */ mflo   $t4
/* 02BC */ sb     $t4, 0x36($a0)
/* 02C0 */ jr     $ra
/* 02C4 */ nop
.L2C8:
/* 02C8 */ sb     $zero, 0x36($a0)
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 3
glabel CFCheapGalleon_print
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ sw     $a1, 0x4($sp)
/* 02DC */ sw     $a2, 0x8($sp)
/* 02E0 */ sw     $a3, 0xC($sp)
/* 02E4 */ jr     $ra
/* 02E8 */ nop

# export 4
glabel CFCheapGalleon_free
/* 02EC */ sw     $a0, 0x0($sp)
/* 02F0 */ sw     $a1, 0x4($sp)
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 5
glabel CFCheapGalleon_getModelFlags
/* 02FC */ sw     $a0, 0x0($sp)
/* 0300 */ or     $v0, $zero, $zero
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 6
glabel CFCheapGalleon_getStateSize
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ sw     $a1, 0x4($sp)
/* 0314 */ addiu  $v0, $zero, 0x2
/* 0318 */ jr     $ra
/* 031C */ nop

dll_rodata
ro_0:
    .asciz " Loaded Cheap Galleon "
    .balign 4
    .asciz " Ended Simple Cheap Galleon "
    .balign 4
    .asciz " FLIP FLIP \n\n "
    .balign 4
    .word 0x00000000
    .word 0x00000000
