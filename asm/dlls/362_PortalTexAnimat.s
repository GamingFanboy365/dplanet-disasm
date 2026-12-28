# DLL 362 (id 0x8099): PortalTexAnimat (objects: PortalTexAnimat)
# text 0x4F0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   PortalTexAnimat_ctor
dll_dtor   PortalTexAnimat_dtor
dll_export PortalTexAnimat_setup  # 0
dll_export PortalTexAnimat_control  # 1
dll_export PortalTexAnimat_update  # 2
dll_export PortalTexAnimat_print  # 3
dll_export PortalTexAnimat_free  # 4
dll_export PortalTexAnimat_getModelFlags  # 5
dll_export PortalTexAnimat_getStateSize  # 6
dll_header_end

dll_got
got_import trackFindBlock, 0x10
got_import trackGetBlockByIndex, 0x14
got_import blockCountVertices, 0x18
got_import bitTableGet, 0x1C
got_import objGetPlayer, 0x20
got_import vec3fDistance, 0x24
got_import objDrawModel, 0x28
got_import mmFree, 0x2C
dll_gp_relocs
    .word PortalTexAnimat_setup
    .word PortalTexAnimat_control
    .word PortalTexAnimat_print
    .word PortalTexAnimat_free
dll_data_relocs
dll_got_end

dll_text

glabel PortalTexAnimat_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel PortalTexAnimat_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel PortalTexAnimat_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ addiu  $t6, $zero, -0x1
/* 0030 */ lui    $at, 0x4F80
/* 0034 */ sb     $t6, 0x19($v0)
/* 0038 */ lhu    $t7, 0x22($a1)
/* 003C */ mtc1   $t7, $f4
/* 0040 */ bgez   $t7, .L54
/* 0044 */ cvt.s.w $f6, $f4
/* 0048 */ mtc1   $at, $f8
/* 004C */ nop
/* 0050 */ add.s  $f6, $f6, $f8
.L54:
/* 0054 */ swc1   $f6, 0x4($v0)
/* 0058 */ lbu    $t8, 0x6($a1)
/* 005C */ sll    $t9, $t8, 3
/* 0060 */ mtc1   $t9, $f10
/* 0064 */ nop
/* 0068 */ cvt.s.w $f16, $f10
/* 006C */ swc1   $f16, 0x8($v0)
/* 0070 */ jr     $ra
/* 0074 */ nop

