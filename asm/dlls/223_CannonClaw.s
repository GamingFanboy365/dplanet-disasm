# DLL 223 (id 0x800E): CannonClaw (objects: CannonClaw)
# text 0x2A0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CannonClaw_ctor
dll_dtor   CannonClaw_dtor
dll_export CannonClaw_setup  # 0
dll_export CannonClaw_control  # 1
dll_export CannonClaw_update  # 2
dll_export CannonClaw_print  # 3
dll_export CannonClaw_free  # 4
dll_export CannonClaw_getModelFlags  # 5
dll_export CannonClaw_getStateSize  # 6
dll_header_end

dll_got
got_import func_8002394C, 0x10
got_import objSetAnim, 0x14
got_import D_8008C958, 0x18
got_import objAdvanceAnim, 0x1C
got_import objGetHit, 0x20
got_import bitTableSet, 0x24
got_import bitTableGet, 0x28
got_import func_800267A4, 0x2C
got_import objDrawModel, 0x30
dll_gp_relocs
    .word CannonClaw_setup
    .word CannonClaw_control
    .word CannonClaw_remove
    .word CannonClaw_print
dll_data_relocs
dll_got_end

dll_text

glabel CannonClaw_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CannonClaw_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CannonClaw_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ addiu  $t6, $zero, -0x8000
/* 002C */ sh     $t6, 0x0($a0)
/* 0030 */ lui    $at, 0x4000
/* 0034 */ mtc1   $at, $f6
/* 0038 */ lwc1   $f4, 0xC($a1)
/* 003C */ add.s  $f8, $f4, $f6
/* 0040 */ swc1   $f8, 0x10($a0)
/* 0044 */ jr     $ra
/* 0048 */ nop

