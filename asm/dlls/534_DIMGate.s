# DLL 534 (id 0x8145): DIMGate (objects: DIMGate)
# text 0x2A0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMGate_ctor
dll_dtor   DIMGate_dtor
dll_export DIMGate_setup  # 0
dll_export DIMGate_control  # 1
dll_export DIMGate_update  # 2
dll_export DIMGate_print  # 3
dll_export DIMGate_free  # 4
dll_export DIMGate_getModelFlags  # 5
dll_export DIMGate_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objSetAnim, 0x14
got_import vec3fDistance, 0x18
got_import D_8008C958, 0x1C
got_import objAdvanceAnim, 0x20
got_import objSetHitModelNo, 0x24
got_import objDrawModel, 0x28
dll_gp_relocs
    .word DIMGate_setup
    .word DIMGate_control
    .word DIMGate_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMGate_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMGate_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMGate_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lhu    $t9, 0xB0($a0)
/* 0030 */ addiu  $t6, $t6, %lo(DIMGate_emptySeqCallback)
/* 0034 */ sw     $t6, 0xBC($a0)
/* 0038 */ lb     $t7, 0x18($a1)
/* 003C */ ori    $t0, $t9, 0x6000
/* 0040 */ sh     $t0, 0xB0($a0)
/* 0044 */ sll    $t8, $t7, 8
/* 0048 */ sh     $t8, 0x0($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel DIMGate_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x28
/* 0064 */ sw     $s0, 0x14($sp)
/* 0068 */ or     $s0, $a0, $zero
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ sw     $v0, 0x20($sp)
/* 0084 */ lw     $t6, 0x68($v0)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ or     $a0, $v0, $zero
/* 0090 */ lw     $t7, 0x0($t6)
/* 0094 */ lw     $t9, 0x20($t7)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ beqz   $v0, .L1D0
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lh     $t8, 0xA0($s0)
/* 00AC */ addiu  $at, $zero, 0x2
/* 00B0 */ or     $a0, $s0, $zero
/* 00B4 */ beq    $t8, $at, .LD4
/* 00B8 */ nop
/* 00BC */ lw     $t9, GOT_objSetAnim($gp)
/* 00C0 */ addiu  $a1, $zero, 0x2
/* 00C4 */ addiu  $a2, $zero, 0x0
/* 00C8 */ jalr   $t9
/* 00CC */ or     $a3, $zero, $zero
/* 00D0 */ lw     $gp, 0x18($sp)
.LD4:
/* 00D4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 00D8 */ lw     $a1, 0x20($sp)
/* 00DC */ addiu  $a0, $s0, 0x18
/* 00E0 */ jalr   $t9
/* 00E4 */ addiu  $a1, $a1, 0x18
/* 00E8 */ lui    $at, 0x437A
/* 00EC */ mtc1   $at, $f2
/* 00F0 */ lui    $a1, 0x3BA3
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ c.lt.s $f0, $f2
/* 00FC */ ori    $a1, $a1, 0xD70A
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ bc1fl  .L12C
/* 0108 */ c.lt.s $f2, $f0
/* 010C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0110 */ lw     $a2, GOT_D_8008C958($gp)
/* 0114 */ or     $a3, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ lw     $a2, 0x0($a2)
/* 0120 */ b      .L158
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ c.lt.s $f2, $f0
.L12C:
/* 012C */ lui    $a1, 0xBBA3
/* 0130 */ ori    $a1, $a1, 0xD70A
/* 0134 */ or     $a0, $s0, $zero
/* 0138 */ bc1fl  .L15C
/* 013C */ lui    $at, 0x3F00
/* 0140 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0144 */ lw     $a2, GOT_D_8008C958($gp)
/* 0148 */ or     $a3, $zero, $zero
/* 014C */ jalr   $t9
/* 0150 */ lw     $a2, 0x0($a2)
/* 0154 */ lw     $gp, 0x18($sp)
.L158:
/* 0158 */ lui    $at, 0x3F00
.L15C:
/* 015C */ mtc1   $at, $f4
/* 0160 */ lwc1   $f6, 0x98($s0)
/* 0164 */ c.lt.s $f4, $f6
/* 0168 */ nop
/* 016C */ bc1fl  .L1A8
/* 0170 */ lw     $a1, 0x54($s0)
/* 0174 */ lw     $a1, 0x54($s0)
/* 0178 */ addiu  $at, $zero, 0x2
/* 017C */ lb     $t0, 0xA0($a1)
/* 0180 */ beql   $t0, $at, .L1D4
/* 0184 */ lw     $ra, 0x1C($sp)
/* 0188 */ lw     $t9, GOT_objSetHitModelNo($gp)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ addiu  $a2, $zero, 0x2
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ b      .L1D0
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lw     $a1, 0x54($s0)
.L1A8:
/* 01A8 */ addiu  $at, $zero, 0x1
/* 01AC */ lb     $t1, 0xA0($a1)
/* 01B0 */ beql   $t1, $at, .L1D4
/* 01B4 */ lw     $ra, 0x1C($sp)
/* 01B8 */ lw     $t9, GOT_objSetHitModelNo($gp)
/* 01BC */ or     $a0, $s0, $zero
/* 01C0 */ addiu  $a2, $zero, 0x1
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x18($sp)
.L1D0:
/* 01D0 */ lw     $ra, 0x1C($sp)
.L1D4:
/* 01D4 */ lw     $s0, 0x14($sp)
/* 01D8 */ addiu  $sp, $sp, 0x28
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 2
glabel DIMGate_update
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 3
glabel DIMGate_print
/* 01F0 */ lui    $gp, 0x0
/* 01F4 */ ori    $gp, $gp, 0x0
/* 01F8 */ nop
/* 01FC */ addiu  $sp, $sp, -0x28
/* 0200 */ sw     $ra, 0x24($sp)
/* 0204 */ sw     $gp, 0x20($sp)
/* 0208 */ lb     $t6, 0x3F($sp)
/* 020C */ lw     $t7, 0x38($sp)
/* 0210 */ lui    $at, 0x3F80
/* 0214 */ beql   $t6, $zero, .L238
/* 0218 */ lw     $ra, 0x24($sp)
/* 021C */ lw     $t9, GOT_objDrawModel($gp)
/* 0220 */ mtc1   $at, $f18
/* 0224 */ sw     $t7, 0x10($sp)
/* 0228 */ jalr   $t9
/* 022C */ swc1   $f18, 0x14($sp)
/* 0230 */ lw     $gp, 0x20($sp)
/* 0234 */ lw     $ra, 0x24($sp)
.L238:
/* 0238 */ addiu  $sp, $sp, 0x28
/* 023C */ jr     $ra
/* 0240 */ nop

# export 4
glabel DIMGate_free
/* 0244 */ sw     $a0, 0x0($sp)
/* 0248 */ sw     $a1, 0x4($sp)
/* 024C */ jr     $ra
/* 0250 */ nop

# export 5
glabel DIMGate_getModelFlags
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ or     $v0, $zero, $zero
/* 025C */ jr     $ra
/* 0260 */ nop

# export 6
glabel DIMGate_getStateSize
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ or     $v0, $zero, $zero
/* 0270 */ jr     $ra
/* 0274 */ nop

# same code as dll335_func_B48
glabel DIMGate_emptySeqCallback
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ sw     $a1, 0x4($sp)
/* 0280 */ sw     $a2, 0x8($sp)
/* 0284 */ sw     $a3, 0xC($sp)
/* 0288 */ or     $v0, $zero, $zero
/* 028C */ jr     $ra
/* 0290 */ nop
/* 0294 */ nop
/* 0298 */ nop
/* 029C */ nop