# export 1
glabel PortalTexAnimat_control
/* 0078 */ lui    $gp, 0x0
/* 007C */ ori    $gp, $gp, 0x0
/* 0080 */ nop
/* 0084 */ addiu  $sp, $sp, -0x28
/* 0088 */ sw     $ra, 0x24($sp)
/* 008C */ sw     $gp, 0x20($sp)
/* 0090 */ sw     $s2, 0x1C($sp)
/* 0094 */ sw     $s1, 0x18($sp)
/* 0098 */ sw     $s0, 0x14($sp)
/* 009C */ lw     $t9, GOT_trackFindBlock($gp)
/* 00A0 */ lw     $s1, 0x4C($a0)
/* 00A4 */ lw     $s0, 0xB8($a0)
/* 00A8 */ lwc1   $f12, 0xC($a0)
/* 00AC */ lwc1   $f14, 0x10($a0)
/* 00B0 */ lw     $a2, 0x14($a0)
/* 00B4 */ jalr   $t9
/* 00B8 */ sw     $a0, 0x28($sp)
/* 00BC */ lw     $gp, 0x20($sp)
/* 00C0 */ or     $a0, $v0, $zero
/* 00C4 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x20($sp)
/* 00D4 */ bnez   $v0, .LE4
/* 00D8 */ or     $s2, $v0, $zero
/* 00DC */ b      .L2F8
/* 00E0 */ sb     $zero, 0x18($s0)
.LE4:
/* 00E4 */ lh     $t6, 0x30($v0)
/* 00E8 */ andi   $t7, $t6, 0x8
/* 00EC */ beql   $t7, $zero, .L2FC
/* 00F0 */ lw     $ra, 0x24($sp)
/* 00F4 */ lw     $t8, 0x0($s0)
/* 00F8 */ bnel   $t8, $zero, .L224
/* 00FC */ lb     $t1, 0x16($s0)
/* 0100 */ lb     $t9, 0x1E($s1)
/* 0104 */ sb     $t9, 0x16($s0)
/* 0108 */ andi   $a1, $t9, 0xFF
/* 010C */ lw     $t9, GOT_blockCountVertices($gp)
/* 0110 */ lw     $a0, 0x28($sp)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ bnez   $v0, .L12C
/* 0124 */ sw     $v0, 0x0($s0)
/* 0128 */ sb     $zero, 0x16($s0)
.L12C:
/* 012C */ lb     $t0, 0x16($s0)
/* 0130 */ beql   $t0, $zero, .L2FC
/* 0134 */ lw     $ra, 0x24($sp)
/* 0138 */ lhu    $t1, 0x22($s1)
/* 013C */ lui    $at, 0x4F80
/* 0140 */ addiu  $t5, $zero, 0x1
/* 0144 */ mtc1   $t1, $f4
/* 0148 */ bgez   $t1, .L15C
/* 014C */ cvt.s.w $f6, $f4
/* 0150 */ mtc1   $at, $f8
/* 0154 */ nop
/* 0158 */ add.s  $f6, $f6, $f8
.L15C:
/* 015C */ swc1   $f6, 0x4($s0)
/* 0160 */ lbu    $t2, 0x6($s1)
/* 0164 */ lui    $at, 0x4F80
/* 0168 */ sll    $t3, $t2, 3
/* 016C */ mtc1   $t3, $f10
/* 0170 */ nop
/* 0174 */ cvt.s.w $f16, $f10
/* 0178 */ swc1   $f16, 0x8($s0)
/* 017C */ lhu    $t4, 0x22($s1)
/* 0180 */ mtc1   $t4, $f18
/* 0184 */ bgez   $t4, .L198
/* 0188 */ cvt.s.w $f4, $f18
/* 018C */ mtc1   $at, $f8
/* 0190 */ nop
/* 0194 */ add.s  $f4, $f4, $f8
.L198:
/* 0198 */ swc1   $f4, 0xC($s0)
/* 019C */ lh     $a0, 0x18($s1)
/* 01A0 */ addiu  $at, $zero, -0x1
/* 01A4 */ bne    $a0, $at, .L1B4
/* 01A8 */ nop
/* 01AC */ b      .L1C8
/* 01B0 */ sb     $t5, 0x17($s0)
.L1B4:
/* 01B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ sb     $v0, 0x17($s0)
.L1C8:
/* 01C8 */ lw     $t9, GOT_text($gp)
/* 01CC */ lbu    $t6, 0x1C($s1)
/* 01D0 */ or     $a0, $s0, $zero
/* 01D4 */ addiu  $t9, $t9, %lo(PortalTexAnimat_apply)
/* 01D8 */ or     $a1, $s1, $zero
/* 01DC */ or     $a2, $s2, $zero
/* 01E0 */ jalr   $t9
/* 01E4 */ sh     $t6, 0x14($s0)
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lh     $t7, 0x30($s2)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ lw     $t9, GOT_text($gp)
/* 01F8 */ xori   $t8, $t7, 0x1
/* 01FC */ sh     $t8, 0x30($s2)
/* 0200 */ addiu  $t9, $t9, %lo(PortalTexAnimat_apply)
/* 0204 */ or     $a1, $s1, $zero
/* 0208 */ jalr   $t9
/* 020C */ or     $a2, $s2, $zero
/* 0210 */ lh     $t9, 0x30($s2)
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ xori   $t0, $t9, 0x1
/* 021C */ sh     $t0, 0x30($s2)
/* 0220 */ lb     $t1, 0x16($s0)
.L224:
/* 0224 */ beql   $t1, $zero, .L2FC
/* 0228 */ lw     $ra, 0x24($sp)
/* 022C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x20($sp)
/* 023C */ lw     $a0, 0x28($sp)
/* 0240 */ addiu  $a1, $v0, 0x18
/* 0244 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0248 */ addiu  $a0, $a0, 0x18
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lwc1   $f12, 0x4($s0)
/* 0258 */ mtc1   $zero, $f14
/* 025C */ lw     $gp, 0x20($sp)
/* 0260 */ sub.s  $f2, $f0, $f12
/* 0264 */ lui    $at, 0x4F80
/* 0268 */ c.lt.s $f2, $f14
/* 026C */ nop
/* 0270 */ bc1fl  .L280
/* 0274 */ lwc1   $f6, 0x8($s0)
/* 0278 */ mov.s  $f2, $f14
/* 027C */ lwc1   $f6, 0x8($s0)
.L280:
/* 0280 */ sub.s  $f10, $f6, $f12
/* 0284 */ div.s  $f0, $f2, $f10
/* 0288 */ c.lt.s $f0, $f14
/* 028C */ nop
/* 0290 */ bc1fl  .L2A0
/* 0294 */ lbu    $v0, 0x1D($s1)
/* 0298 */ mov.s  $f0, $f14
/* 029C */ lbu    $v0, 0x1D($s1)
.L2A0:
/* 02A0 */ mtc1   $v0, $f16
/* 02A4 */ bgez   $v0, .L2B8
/* 02A8 */ cvt.s.w $f18, $f16
/* 02AC */ mtc1   $at, $f8
/* 02B0 */ nop
/* 02B4 */ add.s  $f18, $f18, $f8
.L2B8:
/* 02B8 */ lbu    $t2, 0x1C($s1)
/* 02BC */ lw     $t9, GOT_text($gp)
/* 02C0 */ or     $a0, $s0, $zero
/* 02C4 */ subu   $t3, $t2, $v0
/* 02C8 */ mtc1   $t3, $f4
/* 02CC */ addiu  $t9, $t9, %lo(PortalTexAnimat_apply)
/* 02D0 */ or     $a1, $s1, $zero
/* 02D4 */ cvt.s.w $f6, $f4
/* 02D8 */ or     $a2, $s2, $zero
/* 02DC */ mul.s  $f10, $f6, $f0
/* 02E0 */ add.s  $f16, $f18, $f10
/* 02E4 */ trunc.w.s $f8, $f16
/* 02E8 */ mfc1   $t5, $f8
/* 02EC */ jalr   $t9
/* 02F0 */ sh     $t5, 0x14($s0)
/* 02F4 */ lw     $gp, 0x20($sp)
.L2F8:
/* 02F8 */ lw     $ra, 0x24($sp)
.L2FC:
/* 02FC */ lw     $s0, 0x14($sp)
/* 0300 */ lw     $s1, 0x18($sp)
/* 0304 */ lw     $s2, 0x1C($sp)
/* 0308 */ jr     $ra
/* 030C */ addiu  $sp, $sp, 0x28