# export 1
glabel CannonClaw_control
/* 004C */ lui    $gp, 0x0
/* 0050 */ ori    $gp, $gp, 0x0
/* 0054 */ nop
/* 0058 */ addiu  $sp, $sp, -0x28
/* 005C */ sw     $s0, 0x14($sp)
/* 0060 */ or     $s0, $a0, $zero
/* 0064 */ sw     $ra, 0x1C($sp)
/* 0068 */ sw     $gp, 0x18($sp)
/* 006C */ lw     $t9, GOT_func_8002394C($gp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ sw     $v0, 0x20($sp)
/* 007C */ lw     $t6, 0xDC($s0)
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ bnel   $t6, $zero, .L1A4
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ lh     $t7, 0xA0($s0)
/* 0090 */ addiu  $at, $zero, 0x208
/* 0094 */ or     $a0, $s0, $zero
/* 0098 */ beq    $t7, $at, .LB8
/* 009C */ nop
/* 00A0 */ lw     $t9, GOT_objSetAnim($gp)
/* 00A4 */ addiu  $a1, $zero, 0x208
/* 00A8 */ addiu  $a2, $zero, 0x0
/* 00AC */ jalr   $t9
/* 00B0 */ or     $a3, $zero, $zero
/* 00B4 */ lw     $gp, 0x18($sp)
.LB8:
/* 00B8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 00BC */ lw     $a2, GOT_D_8008C958($gp)
/* 00C0 */ lui    $a1, 0x3BA3
/* 00C4 */ ori    $a1, $a1, 0xD70A
/* 00C8 */ or     $a0, $s0, $zero
/* 00CC */ or     $a3, $zero, $zero
/* 00D0 */ jalr   $t9
/* 00D4 */ lw     $a2, 0x0($a2)
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ or     $a0, $s0, $zero
/* 00E0 */ or     $a1, $zero, $zero
/* 00E4 */ lw     $t9, GOT_objGetHit($gp)
/* 00E8 */ or     $a2, $zero, $zero
/* 00EC */ or     $a3, $zero, $zero
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ beqz   $v0, .L164
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $v0, 0x30($s0)
/* 0104 */ beqz   $v0, .L148
/* 0108 */ nop
/* 010C */ lw     $t9, GOT_bitTableSet($gp)
/* 0110 */ lw     $v1, 0x4C($v0)
/* 0114 */ addiu  $a1, $zero, 0x1
/* 0118 */ jalr   $t9
/* 011C */ lh     $a0, 0x1A($v1)
/* 0120 */ lw     $a0, 0x20($sp)
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ or     $a1, $zero, $zero
/* 012C */ lw     $t9, 0x68($a0)
/* 0130 */ or     $a2, $zero, $zero
/* 0134 */ lw     $t0, 0x0($t9)
/* 0138 */ lw     $t9, 0x58($t0)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x18($sp)
.L148:
/* 0148 */ lw     $t9, GOT_text($gp)
/* 014C */ or     $a0, $s0, $zero
/* 0150 */ addiu  $t9, $t9, %lo(CannonClaw_remove)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ b      .L1A0
/* 0160 */ lw     $gp, 0x18($sp)
.L164:
/* 0164 */ lw     $v0, 0x30($s0)
/* 0168 */ beql   $v0, $zero, .L1A4
/* 016C */ lw     $ra, 0x1C($sp)
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ lw     $v1, 0x4C($v0)
/* 0178 */ jalr   $t9
/* 017C */ lh     $a0, 0x1A($v1)
/* 0180 */ beqz   $v0, .L1A0
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lw     $t9, GOT_text($gp)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ addiu  $t9, $t9, %lo(CannonClaw_remove)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x18($sp)
.L1A0:
/* 01A0 */ lw     $ra, 0x1C($sp)
.L1A4:
/* 01A4 */ lw     $s0, 0x14($sp)
/* 01A8 */ addiu  $sp, $sp, 0x28
/* 01AC */ jr     $ra
/* 01B0 */ nop

# sets 0xDC, switches the target flag and the hits off; print then draws nothing
glabel CannonClaw_remove
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x20
/* 01C4 */ sw     $ra, 0x1C($sp)
/* 01C8 */ sw     $gp, 0x18($sp)
/* 01CC */ lbu    $t7, 0xAF($a0)
/* 01D0 */ addiu  $t6, $zero, 0x1
/* 01D4 */ sw     $t6, 0xDC($a0)
/* 01D8 */ ori    $t8, $t7, 0x8
/* 01DC */ sb     $t8, 0xAF($a0)
/* 01E0 */ lw     $t9, GOT_func_800267A4($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ lw     $ra, 0x1C($sp)
/* 01F4 */ addiu  $sp, $sp, 0x20
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 2
glabel CannonClaw_update
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 3
glabel CannonClaw_print
/* 020C */ lui    $gp, 0x0
/* 0210 */ ori    $gp, $gp, 0x0
/* 0214 */ nop
/* 0218 */ addiu  $sp, $sp, -0x28
/* 021C */ sw     $ra, 0x24($sp)
/* 0220 */ sw     $gp, 0x20($sp)
/* 0224 */ lb     $t6, 0x3F($sp)
/* 0228 */ beql   $t6, $zero, .L260
/* 022C */ lw     $ra, 0x24($sp)
/* 0230 */ lw     $t7, 0xDC($a0)
/* 0234 */ lw     $t8, 0x38($sp)
/* 0238 */ lui    $at, 0x3F80
/* 023C */ bnel   $t7, $zero, .L260
/* 0240 */ lw     $ra, 0x24($sp)
/* 0244 */ lw     $t9, GOT_objDrawModel($gp)
/* 0248 */ mtc1   $at, $f18
/* 024C */ sw     $t8, 0x10($sp)
/* 0250 */ jalr   $t9
/* 0254 */ swc1   $f18, 0x14($sp)
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ lw     $ra, 0x24($sp)
.L260:
/* 0260 */ addiu  $sp, $sp, 0x28
/* 0264 */ jr     $ra
/* 0268 */ nop

# export 4
glabel CannonClaw_free
/* 026C */ sw     $a0, 0x0($sp)
/* 0270 */ sw     $a1, 0x4($sp)
/* 0274 */ jr     $ra
/* 0278 */ nop

# export 5
glabel CannonClaw_getModelFlags
/* 027C */ sw     $a0, 0x0($sp)
/* 0280 */ or     $v0, $zero, $zero
/* 0284 */ jr     $ra
/* 0288 */ nop

# export 6
glabel CannonClaw_getStateSize
/* 028C */ sw     $a0, 0x0($sp)
/* 0290 */ sw     $a1, 0x4($sp)
/* 0294 */ or     $v0, $zero, $zero
/* 0298 */ jr     $ra
/* 029C */ nop