# writes the opacity to all vertices of its shapes; hides them at 0
glabel PortalTexAnimat_apply
/* 0310 */ addiu  $sp, $sp, -0x8
/* 0314 */ sw     $s0, 0x4($sp)
/* 0318 */ or     $s0, $a1, $zero
/* 031C */ lh     $t6, 0x30($a2)
/* 0320 */ lh     $t4, 0x36($a2)
/* 0324 */ or     $v1, $zero, $zero
/* 0328 */ andi   $t7, $t6, 0x1
/* 032C */ sll    $t8, $t7, 2
/* 0330 */ addu   $t9, $a2, $t8
/* 0334 */ lw     $v0, 0x20($t9)
/* 0338 */ blez   $t4, .L408
/* 033C */ lw     $a3, 0xC($a2)
/* 0340 */ lui    $t2, 0xFFDF
/* 0344 */ ori    $t2, $t2, 0xFFFF
/* 0348 */ or     $a1, $a3, $zero
/* 034C */ addiu  $t3, $zero, -0x801
/* 0350 */ lui    $t1, 0x20
/* 0354 */ lb     $t5, 0x16($a0)
.L358:
/* 0358 */ lbu    $t6, 0x14($a1)
/* 035C */ bnel   $t5, $t6, .L3F4
/* 0360 */ lh     $t4, 0x36($a2)
/* 0364 */ lh     $a3, 0x4($a1)
/* 0368 */ lh     $t7, 0x1C($a1)
/* 036C */ sll    $t8, $a3, 4
/* 0370 */ slt    $at, $a3, $t7
/* 0374 */ beqz   $at, .L39C
/* 0378 */ addu   $t0, $v0, $t8
/* 037C */ lh     $t9, 0x14($a0)
.L380:
/* 0380 */ addiu  $a3, $a3, 0x1
/* 0384 */ addiu  $t0, $t0, 0x10
/* 0388 */ sb     $t9, -0x1($t0)
/* 038C */ lh     $t4, 0x1C($a1)
/* 0390 */ slt    $at, $a3, $t4
/* 0394 */ bnel   $at, $zero, .L380
/* 0398 */ lh     $t9, 0x14($a0)
.L39C:
/* 039C */ lh     $t5, 0x14($a0)
/* 03A0 */ bnel   $t5, $zero, .L3D4
/* 03A4 */ lw     $t5, 0x0($a1)
/* 03A8 */ lw     $t6, 0x0($a1)
/* 03AC */ or     $t7, $t6, $t1
/* 03B0 */ sw     $t7, 0x0($a1)
/* 03B4 */ lbu    $t8, 0x21($s0)
/* 03B8 */ ori    $t4, $t7, 0x800
/* 03BC */ beql   $t8, $zero, .L3F4
/* 03C0 */ lh     $t4, 0x36($a2)
/* 03C4 */ or     $t9, $t7, $zero
/* 03C8 */ b      .L3F0
/* 03CC */ sw     $t4, 0x0($a1)
/* 03D0 */ lw     $t5, 0x0($a1)
.L3D4:
/* 03D4 */ and    $t6, $t5, $t2
/* 03D8 */ sw     $t6, 0x0($a1)
/* 03DC */ lbu    $t7, 0x21($s0)
/* 03E0 */ beql   $t7, $zero, .L3F4
/* 03E4 */ lh     $t4, 0x36($a2)
/* 03E8 */ and    $t9, $t6, $t3
/* 03EC */ sw     $t9, 0x0($a1)
.L3F0:
/* 03F0 */ lh     $t4, 0x36($a2)
.L3F4:
/* 03F4 */ addiu  $v1, $v1, 0x1
/* 03F8 */ addiu  $a1, $a1, 0x18
/* 03FC */ slt    $at, $v1, $t4
/* 0400 */ bnel   $at, $zero, .L358
/* 0404 */ lb     $t5, 0x16($a0)
.L408:
/* 0408 */ lw     $s0, 0x4($sp)
/* 040C */ jr     $ra
/* 0410 */ addiu  $sp, $sp, 0x8

# export 2
glabel PortalTexAnimat_update
/* 0414 */ sw     $a0, 0x0($sp)
/* 0418 */ jr     $ra
/* 041C */ nop

# export 3
glabel PortalTexAnimat_print
/* 0420 */ lui    $gp, 0x0
/* 0424 */ ori    $gp, $gp, 0x0
/* 0428 */ nop
/* 042C */ addiu  $sp, $sp, -0x28
/* 0430 */ sw     $ra, 0x24($sp)
/* 0434 */ sw     $gp, 0x20($sp)
/* 0438 */ lb     $t6, 0x3F($sp)
/* 043C */ lw     $t7, 0x38($sp)
/* 0440 */ lui    $at, 0x3F80
/* 0444 */ beql   $t6, $zero, .L468
/* 0448 */ lw     $ra, 0x24($sp)
/* 044C */ lw     $t9, GOT_objDrawModel($gp)
/* 0450 */ mtc1   $at, $f18
/* 0454 */ sw     $t7, 0x10($sp)
/* 0458 */ jalr   $t9
/* 045C */ swc1   $f18, 0x14($sp)
/* 0460 */ lw     $gp, 0x20($sp)
/* 0464 */ lw     $ra, 0x24($sp)
.L468:
/* 0468 */ addiu  $sp, $sp, 0x28
/* 046C */ jr     $ra
/* 0470 */ nop

# export 4
glabel PortalTexAnimat_free
/* 0474 */ lui    $gp, 0x0
/* 0478 */ ori    $gp, $gp, 0x0
/* 047C */ nop
/* 0480 */ addiu  $sp, $sp, -0x20
/* 0484 */ sw     $ra, 0x1C($sp)
/* 0488 */ sw     $gp, 0x18($sp)
/* 048C */ sw     $a1, 0x24($sp)
/* 0490 */ lw     $v0, 0xB8($a0)
/* 0494 */ lw     $a1, 0x10($v0)
/* 0498 */ beql   $a1, $zero, .L4B8
/* 049C */ lw     $ra, 0x1C($sp)
/* 04A0 */ lw     $t9, GOT_mmFree($gp)
/* 04A4 */ or     $a0, $a1, $zero
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x18($sp)
/* 04B4 */ lw     $ra, 0x1C($sp)
.L4B8:
/* 04B8 */ addiu  $sp, $sp, 0x20
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 5
glabel PortalTexAnimat_getModelFlags
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ or     $v0, $zero, $zero
/* 04CC */ jr     $ra
/* 04D0 */ nop

# export 6
glabel PortalTexAnimat_getStateSize
/* 04D4 */ sw     $a0, 0x0($sp)
/* 04D8 */ sw     $a1, 0x4($sp)
/* 04DC */ addiu  $v0, $zero, 0x1C
/* 04E0 */ jr     $ra
/* 04E4 */ nop
/* 04E8 */ nop
/* 04EC */ nop

dll_rodata
ro_0:
    .asciz "%d:%d,%d %d:%d\n"
    .balign 4
