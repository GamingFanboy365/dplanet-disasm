# DLL 1 (id 0x1): hud (qInfoShow debug strings; loaded with 15 exports by gameInit)
# text 0x7600, rodata 0x80, data 0xA50, bss 0xCA0
.include "dll.inc"

dll_header 24, 1, 1
dll_ctor   hud_ctor
dll_dtor   hud_dtor
dll_export hudUpdateMenus  # 0
dll_export hudControl  # 1
dll_export hudDraw  # 2
dll_export hudResetMenu  # 3
dll_export hudResetStatus  # 4
dll_export hudFindTargets  # 5
dll_export hudIsItemChosen  # 6
dll_export hudWasItemUsed  # 7
dll_export hudWasOneOfUsed  # 8
dll_export hudGetOpenPage  # 9
dll_export hudGetParentItem  # 10
dll_export hudSetFlag88  # 11
dll_export hudForceInfoText  # 12
dll_export hudShowMessage  # 13
dll_export hudHideMessage  # 14
dll_export hudBlockButtons  # 15
dll_export hudForceButtons  # 16
dll_export hudShowItemIcon  # 17
dll_export hudShowTextureIcon  # 18
dll_export hudSetInstrumentsMode  # 19
dll_export hudBarCreate  # 20
dll_export hudBarSetValue  # 21
dll_export hudBarFree  # 22
dll_export hudBarFadeOut  # 23
dll_header_end

dll_got
got_import texLoad, 0x10
got_import texFreeTexture, 0x14
got_import objGetPlayer, 0x18
got_import objGetSidekick, 0x1C
got_import joyGetPressed, 0x20
got_import joyGetButtons, 0x24
got_import joyMaskButtons, 0x28
got_import gDLL_camcontrol, 0x2C
got_import gDLL_amsfx, 0x30
got_import mmFree, 0x34
got_import texAnimate, 0x38
got_import texDrawRectWhole, 0x3C
got_import viGetSize, 0x40
got_import camSetScissor, 0x44
got_import camSetActive, 0x48
got_import camGetActive, 0x4C
got_import objGetList, 0x50
got_import objGetWorldPosition, 0x54
got_import arctan2f, 0x58
got_import gDLL_gametext, 0x5C
got_import D_8008C950, 0x60
got_import dlSetCombine, 0x64
got_import dlSetOtherMode, 0x68
got_import dlSetGeometryMode, 0x6C
got_import dlSetPrimColour, 0x70
got_import D_80092A90, 0x74
got_import fontSetWindowCoords, 0x78
got_import fontSetWindowFont, 0x7C
got_import fontSetWindowBoxColour, 0x80
got_import fontClearWindow, 0x84
got_import fontSetWindowTextColour, 0x88
got_import fontAddText, 0x8C
got_import fontDrawWindow, 0x90
got_import objSendMessage, 0x94
got_import trackIsHighRes, 0x98
got_import texDrawRects, 0x9C
got_import bitTableGet, 0xA0
got_import texResetState, 0xA4
got_import camGetBarHeight, 0xA8
got_import D_8008C958, 0xAC
got_import texDrawRectsScaled, 0xB0
got_import mathRnd, 0xB4
got_import sprintf, 0xB8
got_import bzero, 0xBC
got_import mmAlloc, 0xC0
got_func   hudBarFree, 0xC4
dll_gp_relocs
    .word hud_ctor
    .word hud_dtor
    .word hudBlockButtons
    .word hudSetInstrumentsMode
    .word hudUpdateMenus
    .word hudControl
    .word hudDraw
    .word hudIsItemChosen
    .word hudWasItemUsed
    .word hudWasOneOfUsed
    .word hudGetOpenPage
    .word hudGetParentItem
    .word hudFindTargets
    .word hudResetMenu
    .word hudResetStatus
    .word hudForceInfoText
    .word hudShowMessage
    .word hudHideMessage
    .word hudUpdateMessage
    .word hudDrawMessage
    .word hudUpdateItemMenu
    .word hudGetSpellIcon
    .word hudDrawActionIcons
    .word hudBuildItemList
    .word hudCountItems
    .word hudCopyItemInfo
    .word hudLoadTextureFrame
    .word hudMenuIsOpen
    .word hudMenuIsClosed
    .word hudCloseMenu
    .word hudOpenMenu
    .word hudAnimateMenu
    .word hudDrawItemMenu
    .word hudSetMenuScissor
    .word hudResetScissor
    .word hudInfoIsClosed
    .word hudCloseInfo
    .word hudOpenInfo
    .word hudAnimateInfo
    .word hudDrawInfo
    .word hudUpdateStatus
    .word hudDrawStatus
    .word hudForceButtons
    .word hudClearPickupIcon
    .word hudShowItemIcon
    .word hudShowTextureIcon
    .word hudDrawPickupIcon
    .word hudSetFlag88
    .word hudBarCreate
    .word hudBarSetValue
    .word hudBarDraw
    .word hudBarFree
    .word hudBarFadeOut
dll_data_relocs
    .word data_8F0
    .word data_900
    .word data_910
    .word data_920
    .word data_930
    .word data_940
    .word data_950
    .word data_960
    .word data_970
    .word data_980
    .word data_990
    .word data_9A0
    .word data_9B0
dll_got_end

dll_text

glabel hud_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x30
/* 0010 */ sw     $ra, 0x2C($sp)
/* 0014 */ sw     $gp, 0x28($sp)
/* 0018 */ sw     $s3, 0x24($sp)
/* 001C */ sw     $s2, 0x20($sp)
/* 0020 */ sw     $s1, 0x1C($sp)
/* 0024 */ sw     $s0, 0x18($sp)
/* 0028 */ sw     $a0, 0x30($sp)
/* 002C */ addiu  $v0, $zero, -0x1
/* 0030 */ lw     $at, GOT_bss($gp)
/* 0034 */ lw     $s1, GOT_data($gp)
/* 0038 */ lw     $s2, GOT_bss($gp)
/* 003C */ sb     $v0, %lo(bss_C78)($at)
/* 0040 */ lw     $at, GOT_bss($gp)
/* 0044 */ lw     $s0, GOT_bss($gp)
/* 0048 */ lw     $s3, GOT_bss($gp)
/* 004C */ sh     $v0, %lo(bss_C7A)($at)
/* 0050 */ lw     $at, GOT_bss($gp)
/* 0054 */ addiu  $s1, $s1, %lo(data_9D8)
/* 0058 */ addiu  $s2, $s2, %lo(bss_5C8)
/* 005C */ sh     $v0, %lo(bss_C38)($at)
/* 0060 */ lw     $at, GOT_bss($gp)
/* 0064 */ addiu  $s0, $s0, %lo(bss_6B8)
/* 0068 */ addiu  $s3, $s3, %lo(bss_C28)
/* 006C */ sb     $zero, %lo(bss_C3C)($at)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ sb     $v0, %lo(bss_C3D)($at)
/* 0078 */ lw     $at, GOT_bss($gp)
/* 007C */ sh     $v0, %lo(bss_5A4)($at)
/* 0080 */ lw     $at, GOT_bss($gp)
/* 0084 */ sh     $v0, %lo(bss_5B0)($at)
.L88:
/* 0088 */ lw     $t9, GOT_texLoad($gp)
/* 008C */ lh     $a0, 0x0($s1)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x28($sp)
/* 009C */ sw     $v0, 0x0($s2)
/* 00A0 */ lh     $a0, 0x0($s1)
/* 00A4 */ lw     $t9, GOT_texLoad($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ addiu  $s0, $s0, 0x18
/* 00B4 */ addiu  $s1, $s1, 0x2
/* 00B8 */ addiu  $s2, $s2, 0x4
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ sw     $v0, -0x18($s0)
/* 00C4 */ sw     $zero, -0x14($s0)
/* 00C8 */ sh     $zero, -0x10($s0)
/* 00CC */ sh     $zero, -0xE($s0)
/* 00D0 */ bne    $s0, $s3, .L88
/* 00D4 */ sw     $zero, -0xC($s0)
/* 00D8 */ lw     $t9, GOT_texLoad($gp)
/* 00DC */ addiu  $a0, $zero, 0x500
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ addiu  $s0, $zero, 0x28
/* 00F0 */ lui    $t7, 0x8
/* 00F4 */ lw     $v1, GOT_bss($gp)
/* 00F8 */ lw     $at, GOT_bss($gp)
/* 00FC */ addiu  $a0, $zero, 0x3A7
/* 0100 */ addiu  $v1, $v1, %lo(bss_C34)
/* 0104 */ sw     $v0, 0x0($v1)
/* 0108 */ sh     $s0, 0xE($v0)
/* 010C */ lw     $t9, GOT_texLoad($gp)
/* 0110 */ sw     $t7, %lo(bss_5B8)($at)
/* 0114 */ lw     $at, GOT_bss($gp)
/* 0118 */ jalr   $t9
/* 011C */ sw     $zero, %lo(bss_5C0)($at)
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $a0, $zero, 0x274
/* 0128 */ lw     $t9, GOT_texLoad($gp)
/* 012C */ lw     $at, GOT_bss($gp)
/* 0130 */ jalr   $t9
/* 0134 */ sw     $v0, %lo(bss_6B0)($at)
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ lw     $v1, GOT_bss($gp)
/* 0140 */ lw     $t9, GOT_text($gp)
/* 0144 */ lw     $a0, GOT_bss($gp)
/* 0148 */ addiu  $v1, $v1, %lo(bss_5A0)
/* 014C */ sw     $v0, 0x0($v1)
/* 0150 */ addiu  $t9, $t9, %lo(hudClearPickupIcon)
/* 0154 */ sh     $s0, 0xE($v0)
/* 0158 */ jalr   $t9
/* 015C */ addiu  $a0, $a0, %lo(bss_C88)
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ lw     $ra, 0x2C($sp)
/* 0168 */ lw     $s0, 0x18($sp)
/* 016C */ lw     $s1, 0x1C($sp)
/* 0170 */ lw     $s2, 0x20($sp)
/* 0174 */ lw     $s3, 0x24($sp)
/* 0178 */ jr     $ra
/* 017C */ addiu  $sp, $sp, 0x30

glabel hud_dtor
/* 0180 */ lui    $gp, 0x0
/* 0184 */ ori    $gp, $gp, 0x0
/* 0188 */ nop
/* 018C */ addiu  $sp, $sp, -0x28
/* 0190 */ sw     $ra, 0x24($sp)
/* 0194 */ sw     $gp, 0x20($sp)
/* 0198 */ sw     $s1, 0x1C($sp)
/* 019C */ sw     $s0, 0x18($sp)
/* 01A0 */ sw     $a0, 0x28($sp)
/* 01A4 */ lw     $s0, GOT_bss($gp)
/* 01A8 */ lw     $s1, GOT_bss($gp)
/* 01AC */ addiu  $s0, $s0, %lo(bss_5C8)
/* 01B0 */ addiu  $s1, $s1, %lo(bss_6B0)
/* 01B4 */ lw     $a0, 0x0($s0)
.L1B8:
/* 01B8 */ beql   $a0, $zero, .L1D4
/* 01BC */ addiu  $s0, $s0, 0x4
/* 01C0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ addiu  $s0, $s0, 0x4
.L1D4:
/* 01D4 */ bnel   $s0, $s1, .L1B8
/* 01D8 */ lw     $a0, 0x0($s0)
/* 01DC */ lw     $t9, GOT_texFreeTexture($gp)
/* 01E0 */ lw     $a0, GOT_bss($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ lw     $a0, %lo(bss_6B0)($a0)
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 01F4 */ lw     $a0, GOT_bss($gp)
/* 01F8 */ jalr   $t9
/* 01FC */ lw     $a0, %lo(bss_C34)($a0)
/* 0200 */ lw     $gp, 0x20($sp)
/* 0204 */ lw     $a0, GOT_bss($gp)
/* 0208 */ lw     $a0, %lo(bss_598)($a0)
/* 020C */ beqz   $a0, .L224
/* 0210 */ nop
/* 0214 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x20($sp)
.L224:
/* 0224 */ lw     $a0, GOT_bss($gp)
/* 0228 */ lw     $a0, %lo(bss_59C)($a0)
/* 022C */ beqz   $a0, .L244
/* 0230 */ nop
/* 0234 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x20($sp)
.L244:
/* 0244 */ lw     $a0, GOT_bss($gp)
/* 0248 */ lw     $a0, %lo(bss_5A8)($a0)
/* 024C */ beqz   $a0, .L264
/* 0250 */ nop
/* 0254 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x20($sp)
.L264:
/* 0264 */ lw     $a0, GOT_bss($gp)
/* 0268 */ lw     $a0, %lo(bss_5AC)($a0)
/* 026C */ beqz   $a0, .L284
/* 0270 */ nop
/* 0274 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x20($sp)
.L284:
/* 0284 */ lw     $a0, GOT_bss($gp)
/* 0288 */ lw     $a0, %lo(bss_5A0)($a0)
/* 028C */ beql   $a0, $zero, .L2A8
/* 0290 */ lw     $ra, 0x24($sp)
/* 0294 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x20($sp)
/* 02A4 */ lw     $ra, 0x24($sp)
.L2A8:
/* 02A8 */ lw     $s0, 0x18($sp)
/* 02AC */ lw     $s1, 0x1C($sp)
/* 02B0 */ jr     $ra
/* 02B4 */ addiu  $sp, $sp, 0x28

# Mask of buttons that the HUD takes away from the game.
# export 15
glabel hudBlockButtons
/* 02B8 */ lui    $gp, 0x0
/* 02BC */ ori    $gp, $gp, 0x0
/* 02C0 */ nop
/* 02C4 */ sw     $a0, 0x0($sp)
/* 02C8 */ andi   $t6, $a0, 0xFFFF
/* 02CC */ or     $a0, $t6, $zero
/* 02D0 */ lw     $at, GOT_data($gp)
/* 02D4 */ sb     $a0, %lo(data_74)($at)
/* 02D8 */ jr     $ra
/* 02DC */ nop

# Setting INSTRUMENTS of the options menu.
# export 19
glabel hudSetInstrumentsMode
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ sw     $a0, 0x0($sp)
/* 02F0 */ andi   $t6, $a0, 0xFF
/* 02F4 */ or     $a0, $t6, $zero
/* 02F8 */ lw     $at, GOT_data($gp)
/* 02FC */ sb     $a0, %lo(data_80)($at)
/* 0300 */ jr     $ra
/* 0304 */ nop

# Runs the C button menu and the message box.
# export 0
glabel hudUpdateMenus
/* 0308 */ lui    $gp, 0x0
/* 030C */ ori    $gp, $gp, 0x0
/* 0310 */ nop
/* 0314 */ addiu  $sp, $sp, -0x20
/* 0318 */ sw     $ra, 0x1C($sp)
/* 031C */ sw     $gp, 0x18($sp)
/* 0320 */ lw     $t9, GOT_text($gp)
/* 0324 */ addiu  $t9, $t9, %lo(hudUpdateItemMenu)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x18($sp)
/* 0334 */ lw     $t9, GOT_text($gp)
/* 0338 */ addiu  $t9, $t9, %lo(hudUpdateMessage)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x18($sp)
/* 0348 */ or     $v0, $zero, $zero
/* 034C */ lw     $ra, 0x1C($sp)
/* 0350 */ addiu  $sp, $sp, 0x20
/* 0354 */ jr     $ra
/* 0358 */ nop

# Reads the pad, opens and closes the C button menu and the info box, updates the status values.
# export 1
glabel hudControl
/* 035C */ lui    $gp, 0x0
/* 0360 */ ori    $gp, $gp, 0x0
/* 0364 */ nop
/* 0368 */ addiu  $sp, $sp, -0x40
/* 036C */ sw     $ra, 0x2C($sp)
/* 0370 */ sw     $gp, 0x28($sp)
/* 0374 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ sw     $v0, 0x3C($sp)
/* 0388 */ lw     $t9, GOT_objGetSidekick($gp)
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $t6, 0x3C($sp)
/* 0398 */ lw     $gp, 0x28($sp)
/* 039C */ sw     $v0, 0x38($sp)
/* 03A0 */ beql   $t6, $zero, .LBAC
/* 03A4 */ lw     $ra, 0x2C($sp)
/* 03A8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 03AC */ or     $a0, $zero, $zero
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x28($sp)
/* 03BC */ or     $a0, $zero, $zero
/* 03C0 */ lw     $t9, GOT_joyGetButtons($gp)
/* 03C4 */ lw     $at, GOT_bss($gp)
/* 03C8 */ jalr   $t9
/* 03CC */ sw     $v0, %lo(bss_C50)($at)
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ lw     $t0, 0x3C($sp)
/* 03D8 */ lw     $at, GOT_bss($gp)
/* 03DC */ sw     $v0, %lo(bss_C58)($at)
/* 03E0 */ lhu    $t7, 0xB0($t0)
/* 03E4 */ andi   $t8, $t7, 0x1000
/* 03E8 */ beqz   $t8, .L43C
/* 03EC */ nop
/* 03F0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 03F4 */ or     $a0, $zero, $zero
/* 03F8 */ addiu  $a1, $zero, 0x7
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x28($sp)
/* 0408 */ addiu  $v0, $zero, -0x18
/* 040C */ lw     $t0, 0x3C($sp)
/* 0410 */ lw     $a2, GOT_bss($gp)
/* 0414 */ lw     $t3, GOT_bss($gp)
/* 0418 */ lw     $at, GOT_bss($gp)
/* 041C */ addiu  $a2, $a2, %lo(bss_C50)
/* 0420 */ lw     $t9, 0x0($a2)
/* 0424 */ and    $t2, $t9, $v0
/* 0428 */ sw     $t2, 0x0($a2)
/* 042C */ lw     $t3, %lo(bss_C58)($t3)
/* 0430 */ and    $t4, $t3, $v0
/* 0434 */ b      .L49C
/* 0438 */ sw     $t4, %lo(bss_C58)($at)
.L43C:
/* 043C */ lw     $v0, GOT_data($gp)
/* 0440 */ lb     $v0, %lo(data_74)($v0)
/* 0444 */ beqz   $v0, .L49C
/* 0448 */ nop
/* 044C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0450 */ or     $a0, $zero, $zero
/* 0454 */ andi   $a1, $v0, 0xFFFF
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lw     $gp, 0x28($sp)
/* 0464 */ lw     $t0, 0x3C($sp)
/* 0468 */ lw     $v0, GOT_data($gp)
/* 046C */ lw     $t5, GOT_bss($gp)
/* 0470 */ lw     $at, GOT_bss($gp)
/* 0474 */ lb     $v0, %lo(data_74)($v0)
/* 0478 */ lw     $t5, %lo(bss_C50)($t5)
/* 047C */ lw     $t7, GOT_bss($gp)
/* 0480 */ not    $v0, $v0
/* 0484 */ and    $t6, $t5, $v0
/* 0488 */ lw     $t7, %lo(bss_C58)($t7)
/* 048C */ sw     $t6, %lo(bss_C50)($at)
/* 0490 */ lw     $at, GOT_bss($gp)
/* 0494 */ and    $t8, $t7, $v0
/* 0498 */ sw     $t8, %lo(bss_C58)($at)
.L49C:
/* 049C */ lw     $t9, GOT_bss($gp)
/* 04A0 */ lw     $a2, GOT_bss($gp)
/* 04A4 */ lb     $t9, %lo(bss_C48)($t9)
/* 04A8 */ addiu  $a2, $a2, %lo(bss_C50)
/* 04AC */ beqz   $t9, .L4C4
/* 04B0 */ nop
/* 04B4 */ lw     $t2, GOT_bss($gp)
/* 04B8 */ lw     $t2, %lo(bss_C54)($t2)
/* 04BC */ b      .L504
/* 04C0 */ sw     $t2, 0x0($a2)
.L4C4:
/* 04C4 */ lw     $t4, GOT_bss($gp)
/* 04C8 */ lw     $t3, 0x0($a2)
/* 04CC */ lw     $t4, %lo(bss_C54)($t4)
/* 04D0 */ or     $t5, $t3, $t4
/* 04D4 */ sw     $t5, 0x0($a2)
/* 04D8 */ lhu    $t6, 0xB0($t0)
/* 04DC */ andi   $t7, $t6, 0x1000
/* 04E0 */ bnel   $t7, $zero, .L4FC
/* 04E4 */ lw     $t9, 0x0($a2)
/* 04E8 */ lw     $t8, GOT_data($gp)
/* 04EC */ lb     $t8, %lo(data_74)($t8)
/* 04F0 */ beql   $t8, $zero, .L508
/* 04F4 */ lw     $v1, 0x0($a2)
/* 04F8 */ lw     $t9, 0x0($a2)
.L4FC:
/* 04FC */ ori    $t2, $t9, 0x4000
/* 0500 */ sw     $t2, 0x0($a2)
.L504:
/* 0504 */ lw     $v1, 0x0($a2)
.L508:
/* 0508 */ andi   $t3, $v1, 0x4
/* 050C */ beqz   $t3, .L5C0
/* 0510 */ nop
/* 0514 */ lw     $v0, 0x38($sp)
/* 0518 */ beqz   $v0, .L5C0
/* 051C */ nop
/* 0520 */ lw     $t1, GOT_data($gp)
/* 0524 */ addiu  $at, $zero, 0x2
/* 0528 */ addiu  $a1, $zero, 0x1
/* 052C */ addiu  $t1, $t1, %lo(data_9D0)
/* 0530 */ lb     $t4, 0x0($t1)
/* 0534 */ beq    $t4, $at, .L5C0
/* 0538 */ nop
/* 053C */ lh     $t5, 0x46($v0)
/* 0540 */ addiu  $at, $zero, 0x25
/* 0544 */ addiu  $v1, $zero, 0x7
/* 0548 */ bne    $t5, $at, .L558
/* 054C */ nop
/* 0550 */ b      .L558
/* 0554 */ addiu  $v1, $zero, 0x8
.L558:
/* 0558 */ lw     $t7, GOT_data($gp)
/* 055C */ lw     $t9, GOT_text($gp)
/* 0560 */ sll    $t6, $v1, 4
/* 0564 */ addiu  $t7, $t7, %lo(data_8F0)
/* 0568 */ addu   $t8, $t6, $t7
/* 056C */ lw     $a0, 0x0($t8)
/* 0570 */ addiu  $t9, $t9, %lo(hudCountItems)
/* 0574 */ jalr   $t9
/* 0578 */ sb     $v1, 0x30($sp)
/* 057C */ lw     $gp, 0x28($sp)
/* 0580 */ beqz   $v0, .L5B8
/* 0584 */ lb     $v1, 0x30($sp)
/* 0588 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 058C */ or     $a0, $zero, $zero
/* 0590 */ addiu  $a1, $zero, 0x4
/* 0594 */ jalr   $t9
/* 0598 */ sb     $v1, 0x30($sp)
/* 059C */ lw     $gp, 0x28($sp)
/* 05A0 */ addiu  $t9, $zero, 0x2
/* 05A4 */ lb     $v1, 0x30($sp)
/* 05A8 */ lw     $at, GOT_data($gp)
/* 05AC */ sb     $t9, %lo(data_9D4)($at)
/* 05B0 */ lw     $at, GOT_bss($gp)
/* 05B4 */ sb     $v1, %lo(bss_C3E)($at)
.L5B8:
/* 05B8 */ b      .L774
/* 05BC */ nop
.L5C0:
/* 05C0 */ lw     $t1, GOT_data($gp)
/* 05C4 */ andi   $t2, $v1, 0x1
/* 05C8 */ beqz   $t2, .L670
/* 05CC */ addiu  $t1, $t1, %lo(data_9D0)
/* 05D0 */ lb     $v0, 0x0($t1)
/* 05D4 */ addiu  $at, $zero, 0x3
/* 05D8 */ addiu  $a3, $zero, 0x6
/* 05DC */ beql   $v0, $at, .L674
/* 05E0 */ andi   $t8, $v1, 0x2
/* 05E4 */ beq    $a3, $v0, .L670
/* 05E8 */ or     $a1, $zero, $zero
/* 05EC */ lh     $t3, 0x46($t0)
/* 05F0 */ addiu  $at, $zero, 0x1F
/* 05F4 */ addiu  $v1, $zero, 0x1
/* 05F8 */ bne    $t3, $at, .L608
/* 05FC */ nop
/* 0600 */ b      .L608
/* 0604 */ or     $v1, $zero, $zero
.L608:
/* 0608 */ lw     $t5, GOT_data($gp)
/* 060C */ lw     $t9, GOT_text($gp)
/* 0610 */ sll    $t4, $v1, 4
/* 0614 */ addiu  $t5, $t5, %lo(data_8F0)
/* 0618 */ addu   $t6, $t4, $t5
/* 061C */ lw     $a0, 0x0($t6)
/* 0620 */ addiu  $t9, $t9, %lo(hudCountItems)
/* 0624 */ jalr   $t9
/* 0628 */ sb     $v1, 0x30($sp)
/* 062C */ lw     $gp, 0x28($sp)
/* 0630 */ beqz   $v0, .L668
/* 0634 */ lb     $v1, 0x30($sp)
/* 0638 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 063C */ or     $a0, $zero, $zero
/* 0640 */ addiu  $a1, $zero, 0x1
/* 0644 */ jalr   $t9
/* 0648 */ sb     $v1, 0x30($sp)
/* 064C */ lw     $gp, 0x28($sp)
/* 0650 */ addiu  $t7, $zero, 0x3
/* 0654 */ lb     $v1, 0x30($sp)
/* 0658 */ lw     $at, GOT_data($gp)
/* 065C */ sb     $t7, %lo(data_9D4)($at)
/* 0660 */ lw     $at, GOT_bss($gp)
/* 0664 */ sb     $v1, %lo(bss_C3E)($at)
.L668:
/* 0668 */ b      .L774
/* 066C */ nop
.L670:
/* 0670 */ andi   $t8, $v1, 0x2
.L674:
/* 0674 */ beqz   $t8, .L6E4
/* 0678 */ addiu  $a3, $zero, 0x6
/* 067C */ lb     $t9, 0x0($t1)
/* 0680 */ addiu  $at, $zero, 0x4
/* 0684 */ beq    $t9, $at, .L6E4
/* 0688 */ nop
/* 068C */ lw     $t9, GOT_text($gp)
/* 0690 */ lw     $a0, GOT_data($gp)
/* 0694 */ or     $a1, $zero, $zero
/* 0698 */ addiu  $t9, $t9, %lo(hudCountItems)
/* 069C */ jalr   $t9
/* 06A0 */ lw     $a0, %lo(data_950)($a0)
/* 06A4 */ beqz   $v0, .L6DC
/* 06A8 */ lw     $gp, 0x28($sp)
/* 06AC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 06B0 */ or     $a0, $zero, $zero
/* 06B4 */ addiu  $a1, $zero, 0x2
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x28($sp)
/* 06C4 */ addiu  $t2, $zero, 0x4
/* 06C8 */ addiu  $t3, $zero, 0x6
/* 06CC */ lw     $at, GOT_data($gp)
/* 06D0 */ sb     $t2, %lo(data_9D4)($at)
/* 06D4 */ lw     $at, GOT_bss($gp)
/* 06D8 */ sb     $t3, %lo(bss_C3E)($at)
.L6DC:
/* 06DC */ b      .L774
/* 06E0 */ nop
.L6E4:
/* 06E4 */ lw     $v1, GOT_bss($gp)
/* 06E8 */ addiu  $at, $zero, -0x1
/* 06EC */ lb     $v1, %lo(bss_C3D)($v1)
/* 06F0 */ beq    $v1, $at, .L774
/* 06F4 */ nop
/* 06F8 */ lw     $t4, GOT_bss($gp)
/* 06FC */ lw     $at, GOT_bss($gp)
/* 0700 */ lh     $t4, %lo(bss_C38)($t4)
/* 0704 */ sh     $t4, %lo(bss_C3A)($at)
/* 0708 */ lw     $at, GOT_bss($gp)
/* 070C */ sb     $v1, %lo(bss_C3E)($at)
/* 0710 */ lb     $v0, 0x0($t1)
/* 0714 */ addiu  $at, $zero, 0x2
/* 0718 */ beq    $v0, $at, .L728
/* 071C */ addiu  $at, $zero, 0x5
/* 0720 */ bnel   $v0, $at, .L73C
/* 0724 */ addiu  $at, $zero, 0x3
.L728:
/* 0728 */ lw     $at, GOT_data($gp)
/* 072C */ addiu  $t5, $zero, 0x7
/* 0730 */ b      .L774
/* 0734 */ sb     $t5, %lo(data_9D4)($at)
/* 0738 */ addiu  $at, $zero, 0x3
.L73C:
/* 073C */ beq    $v0, $at, .L74C
/* 0740 */ nop
/* 0744 */ bne    $a3, $v0, .L758
/* 0748 */ addiu  $at, $zero, 0x4
.L74C:
/* 074C */ lw     $at, GOT_data($gp)
/* 0750 */ b      .L774
/* 0754 */ sb     $a3, %lo(data_9D4)($at)
.L758:
/* 0758 */ beq    $v0, $at, .L768
/* 075C */ addiu  $at, $zero, 0x7
/* 0760 */ bne    $v0, $at, .L774
/* 0764 */ nop
.L768:
/* 0768 */ lw     $at, GOT_data($gp)
/* 076C */ addiu  $t6, $zero, 0x7
/* 0770 */ sb     $t6, %lo(data_9D4)($at)
.L774:
/* 0774 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 0778 */ lw     $t7, 0x0($t7)
/* 077C */ lw     $t8, 0x0($t7)
/* 0780 */ lw     $t9, 0x10($t8)  # gDLL_camcontrol[3]
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ addiu  $at, $zero, 0x60
/* 0790 */ bne    $v0, $at, .L7B0
/* 0794 */ lw     $gp, 0x28($sp)
/* 0798 */ lw     $t9, GOT_text($gp)
/* 079C */ addiu  $t9, $t9, %lo(hudCloseMenu)
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ b      .L954
/* 07AC */ lw     $gp, 0x28($sp)
.L7B0:
/* 07B0 */ lw     $t2, GOT_data($gp)
/* 07B4 */ lb     $t2, %lo(data_9D4)($t2)
/* 07B8 */ beqz   $t2, .L954
/* 07BC */ nop
/* 07C0 */ lw     $t9, GOT_text($gp)
/* 07C4 */ addiu  $t9, $t9, %lo(hudMenuIsClosed)
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ beqz   $v0, .L940
/* 07D4 */ lw     $gp, 0x28($sp)
/* 07D8 */ lw     $v0, GOT_data($gp)
/* 07DC */ addiu  $at, $zero, 0x2
/* 07E0 */ lb     $v0, %lo(data_9D4)($v0)
/* 07E4 */ beq    $v0, $at, .L840
/* 07E8 */ addiu  $at, $zero, 0x3
/* 07EC */ beq    $v0, $at, .L804
/* 07F0 */ addiu  $at, $zero, 0x4
/* 07F4 */ beq    $v0, $at, .L87C
/* 07F8 */ nop
/* 07FC */ b      .L8B8
/* 0800 */ nop
.L804:
/* 0804 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0808 */ sw     $zero, 0x10($sp)
/* 080C */ sw     $zero, 0x14($sp)
/* 0810 */ lw     $t3, 0x0($t3)
/* 0814 */ sw     $zero, 0x18($sp)
/* 0818 */ or     $a0, $zero, $zero
/* 081C */ lw     $t4, 0x0($t3)
/* 0820 */ addiu  $a1, $zero, 0x5EC
/* 0824 */ addiu  $a2, $zero, 0x7F
/* 0828 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 082C */ or     $a3, $zero, $zero
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ b      .L8F0
/* 083C */ lw     $gp, 0x28($sp)
.L840:
/* 0840 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0844 */ sw     $zero, 0x10($sp)
/* 0848 */ sw     $zero, 0x14($sp)
/* 084C */ lw     $t5, 0x0($t5)
/* 0850 */ sw     $zero, 0x18($sp)
/* 0854 */ or     $a0, $zero, $zero
/* 0858 */ lw     $t6, 0x0($t5)
/* 085C */ addiu  $a1, $zero, 0x5F0
/* 0860 */ addiu  $a2, $zero, 0x7F
/* 0864 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0868 */ or     $a3, $zero, $zero
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ b      .L8F0
/* 0878 */ lw     $gp, 0x28($sp)
.L87C:
/* 087C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0880 */ sw     $zero, 0x10($sp)
/* 0884 */ sw     $zero, 0x14($sp)
/* 0888 */ lw     $t7, 0x0($t7)
/* 088C */ sw     $zero, 0x18($sp)
/* 0890 */ or     $a0, $zero, $zero
/* 0894 */ lw     $t8, 0x0($t7)
/* 0898 */ addiu  $a1, $zero, 0x5ED
/* 089C */ addiu  $a2, $zero, 0x7F
/* 08A0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 08A4 */ or     $a3, $zero, $zero
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ b      .L8F0
/* 08B4 */ lw     $gp, 0x28($sp)
.L8B8:
/* 08B8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 08BC */ sw     $zero, 0x10($sp)
/* 08C0 */ sw     $zero, 0x14($sp)
/* 08C4 */ lw     $t2, 0x0($t2)
/* 08C8 */ sw     $zero, 0x18($sp)
/* 08CC */ or     $a0, $zero, $zero
/* 08D0 */ lw     $t3, 0x0($t2)
/* 08D4 */ addiu  $a1, $zero, 0x28D
/* 08D8 */ addiu  $a2, $zero, 0x7F
/* 08DC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 08E0 */ or     $a3, $zero, $zero
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x28($sp)
.L8F0:
/* 08F0 */ lw     $t9, GOT_text($gp)
/* 08F4 */ addiu  $t9, $t9, %lo(hudOpenMenu)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x28($sp)
/* 0904 */ lw     $at, GOT_data($gp)
/* 0908 */ lw     $t4, GOT_data($gp)
/* 090C */ sh     $zero, %lo(data_964)($at)
/* 0910 */ lw     $at, GOT_data($gp)
/* 0914 */ lb     $t4, %lo(data_9D4)($t4)
/* 0918 */ sh     $zero, %lo(data_974)($at)
/* 091C */ lw     $at, GOT_data($gp)
/* 0920 */ sb     $t4, %lo(data_9D0)($at)
/* 0924 */ lw     $at, GOT_bss($gp)
/* 0928 */ sw     $zero, %lo(bss_C50)($at)
/* 092C */ lw     $at, GOT_data($gp)
/* 0930 */ sh     $zero, %lo(data_78)($at)
/* 0934 */ lw     $at, GOT_data($gp)
/* 0938 */ b      .L954
/* 093C */ sb     $zero, %lo(data_9D4)($at)
.L940:
/* 0940 */ lw     $t9, GOT_text($gp)
/* 0944 */ addiu  $t9, $t9, %lo(hudCloseMenu)
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x28($sp)
.L954:
/* 0954 */ lw     $t9, GOT_text($gp)
/* 0958 */ addiu  $t9, $t9, %lo(hudUpdateStatus)
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $gp, 0x28($sp)
/* 0968 */ lw     $t9, GOT_text($gp)
/* 096C */ addiu  $t9, $t9, %lo(hudAnimateMenu)
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ lw     $t9, GOT_text($gp)
/* 0980 */ addiu  $t9, $t9, %lo(hudAnimateInfo)
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x28($sp)
/* 0990 */ lw     $v0, GOT_bss($gp)
/* 0994 */ addiu  $v0, $v0, %lo(bss_C4C)
/* 0998 */ lw     $t5, 0x0($v0)
/* 099C */ addiu  $t6, $t5, 0x1
/* 09A0 */ slti   $at, $t6, 0x3
/* 09A4 */ bnez   $at, .L9B4
/* 09A8 */ sw     $t6, 0x0($v0)
/* 09AC */ addiu  $t8, $zero, 0x2
/* 09B0 */ sw     $t8, 0x0($v0)
.L9B4:
/* 09B4 */ lw     $t2, GOT_data($gp)
/* 09B8 */ lb     $t2, %lo(data_0)($t2)
/* 09BC */ bnez   $t2, .L9D4
/* 09C0 */ nop
/* 09C4 */ lw     $t3, GOT_data($gp)
/* 09C8 */ lb     $t3, %lo(data_9D4)($t3)
/* 09CC */ beqz   $t3, .L9E0
/* 09D0 */ nop
.L9D4:
/* 09D4 */ lw     $v1, GOT_data($gp)
/* 09D8 */ b      .LA08
/* 09DC */ lh     $v1, %lo(data_18)($v1)
.L9E0:
/* 09E0 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 09E4 */ lw     $t9, 0x0($t9)
/* 09E8 */ lw     $t4, 0x0($t9)
/* 09EC */ lw     $t9, 0x60($t4)  # gDLL_camcontrol[23]
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ sll    $v1, $v0, 16
/* 09FC */ sra    $t5, $v1, 16
/* 0A00 */ or     $v1, $t5, $zero
/* 0A04 */ lw     $gp, 0x28($sp)
.LA08:
/* 0A08 */ lw     $v0, GOT_bss($gp)
/* 0A0C */ lw     $at, GOT_data($gp)
/* 0A10 */ addiu  $t6, $zero, -0x1
/* 0A14 */ lh     $v0, %lo(bss_C7C)($v0)
/* 0A18 */ or     $a0, $zero, $zero
/* 0A1C */ sh     $t6, %lo(data_18)($at)
/* 0A20 */ bltz   $v0, .LA5C
/* 0A24 */ nop
/* 0A28 */ lw     $t8, GOT_bss($gp)
/* 0A2C */ lw     $at, GOT_data($gp)
/* 0A30 */ lw     $t2, GOT_bss($gp)
/* 0A34 */ lh     $t8, %lo(bss_C80)($t8)
/* 0A38 */ sll    $v1, $v0, 16
/* 0A3C */ lh     $t2, %lo(bss_C7E)($t2)
/* 0A40 */ sh     $t8, %lo(data_28)($at)
/* 0A44 */ lw     $at, GOT_data($gp)
/* 0A48 */ sra    $t7, $v1, 16
/* 0A4C */ or     $v1, $t7, $zero
/* 0A50 */ addiu  $a0, $zero, 0x1
/* 0A54 */ b      .LA9C
/* 0A58 */ sh     $t2, %lo(data_2C)($at)
.LA5C:
/* 0A5C */ lw     $t9, GOT_text($gp)
/* 0A60 */ sh     $v1, 0x32($sp)
/* 0A64 */ sb     $a0, 0x31($sp)
/* 0A68 */ addiu  $t9, $t9, %lo(hudInfoIsClosed)
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lw     $gp, 0x28($sp)
/* 0A78 */ lh     $v1, 0x32($sp)
/* 0A7C */ beqz   $v0, .LA9C
/* 0A80 */ lb     $a0, 0x31($sp)
/* 0A84 */ lw     $at, GOT_data($gp)
/* 0A88 */ addiu  $t3, $zero, 0xA0
/* 0A8C */ addiu  $t4, $zero, 0x1E
/* 0A90 */ sh     $t3, %lo(data_2C)($at)
/* 0A94 */ lw     $at, GOT_data($gp)
/* 0A98 */ sh     $t4, %lo(data_28)($at)
.LA9C:
/* 0A9C */ lw     $t5, GOT_bss($gp)
/* 0AA0 */ lw     $at, GOT_bss($gp)
/* 0AA4 */ addiu  $t9, $zero, -0x1
/* 0AA8 */ lw     $t5, %lo(bss_C58)($t5)
/* 0AAC */ sh     $t9, %lo(bss_C7C)($at)
/* 0AB0 */ andi   $t6, $t5, 0x10
/* 0AB4 */ bnez   $t6, .LAC4
/* 0AB8 */ nop
/* 0ABC */ beqz   $a0, .LB24
/* 0AC0 */ nop
.LAC4:
/* 0AC4 */ bltz   $v1, .LB24
/* 0AC8 */ nop
/* 0ACC */ lw     $v0, GOT_data($gp)
/* 0AD0 */ addiu  $v0, $v0, %lo(data_44)
/* 0AD4 */ lh     $t7, 0x0($v0)
/* 0AD8 */ beq    $v1, $t7, .LB0C
/* 0ADC */ nop
/* 0AE0 */ lw     $a0, GOT_data($gp)
/* 0AE4 */ sh     $v1, 0x0($v0)
/* 0AE8 */ lw     $a0, %lo(data_34)($a0)
/* 0AEC */ beqz   $a0, .LB0C
/* 0AF0 */ nop
/* 0AF4 */ lw     $t9, GOT_mmFree($gp)
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lw     $gp, 0x28($sp)
/* 0B04 */ lw     $at, GOT_data($gp)
/* 0B08 */ sw     $zero, %lo(data_34)($at)
.LB0C:
/* 0B0C */ lw     $t9, GOT_text($gp)
/* 0B10 */ addiu  $t9, $t9, %lo(hudOpenInfo)
/* 0B14 */ jalr   $t9
/* 0B18 */ nop
/* 0B1C */ b      .LB88
/* 0B20 */ lw     $gp, 0x28($sp)
.LB24:
/* 0B24 */ lw     $t9, GOT_text($gp)
/* 0B28 */ addiu  $t9, $t9, %lo(hudCloseInfo)
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ lw     $gp, 0x28($sp)
/* 0B38 */ lw     $t9, GOT_text($gp)
/* 0B3C */ addiu  $t9, $t9, %lo(hudInfoIsClosed)
/* 0B40 */ jalr   $t9
/* 0B44 */ nop
/* 0B48 */ beqz   $v0, .LB88
/* 0B4C */ lw     $gp, 0x28($sp)
/* 0B50 */ lw     $a0, GOT_data($gp)
/* 0B54 */ lw     $a0, %lo(data_34)($a0)
/* 0B58 */ beqz   $a0, .LB88
/* 0B5C */ nop
/* 0B60 */ lw     $t9, GOT_mmFree($gp)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $gp, 0x28($sp)
/* 0B70 */ addiu  $t8, $zero, -0x1
/* 0B74 */ lw     $v0, GOT_data($gp)
/* 0B78 */ lw     $at, GOT_data($gp)
/* 0B7C */ addiu  $v0, $v0, %lo(data_44)
/* 0B80 */ sw     $zero, %lo(data_34)($at)
/* 0B84 */ sh     $t8, 0x0($v0)
.LB88:
/* 0B88 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0B8C */ or     $a0, $zero, $zero
/* 0B90 */ addiu  $a1, $zero, 0x7
/* 0B94 */ jalr   $t9
/* 0B98 */ nop
/* 0B9C */ lw     $gp, 0x28($sp)
/* 0BA0 */ lw     $at, GOT_data($gp)
/* 0BA4 */ sb     $zero, %lo(data_74)($at)
/* 0BA8 */ lw     $ra, 0x2C($sp)
.LBAC:
/* 0BAC */ addiu  $sp, $sp, 0x40
/* 0BB0 */ jr     $ra
/* 0BB4 */ nop

# Draws status, C button menu, info box, message box and item icons.
# export 2
glabel hudDraw
/* 0BB8 */ lui    $gp, 0x0
/* 0BBC */ ori    $gp, $gp, 0x0
/* 0BC0 */ nop
/* 0BC4 */ addiu  $sp, $sp, -0x50
/* 0BC8 */ sw     $s2, 0x2C($sp)
/* 0BCC */ sw     $s1, 0x28($sp)
/* 0BD0 */ sw     $s0, 0x24($sp)
/* 0BD4 */ or     $s0, $a0, $zero
/* 0BD8 */ or     $s1, $a1, $zero
/* 0BDC */ or     $s2, $a2, $zero
/* 0BE0 */ sw     $ra, 0x34($sp)
/* 0BE4 */ sw     $gp, 0x30($sp)
/* 0BE8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $gp, 0x30($sp)
/* 0BF8 */ beqz   $v0, .LDAC
/* 0BFC */ or     $a0, $v0, $zero
/* 0C00 */ lw     $t6, 0x68($v0)
/* 0C04 */ addiu  $a1, $sp, 0x44
/* 0C08 */ addiu  $a2, $sp, 0x40
/* 0C0C */ lw     $t7, 0x0($t6)
/* 0C10 */ lw     $t9, 0x138($t7)
/* 0C14 */ jalr   $t9
/* 0C18 */ nop
/* 0C1C */ beqz   $v0, .LC90
/* 0C20 */ lw     $gp, 0x30($sp)
/* 0C24 */ lw     $t9, GOT_texAnimate($gp)
/* 0C28 */ lw     $a0, GOT_bss($gp)
/* 0C2C */ lw     $a1, GOT_bss($gp)
/* 0C30 */ lw     $a2, GOT_bss($gp)
/* 0C34 */ lw     $a0, %lo(bss_C34)($a0)
/* 0C38 */ addiu  $a1, $a1, %lo(bss_5B8)
/* 0C3C */ jalr   $t9
/* 0C40 */ addiu  $a2, $a2, %lo(bss_5C0)
/* 0C44 */ lw     $gp, 0x30($sp)
/* 0C48 */ lw     $a2, 0x44($sp)
/* 0C4C */ lw     $a3, 0x40($sp)
/* 0C50 */ lw     $t8, GOT_bss($gp)
/* 0C54 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0C58 */ lw     $a1, GOT_bss($gp)
/* 0C5C */ lw     $t8, %lo(bss_5C0)($t8)
/* 0C60 */ addiu  $t1, $zero, 0x96
/* 0C64 */ sw     $t1, 0x18($sp)
/* 0C68 */ sra    $t0, $t8, 8
/* 0C6C */ sw     $t0, 0x14($sp)
/* 0C70 */ or     $a0, $s0, $zero
/* 0C74 */ sw     $zero, 0x10($sp)
/* 0C78 */ sw     $zero, 0x1C($sp)
/* 0C7C */ addiu  $a2, $a2, -0x10
/* 0C80 */ addiu  $a3, $a3, -0x10
/* 0C84 */ jalr   $t9
/* 0C88 */ lw     $a1, %lo(bss_C34)($a1)
/* 0C8C */ lw     $gp, 0x30($sp)
.LC90:
/* 0C90 */ lw     $t9, GOT_text($gp)
/* 0C94 */ or     $a0, $s0, $zero
/* 0C98 */ or     $a1, $s1, $zero
/* 0C9C */ addiu  $t9, $t9, %lo(hudDrawStatus)
/* 0CA0 */ jalr   $t9
/* 0CA4 */ or     $a2, $s2, $zero
/* 0CA8 */ lw     $gp, 0x30($sp)
/* 0CAC */ lw     $t9, GOT_viGetSize($gp)
/* 0CB0 */ jalr   $t9
/* 0CB4 */ nop
/* 0CB8 */ lui    $at, 0x4080
/* 0CBC */ mtc1   $at, $f0
/* 0CC0 */ lw     $gp, 0x30($sp)
/* 0CC4 */ andi   $t4, $v0, 0xFFFF
/* 0CC8 */ mtc1   $t4, $f4
/* 0CCC */ sra    $t8, $v0, 16
/* 0CD0 */ mtc1   $t8, $f16
/* 0CD4 */ cvt.s.w $f6, $f4
/* 0CD8 */ lw     $a3, 0x0($s0)
/* 0CDC */ lui    $t3, 0xED00
/* 0CE0 */ addiu  $t2, $a3, 0x8
/* 0CE4 */ cvt.s.w $f18, $f16
/* 0CE8 */ mul.s  $f8, $f6, $f0
/* 0CEC */ sw     $t2, 0x0($s0)
/* 0CF0 */ sw     $t3, 0x0($a3)
/* 0CF4 */ mul.s  $f4, $f18, $f0
/* 0CF8 */ trunc.w.s $f10, $f8
/* 0CFC */ trunc.w.s $f6, $f4
/* 0D00 */ mfc1   $t6, $f10
/* 0D04 */ mfc1   $t1, $f6
/* 0D08 */ andi   $t7, $t6, 0xFFF
/* 0D0C */ sll    $t9, $t7, 12
/* 0D10 */ andi   $t2, $t1, 0xFFF
/* 0D14 */ or     $t3, $t9, $t2
/* 0D18 */ sw     $t3, 0x4($a3)
/* 0D1C */ lw     $t9, GOT_text($gp)
/* 0D20 */ or     $a0, $s0, $zero
/* 0D24 */ or     $a1, $s1, $zero
/* 0D28 */ addiu  $t9, $t9, %lo(hudDrawItemMenu)
/* 0D2C */ jalr   $t9
/* 0D30 */ or     $a2, $s2, $zero
/* 0D34 */ lw     $gp, 0x30($sp)
/* 0D38 */ or     $a0, $s0, $zero
/* 0D3C */ or     $a1, $s1, $zero
/* 0D40 */ lw     $t9, GOT_text($gp)
/* 0D44 */ or     $a2, $s2, $zero
/* 0D48 */ addiu  $t9, $t9, %lo(hudDrawInfo)
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ lw     $gp, 0x30($sp)
/* 0D58 */ or     $a0, $s0, $zero
/* 0D5C */ or     $a1, $s1, $zero
/* 0D60 */ lw     $t9, GOT_text($gp)
/* 0D64 */ or     $a2, $s2, $zero
/* 0D68 */ addiu  $t9, $t9, %lo(hudDrawMessage)
/* 0D6C */ jalr   $t9
/* 0D70 */ nop
/* 0D74 */ lw     $gp, 0x30($sp)
/* 0D78 */ or     $a0, $s0, $zero
/* 0D7C */ or     $a1, $s1, $zero
/* 0D80 */ lw     $t9, GOT_text($gp)
/* 0D84 */ or     $a2, $s2, $zero
/* 0D88 */ addiu  $t9, $t9, %lo(hudDrawActionIcons)
/* 0D8C */ jalr   $t9
/* 0D90 */ nop
/* 0D94 */ lw     $gp, 0x30($sp)
/* 0D98 */ or     $a0, $s0, $zero
/* 0D9C */ lw     $t9, GOT_camSetScissor($gp)
/* 0DA0 */ jalr   $t9
/* 0DA4 */ nop
/* 0DA8 */ lw     $gp, 0x30($sp)
.LDAC:
/* 0DAC */ lw     $ra, 0x34($sp)
/* 0DB0 */ lw     $s0, 0x24($sp)
/* 0DB4 */ lw     $s1, 0x28($sp)
/* 0DB8 */ lw     $s2, 0x2C($sp)
/* 0DBC */ jr     $ra
/* 0DC0 */ addiu  $sp, $sp, 0x50

# Is there an item chosen in the C button menu this frame?
# export 6
glabel hudIsItemChosen
/* 0DC4 */ lui    $gp, 0x0
/* 0DC8 */ ori    $gp, $gp, 0x0
/* 0DCC */ nop
/* 0DD0 */ lw     $t6, GOT_bss($gp)
/* 0DD4 */ or     $v0, $zero, $zero
/* 0DD8 */ lh     $t6, %lo(bss_C38)($t6)
/* 0DDC */ bltz   $t6, .LDEC
/* 0DE0 */ nop
/* 0DE4 */ jr     $ra
/* 0DE8 */ addiu  $v0, $zero, 0x1
.LDEC:
/* 0DEC */ jr     $ra
/* 0DF0 */ nop

# Was this item chosen? Then no refusal sound is played.
# export 7
glabel hudWasItemUsed
/* 0DF4 */ lui    $gp, 0x0
/* 0DF8 */ ori    $gp, $gp, 0x0
/* 0DFC */ nop
/* 0E00 */ lw     $t6, GOT_bss($gp)
/* 0E04 */ or     $v0, $zero, $zero
/* 0E08 */ lh     $t6, %lo(bss_C38)($t6)
/* 0E0C */ bne    $a0, $t6, .LE24
/* 0E10 */ nop
/* 0E14 */ lw     $at, GOT_bss($gp)
/* 0E18 */ addiu  $v0, $zero, 0x1
/* 0E1C */ jr     $ra
/* 0E20 */ sb     $zero, %lo(bss_C3C)($at)
.LE24:
/* 0E24 */ jr     $ra
/* 0E28 */ nop

# As hudWasItemUsed for a list of items.
# export 8
glabel hudWasOneOfUsed
/* 0E2C */ lui    $gp, 0x0
/* 0E30 */ ori    $gp, $gp, 0x0
/* 0E34 */ nop
/* 0E38 */ blez   $a1, .LF18
/* 0E3C */ or     $v0, $zero, $zero
/* 0E40 */ andi   $t0, $a1, 0x3
/* 0E44 */ beqz   $t0, .LE8C
/* 0E48 */ or     $a3, $t0, $zero
/* 0E4C */ lw     $v1, GOT_bss($gp)
/* 0E50 */ sll    $t6, $zero, 2
/* 0E54 */ addu   $a2, $a0, $t6
/* 0E58 */ lh     $v1, %lo(bss_C38)($v1)
.LE5C:
/* 0E5C */ lw     $t7, 0x0($a2)
/* 0E60 */ addiu  $v0, $v0, 0x1
/* 0E64 */ bne    $v1, $t7, .LE7C
/* 0E68 */ nop
/* 0E6C */ lw     $at, GOT_bss($gp)
/* 0E70 */ sb     $zero, %lo(bss_C3C)($at)
/* 0E74 */ jr     $ra
/* 0E78 */ lw     $v0, 0x0($a2)
.LE7C:
/* 0E7C */ bne    $a3, $v0, .LE5C
/* 0E80 */ addiu  $a2, $a2, 0x4
/* 0E84 */ beql   $v0, $a1, .LF1C
/* 0E88 */ addiu  $v0, $zero, -0x1
.LE8C:
/* 0E8C */ lw     $v1, GOT_bss($gp)
/* 0E90 */ sll    $t8, $v0, 2
/* 0E94 */ addu   $a2, $a0, $t8
/* 0E98 */ lh     $v1, %lo(bss_C38)($v1)
.LE9C:
/* 0E9C */ lw     $t9, 0x0($a2)
/* 0EA0 */ addiu  $v0, $v0, 0x4
/* 0EA4 */ bnel   $v1, $t9, .LEC0
/* 0EA8 */ lw     $t1, 0x4($a2)
/* 0EAC */ lw     $at, GOT_bss($gp)
/* 0EB0 */ sb     $zero, %lo(bss_C3C)($at)
/* 0EB4 */ jr     $ra
/* 0EB8 */ lw     $v0, 0x0($a2)
/* 0EBC */ lw     $t1, 0x4($a2)
.LEC0:
/* 0EC0 */ bnel   $v1, $t1, .LEDC
/* 0EC4 */ lw     $t2, 0x8($a2)
/* 0EC8 */ lw     $at, GOT_bss($gp)
/* 0ECC */ sb     $zero, %lo(bss_C3C)($at)
/* 0ED0 */ jr     $ra
/* 0ED4 */ lw     $v0, 0x4($a2)
/* 0ED8 */ lw     $t2, 0x8($a2)
.LEDC:
/* 0EDC */ bnel   $v1, $t2, .LEF8
/* 0EE0 */ lw     $t3, 0xC($a2)
/* 0EE4 */ lw     $at, GOT_bss($gp)
/* 0EE8 */ sb     $zero, %lo(bss_C3C)($at)
/* 0EEC */ jr     $ra
/* 0EF0 */ lw     $v0, 0x8($a2)
/* 0EF4 */ lw     $t3, 0xC($a2)
.LEF8:
/* 0EF8 */ bne    $v1, $t3, .LF10
/* 0EFC */ nop
/* 0F00 */ lw     $at, GOT_bss($gp)
/* 0F04 */ sb     $zero, %lo(bss_C3C)($at)
/* 0F08 */ jr     $ra
/* 0F0C */ lw     $v0, 0xC($a2)
.LF10:
/* 0F10 */ bne    $v0, $a1, .LE9C
/* 0F14 */ addiu  $a2, $a2, 0x10
.LF18:
/* 0F18 */ addiu  $v0, $zero, -0x1
.LF1C:
/* 0F1C */ jr     $ra
/* 0F20 */ nop

# returns the number of the page the C button menu shows (0 closed, 2-4 first level, 5-7 second level)
# export 9
glabel hudGetOpenPage
/* 0F24 */ lui    $gp, 0x0
/* 0F28 */ ori    $gp, $gp, 0x0
/* 0F2C */ nop
/* 0F30 */ lw     $v0, GOT_data($gp)
/* 0F34 */ lb     $v0, %lo(data_9D0)($v0)
/* 0F38 */ jr     $ra
/* 0F3C */ nop

# returns the item whose own page of choices is open; users compare it with 0x387 or a food bag
# export 10
glabel hudGetParentItem
/* 0F40 */ lui    $gp, 0x0
/* 0F44 */ ori    $gp, $gp, 0x0
/* 0F48 */ nop
/* 0F4C */ lw     $v0, GOT_bss($gp)
/* 0F50 */ lh     $v0, %lo(bss_C3A)($v0)
/* 0F54 */ jr     $ra
/* 0F58 */ nop

# Lists the objects near and in front of the camera that can be targeted.
# export 5
glabel hudFindTargets
/* 0F5C */ lui    $gp, 0x0
/* 0F60 */ ori    $gp, $gp, 0x0
/* 0F64 */ nop
/* 0F68 */ addiu  $sp, $sp, -0xB8
/* 0F6C */ sw     $s5, 0x3C($sp)
/* 0F70 */ or     $s5, $a0, $zero
/* 0F74 */ sw     $ra, 0x44($sp)
/* 0F78 */ sw     $gp, 0x40($sp)
/* 0F7C */ sw     $s4, 0x38($sp)
/* 0F80 */ sw     $s3, 0x34($sp)
/* 0F84 */ sw     $s2, 0x30($sp)
/* 0F88 */ sw     $s1, 0x2C($sp)
/* 0F8C */ sw     $s0, 0x28($sp)
/* 0F90 */ sdc1   $f22, 0x20($sp)
/* 0F94 */ sdc1   $f20, 0x18($sp)
/* 0F98 */ sw     $a1, 0xBC($sp)
/* 0F9C */ sw     $a2, 0xC0($sp)
/* 0FA0 */ sw     $a3, 0xC4($sp)
/* 0FA4 */ lw     $t9, GOT_camSetActive($gp)
/* 0FA8 */ or     $a0, $zero, $zero
/* 0FAC */ jalr   $t9
/* 0FB0 */ nop
/* 0FB4 */ lw     $gp, 0x40($sp)
/* 0FB8 */ lw     $t9, GOT_camGetActive($gp)
/* 0FBC */ jalr   $t9
/* 0FC0 */ nop
/* 0FC4 */ lw     $gp, 0x40($sp)
/* 0FC8 */ or     $s2, $v0, $zero
/* 0FCC */ addiu  $a0, $sp, 0x84
/* 0FD0 */ lw     $t9, GOT_objGetList($gp)
/* 0FD4 */ addiu  $a1, $sp, 0x88
/* 0FD8 */ jalr   $t9
/* 0FDC */ nop
/* 0FE0 */ lw     $a0, 0x84($sp)
/* 0FE4 */ lw     $t6, 0x88($sp)
/* 0FE8 */ lw     $gp, 0x40($sp)
/* 0FEC */ or     $s4, $zero, $zero
/* 0FF0 */ slt    $at, $a0, $t6
/* 0FF4 */ beqz   $at, .L1150
/* 0FF8 */ or     $s1, $a0, $zero
/* 0FFC */ sll    $t7, $a0, 2
/* 1000 */ addu   $s3, $v0, $t7
/* 1004 */ lwc1   $f22, 0xC8($sp)
/* 1008 */ lw     $s0, 0x0($s3)
.L100C:
/* 100C */ lw     $t8, 0x50($s0)
/* 1010 */ lw     $v0, 0x40($t8)
/* 1014 */ beql   $v0, $zero, .L113C
/* 1018 */ lw     $t8, 0x88($sp)
/* 101C */ lbu    $t9, 0x36($s0)
/* 1020 */ addiu  $at, $zero, 0xFF
/* 1024 */ bnel   $t9, $at, .L113C
/* 1028 */ lw     $t8, 0x88($sp)
/* 102C */ lbu    $t2, 0xAF($s0)
/* 1030 */ lbu    $t5, 0xC3($sp)
/* 1034 */ andi   $t3, $t2, 0x8
/* 1038 */ bnel   $t3, $zero, .L113C
/* 103C */ lw     $t8, 0x88($sp)
/* 1040 */ lbu    $t4, 0x10($v0)
/* 1044 */ lw     $t7, 0xBC($sp)
/* 1048 */ and    $t6, $t4, $t5
/* 104C */ beqz   $t6, .L1138
/* 1050 */ slt    $at, $s4, $t7
/* 1054 */ beqz   $at, .L1138
/* 1058 */ lw     $t8, 0xC4($sp)
/* 105C */ andi   $t9, $t8, 0x1
/* 1060 */ beqz   $t9, .L1138
/* 1064 */ or     $a0, $s0, $zero
/* 1068 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 106C */ mul.s  $f20, $f22, $f22
/* 1070 */ addiu  $a1, $sp, 0x9C
/* 1074 */ addiu  $a2, $sp, 0x98
/* 1078 */ jalr   $t9
/* 107C */ addiu  $a3, $sp, 0x94
/* 1080 */ lwc1   $f4, 0x9C($sp)
/* 1084 */ lwc1   $f6, 0xC($s2)
/* 1088 */ lwc1   $f8, 0x98($sp)
/* 108C */ lwc1   $f10, 0x10($s2)
/* 1090 */ sub.s  $f12, $f4, $f6
/* 1094 */ lwc1   $f16, 0x94($sp)
/* 1098 */ lwc1   $f18, 0x14($s2)
/* 109C */ sub.s  $f0, $f8, $f10
/* 10A0 */ mul.s  $f4, $f12, $f12
/* 10A4 */ lw     $gp, 0x40($sp)
/* 10A8 */ sub.s  $f14, $f16, $f18
/* 10AC */ mul.s  $f6, $f0, $f0
/* 10B0 */ add.s  $f8, $f4, $f6
/* 10B4 */ mul.s  $f10, $f14, $f14
/* 10B8 */ add.s  $f16, $f8, $f10
/* 10BC */ c.lt.s $f16, $f20
/* 10C0 */ nop
/* 10C4 */ bc1fl  .L113C
/* 10C8 */ lw     $t8, 0x88($sp)
/* 10CC */ lw     $t9, GOT_arctan2f($gp)
/* 10D0 */ jalr   $t9
/* 10D4 */ nop
/* 10D8 */ lh     $t2, 0x0($s2)
/* 10DC */ addiu  $t3, $zero, 0x4000
/* 10E0 */ subu   $t4, $t3, $v0
/* 10E4 */ andi   $t5, $t4, 0xFFFF
/* 10E8 */ ori    $at, $zero, 0x8001
/* 10EC */ subu   $v1, $t2, $t5
/* 10F0 */ slt    $at, $v1, $at
/* 10F4 */ bnez   $at, .L1108
/* 10F8 */ lw     $gp, 0x40($sp)
/* 10FC */ lui    $at, 0xFFFF
/* 1100 */ ori    $at, $at, 0x1
/* 1104 */ addu   $v1, $v1, $at
.L1108:
/* 1108 */ slti   $at, $v1, -0x8000
/* 110C */ beqz   $at, .L1118
/* 1110 */ ori    $at, $zero, 0xFFFF
/* 1114 */ addu   $v1, $v1, $at
.L1118:
/* 1118 */ slti   $at, $v1, -0x2710
/* 111C */ beqz   $at, .L1138
/* 1120 */ slti   $at, $v1, -0x55EF
/* 1124 */ bnez   $at, .L1138
/* 1128 */ sll    $t6, $s4, 2
/* 112C */ addu   $t7, $s5, $t6
/* 1130 */ sw     $s0, 0x0($t7)
/* 1134 */ addiu  $s4, $s4, 0x1
.L1138:
/* 1138 */ lw     $t8, 0x88($sp)
.L113C:
/* 113C */ addiu  $s1, $s1, 0x1
/* 1140 */ addiu  $s3, $s3, 0x4
/* 1144 */ slt    $at, $s1, $t8
/* 1148 */ bnel   $at, $zero, .L100C
/* 114C */ lw     $s0, 0x0($s3)
.L1150:
/* 1150 */ blez   $s4, .L1260
/* 1154 */ addiu  $t1, $s4, -0x1
/* 1158 */ addiu  $a3, $zero, 0x1
.L115C:
/* 115C */ blez   $t1, .L1258
/* 1160 */ or     $s1, $zero, $zero
/* 1164 */ addiu  $v1, $s4, -0x1
/* 1168 */ andi   $t9, $v1, 0x3
/* 116C */ beqz   $t9, .L11B0
/* 1170 */ or     $v1, $t9, $zero
/* 1174 */ sll    $t3, $zero, 2
/* 1178 */ addu   $v0, $s5, $t3
/* 117C */ or     $a1, $v1, $zero
.L1180:
/* 1180 */ lw     $v1, 0x0($v0)
/* 1184 */ lw     $a0, 0x4($v0)
/* 1188 */ addiu  $s1, $s1, 0x1
/* 118C */ slt    $at, $v1, $a0
/* 1190 */ beqz   $at, .L11A4
/* 1194 */ nop
/* 1198 */ sw     $a0, 0x0($v0)
/* 119C */ sw     $v1, 0x4($v0)
/* 11A0 */ or     $a3, $zero, $zero
.L11A4:
/* 11A4 */ bne    $a1, $s1, .L1180
/* 11A8 */ addiu  $v0, $v0, 0x4
/* 11AC */ beq    $s1, $t1, .L1258
.L11B0:
/* 11B0 */ sll    $t4, $s1, 2
/* 11B4 */ sll    $t2, $t1, 2
/* 11B8 */ addu   $t0, $t2, $s5
/* 11BC */ addu   $v0, $s5, $t4
/* 11C0 */ lw     $v1, 0x0($v0)
.L11C4:
/* 11C4 */ lw     $a0, 0x4($v0)
/* 11C8 */ slt    $at, $v1, $a0
/* 11CC */ beqz   $at, .L11E8
/* 11D0 */ or     $a1, $a0, $zero
/* 11D4 */ sw     $a0, 0x0($v0)
/* 11D8 */ sw     $v1, 0x4($v0)
/* 11DC */ or     $a0, $v1, $zero
/* 11E0 */ or     $a3, $zero, $zero
/* 11E4 */ or     $a1, $v1, $zero
.L11E8:
/* 11E8 */ lw     $v1, 0x8($v0)
/* 11EC */ slt    $at, $a1, $v1
/* 11F0 */ beqz   $at, .L120C
/* 11F4 */ or     $a2, $v1, $zero
/* 11F8 */ sw     $v1, 0x4($v0)
/* 11FC */ or     $v1, $a0, $zero
/* 1200 */ sw     $a0, 0x8($v0)
/* 1204 */ or     $a3, $zero, $zero
/* 1208 */ or     $a2, $a0, $zero
.L120C:
/* 120C */ lw     $a0, 0xC($v0)
/* 1210 */ slt    $at, $a2, $a0
/* 1214 */ beqz   $at, .L1230
/* 1218 */ or     $a1, $a0, $zero
/* 121C */ sw     $a0, 0x8($v0)
/* 1220 */ or     $a0, $v1, $zero
/* 1224 */ sw     $v1, 0xC($v0)
/* 1228 */ or     $a3, $zero, $zero
/* 122C */ or     $a1, $v1, $zero
.L1230:
/* 1230 */ lw     $v1, 0x10($v0)
/* 1234 */ slt    $at, $a1, $v1
/* 1238 */ beql   $at, $zero, .L1250
/* 123C */ addiu  $v0, $v0, 0x10
/* 1240 */ sw     $v1, 0xC($v0)
/* 1244 */ sw     $a0, 0x10($v0)
/* 1248 */ or     $a3, $zero, $zero
/* 124C */ addiu  $v0, $v0, 0x10
.L1250:
/* 1250 */ bnel   $v0, $t0, .L11C4
/* 1254 */ lw     $v1, 0x0($v0)
.L1258:
/* 1258 */ beql   $a3, $zero, .L115C
/* 125C */ addiu  $a3, $zero, 0x1
.L1260:
/* 1260 */ or     $v0, $s4, $zero
/* 1264 */ lw     $ra, 0x44($sp)
/* 1268 */ ldc1   $f20, 0x18($sp)
/* 126C */ ldc1   $f22, 0x20($sp)
/* 1270 */ lw     $s0, 0x28($sp)
/* 1274 */ lw     $s1, 0x2C($sp)
/* 1278 */ lw     $s2, 0x30($sp)
/* 127C */ lw     $s3, 0x34($sp)
/* 1280 */ lw     $s4, 0x38($sp)
/* 1284 */ lw     $s5, 0x3C($sp)
/* 1288 */ jr     $ra
/* 128C */ addiu  $sp, $sp, 0xB8

# Forgets the chosen item and the place in every page.
# export 3
glabel hudResetMenu
/* 1290 */ lui    $gp, 0x0
/* 1294 */ ori    $gp, $gp, 0x0
/* 1298 */ nop
/* 129C */ lw     $t6, GOT_data($gp)
/* 12A0 */ lw     $t6, %lo(data_8F0)($t6)
/* 12A4 */ beqz   $t6, .L12C8
/* 12A8 */ nop
/* 12AC */ lw     $v0, GOT_data($gp)
/* 12B0 */ addiu  $v0, $v0, %lo(data_8F0)
/* 12B4 */ lw     $t7, 0x10($v0)
.L12B8:
/* 12B8 */ sh     $zero, 0x4($v0)
/* 12BC */ addiu  $v0, $v0, 0x10
/* 12C0 */ bnel   $t7, $zero, .L12B8
/* 12C4 */ lw     $t7, 0x10($v0)
.L12C8:
/* 12C8 */ lw     $at, GOT_bss($gp)
/* 12CC */ addiu  $v0, $zero, -0x1
/* 12D0 */ sh     $v0, %lo(bss_C38)($at)
/* 12D4 */ lw     $at, GOT_bss($gp)
/* 12D8 */ sb     $zero, %lo(bss_C3C)($at)
/* 12DC */ lw     $at, GOT_bss($gp)
/* 12E0 */ sb     $v0, %lo(bss_C3D)($at)
/* 12E4 */ jr     $ra
/* 12E8 */ nop

# Status values are taken over without animation in the next frame.
# export 4
glabel hudResetStatus
/* 12EC */ lui    $gp, 0x0
/* 12F0 */ ori    $gp, $gp, 0x0
/* 12F4 */ nop
/* 12F8 */ lw     $at, GOT_bss($gp)
/* 12FC */ addiu  $t6, $zero, 0x1
/* 1300 */ sb     $t6, %lo(bss_88)($at)
/* 1304 */ jr     $ra
/* 1308 */ nop

# sets text number and position that hudControl shows in the info box instead of the target's text
# export 12
glabel hudForceInfoText
/* 130C */ lui    $gp, 0x0
/* 1310 */ ori    $gp, $gp, 0x0
/* 1314 */ nop
/* 1318 */ lw     $at, GOT_bss($gp)
/* 131C */ sh     $a0, %lo(bss_C7C)($at)
/* 1320 */ lw     $at, GOT_bss($gp)
/* 1324 */ sh     $a1, %lo(bss_C7E)($at)
/* 1328 */ lw     $at, GOT_bss($gp)
/* 132C */ sh     $a2, %lo(bss_C80)($at)
/* 1330 */ jr     $ra
/* 1334 */ nop

# Opens the message box with a line of game text at a position.
# export 13
glabel hudShowMessage
/* 1338 */ lui    $gp, 0x0
/* 133C */ ori    $gp, $gp, 0x0
/* 1340 */ nop
/* 1344 */ addiu  $sp, $sp, -0x20
/* 1348 */ sw     $ra, 0x1C($sp)
/* 134C */ sw     $gp, 0x18($sp)
/* 1350 */ sw     $a1, 0x24($sp)
/* 1354 */ sw     $a2, 0x28($sp)
/* 1358 */ or     $a3, $a0, $zero
/* 135C */ lw     $t6, GOT_bss($gp)
/* 1360 */ lw     $t6, %lo(bss_C30)($t6)
/* 1364 */ bnel   $t6, $zero, .L13E8
/* 1368 */ lw     $ra, 0x1C($sp)
/* 136C */ lw     $at, GOT_bss($gp)
/* 1370 */ lw     $t8, GOT_gDLL_gametext($gp)
/* 1374 */ lui    $t7, 0x4
/* 1378 */ sw     $t7, %lo(bss_5B4)($at)
/* 137C */ lw     $at, GOT_bss($gp)
/* 1380 */ lw     $t8, 0x0($t8)
/* 1384 */ andi   $a0, $a3, 0xFFFF
/* 1388 */ sw     $zero, %lo(bss_5BC)($at)
/* 138C */ lw     $t9, 0x0($t8)
/* 1390 */ lw     $t9, 0x14($t9)  # gDLL_gametext[4]
/* 1394 */ jalr   $t9
/* 1398 */ nop
/* 139C */ lw     $gp, 0x18($sp)
/* 13A0 */ addiu  $t0, $zero, 0x1
/* 13A4 */ lw     $t1, 0x24($sp)
/* 13A8 */ lw     $at, GOT_bss($gp)
/* 13AC */ lw     $t2, 0x28($sp)
/* 13B0 */ lw     $t3, GOT_data($gp)
/* 13B4 */ sw     $v0, %lo(bss_C30)($at)
/* 13B8 */ lw     $at, GOT_bss($gp)
/* 13BC */ lh     $t3, %lo(data_50)($t3)
/* 13C0 */ sh     $zero, %lo(bss_C2E)($at)
/* 13C4 */ lw     $at, GOT_data($gp)
/* 13C8 */ sb     $t0, %lo(data_48)($at)
/* 13CC */ lw     $at, GOT_data($gp)
/* 13D0 */ sh     $t1, %lo(data_58)($at)
/* 13D4 */ lw     $at, GOT_data($gp)
/* 13D8 */ sh     $t2, %lo(data_54)($at)
/* 13DC */ lw     $at, GOT_bss($gp)
/* 13E0 */ sh     $t3, %lo(bss_C2C)($at)
/* 13E4 */ lw     $ra, 0x1C($sp)
.L13E8:
/* 13E8 */ addiu  $sp, $sp, 0x20
/* 13EC */ jr     $ra
/* 13F0 */ nop

# Closes the message box.
# export 14
glabel hudHideMessage
/* 13F4 */ lui    $gp, 0x0
/* 13F8 */ ori    $gp, $gp, 0x0
/* 13FC */ nop
/* 1400 */ lw     $at, GOT_data($gp)
/* 1404 */ sb     $zero, %lo(data_48)($at)
/* 1408 */ jr     $ra
/* 140C */ nop

# Fades the message box and reveals its text.
glabel hudUpdateMessage
/* 1410 */ lui    $gp, 0x0
/* 1414 */ ori    $gp, $gp, 0x0
/* 1418 */ nop
/* 141C */ addiu  $sp, $sp, -0x30
/* 1420 */ sw     $ra, 0x2C($sp)
/* 1424 */ sw     $gp, 0x28($sp)
/* 1428 */ lw     $t6, GOT_data($gp)
/* 142C */ lb     $t6, %lo(data_48)($t6)
/* 1430 */ beqz   $t6, .L14A8
/* 1434 */ nop
/* 1438 */ lw     $v0, GOT_data($gp)
/* 143C */ lw     $v1, GOT_D_8008C950($gp)
/* 1440 */ addiu  $t0, $zero, 0xA0
/* 1444 */ addiu  $v0, $v0, %lo(data_5C)
/* 1448 */ lbu    $v1, 0x0($v1)
/* 144C */ lh     $t8, 0x0($v0)
/* 1450 */ addiu  $t4, $zero, 0xFF
/* 1454 */ sll    $t7, $v1, 3
/* 1458 */ addu   $t9, $t8, $t7
/* 145C */ sh     $t9, 0x0($v0)
/* 1460 */ lh     $a0, 0x0($v0)
/* 1464 */ or     $v1, $t7, $zero
/* 1468 */ slti   $at, $a0, 0xA1
/* 146C */ bnez   $at, .L147C
/* 1470 */ nop
/* 1474 */ sh     $t0, 0x0($v0)
/* 1478 */ lh     $a0, 0x0($v0)
.L147C:
/* 147C */ lw     $v0, GOT_data($gp)
/* 1480 */ addiu  $v0, $v0, %lo(data_60)
/* 1484 */ lh     $t1, 0x0($v0)
/* 1488 */ addu   $t2, $t1, $v1
/* 148C */ sh     $t2, 0x0($v0)
/* 1490 */ lh     $t3, 0x0($v0)
/* 1494 */ slti   $at, $t3, 0x100
/* 1498 */ bnez   $at, .L14FC
/* 149C */ nop
/* 14A0 */ b      .L14FC
/* 14A4 */ sh     $t4, 0x0($v0)
.L14A8:
/* 14A8 */ lw     $v0, GOT_data($gp)
/* 14AC */ lw     $t6, GOT_D_8008C950($gp)
/* 14B0 */ addiu  $v0, $v0, %lo(data_60)
/* 14B4 */ lbu    $t6, 0x0($t6)
/* 14B8 */ lh     $t5, 0x0($v0)
/* 14BC */ sll    $t7, $t6, 3
/* 14C0 */ subu   $t8, $t5, $t7
/* 14C4 */ sh     $t8, 0x0($v0)
/* 14C8 */ lh     $v1, 0x0($v0)
/* 14CC */ bgez   $v1, .L14DC
/* 14D0 */ nop
/* 14D4 */ sh     $zero, 0x0($v0)
/* 14D8 */ lh     $v1, 0x0($v0)
.L14DC:
/* 14DC */ lw     $v0, GOT_data($gp)
/* 14E0 */ addiu  $v0, $v0, %lo(data_5C)
/* 14E4 */ lh     $a0, 0x0($v0)
/* 14E8 */ slt    $at, $v1, $a0
/* 14EC */ beqz   $at, .L14FC
/* 14F0 */ nop
/* 14F4 */ sh     $v1, 0x0($v0)
/* 14F8 */ lh     $a0, 0x0($v0)
.L14FC:
/* 14FC */ bnez   $a0, .L1530
/* 1500 */ nop
/* 1504 */ lw     $a0, GOT_bss($gp)
/* 1508 */ lw     $a0, %lo(bss_C30)($a0)
/* 150C */ beql   $a0, $zero, .L1608
/* 1510 */ lw     $ra, 0x2C($sp)
/* 1514 */ lw     $t9, GOT_mmFree($gp)
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $gp, 0x28($sp)
/* 1524 */ lw     $at, GOT_bss($gp)
/* 1528 */ b      .L1604
/* 152C */ sw     $zero, %lo(bss_C30)($at)
.L1530:
/* 1530 */ lw     $t9, GOT_texAnimate($gp)
/* 1534 */ lw     $a0, GOT_bss($gp)
/* 1538 */ lw     $a1, GOT_bss($gp)
/* 153C */ lw     $a2, GOT_bss($gp)
/* 1540 */ lw     $a0, %lo(bss_5A0)($a0)
/* 1544 */ addiu  $a1, $a1, %lo(bss_5B4)
/* 1548 */ jalr   $t9
/* 154C */ addiu  $a2, $a2, %lo(bss_5BC)
/* 1550 */ lw     $gp, 0x28($sp)
/* 1554 */ lw     $t9, GOT_bss($gp)
/* 1558 */ lw     $t9, %lo(bss_C50)($t9)
/* 155C */ andi   $t0, $t9, 0x8000
/* 1560 */ beql   $t0, $zero, .L1608
/* 1564 */ lw     $ra, 0x2C($sp)
/* 1568 */ lw     $v1, GOT_bss($gp)
/* 156C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1570 */ sw     $zero, 0x10($sp)
/* 1574 */ addiu  $v1, $v1, %lo(bss_C2E)
/* 1578 */ lh     $t1, 0x0($v1)
/* 157C */ sw     $zero, 0x14($sp)
/* 1580 */ sw     $zero, 0x18($sp)
/* 1584 */ addiu  $t2, $t1, 0x3
/* 1588 */ sh     $t2, 0x0($v1)
/* 158C */ lw     $t3, 0x0($t3)
/* 1590 */ or     $a0, $zero, $zero
/* 1594 */ addiu  $a1, $zero, 0x5D5
/* 1598 */ lw     $t4, 0x0($t3)
/* 159C */ addiu  $a2, $zero, 0x7F
/* 15A0 */ or     $a3, $zero, $zero
/* 15A4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 15A8 */ jalr   $t9
/* 15AC */ nop
/* 15B0 */ lw     $gp, 0x28($sp)
/* 15B4 */ lw     $t6, GOT_bss($gp)
/* 15B8 */ lw     $v1, GOT_bss($gp)
/* 15BC */ lw     $t6, %lo(bss_C30)($t6)
/* 15C0 */ addiu  $v1, $v1, %lo(bss_C2E)
/* 15C4 */ lh     $v0, 0x0($v1)
/* 15C8 */ lbu    $t5, 0x0($t6)
/* 15CC */ slt    $at, $v0, $t5
/* 15D0 */ beqz   $at, .L15F4
/* 15D4 */ nop
/* 15D8 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 15DC */ or     $a0, $zero, $zero
/* 15E0 */ ori    $a1, $zero, 0x8000
/* 15E4 */ jalr   $t9
/* 15E8 */ nop
/* 15EC */ b      .L1604
/* 15F0 */ lw     $gp, 0x28($sp)
.L15F4:
/* 15F4 */ lw     $at, GOT_data($gp)
/* 15F8 */ addiu  $t7, $v0, -0x3
/* 15FC */ sh     $t7, 0x0($v1)
/* 1600 */ sb     $zero, %lo(data_48)($at)
.L1604:
/* 1604 */ lw     $ra, 0x2C($sp)
.L1608:
/* 1608 */ addiu  $sp, $sp, 0x30
/* 160C */ jr     $ra
/* 1610 */ nop

# Draws the frame and the text of the message box.
glabel hudDrawMessage
/* 1614 */ lui    $gp, 0x0
/* 1618 */ ori    $gp, $gp, 0x0
/* 161C */ nop
/* 1620 */ addiu  $sp, $sp, -0x130
/* 1624 */ sw     $ra, 0x4C($sp)
/* 1628 */ sw     $fp, 0x48($sp)
/* 162C */ sw     $gp, 0x44($sp)
/* 1630 */ sw     $s7, 0x40($sp)
/* 1634 */ sw     $s6, 0x3C($sp)
/* 1638 */ sw     $s5, 0x38($sp)
/* 163C */ sw     $s4, 0x34($sp)
/* 1640 */ sw     $s3, 0x30($sp)
/* 1644 */ sw     $s2, 0x2C($sp)
/* 1648 */ sw     $s1, 0x28($sp)
/* 164C */ sw     $s0, 0x24($sp)
/* 1650 */ sw     $a0, 0x130($sp)
/* 1654 */ sw     $a1, 0x134($sp)
/* 1658 */ sw     $a2, 0x138($sp)
/* 165C */ lw     $t6, GOT_data($gp)
/* 1660 */ lw     $t7, 0x130($sp)
/* 1664 */ lh     $t6, %lo(data_5C)($t6)
/* 1668 */ beql   $t6, $zero, .L1FC0
/* 166C */ lw     $ra, 0x4C($sp)
/* 1670 */ lw     $t8, 0x0($t7)
/* 1674 */ lui    $t9, 0xFC11
/* 1678 */ ori    $t9, $t9, 0x9623
/* 167C */ sw     $t8, 0x114($sp)
/* 1680 */ lui    $t6, 0xFF2F
/* 1684 */ ori    $t6, $t6, 0xFFFF
/* 1688 */ sw     $t6, 0x4($t8)
/* 168C */ sw     $t9, 0x0($t8)
/* 1690 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1694 */ addiu  $a0, $sp, 0x114
/* 1698 */ jalr   $t9
/* 169C */ nop
/* 16A0 */ lw     $gp, 0x44($sp)
/* 16A4 */ lw     $t7, 0x114($sp)
/* 16A8 */ lui    $t9, 0xEF00
/* 16AC */ lui    $t8, 0x50
/* 16B0 */ ori    $t8, $t8, 0x4240
/* 16B4 */ ori    $t9, $t9, 0xC00
/* 16B8 */ sw     $t9, 0x0($t7)
/* 16BC */ sw     $t8, 0x4($t7)
/* 16C0 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 16C4 */ addiu  $a0, $sp, 0x114
/* 16C8 */ jalr   $t9
/* 16CC */ nop
/* 16D0 */ lw     $gp, 0x44($sp)
/* 16D4 */ lw     $t6, 0x114($sp)
/* 16D8 */ lui    $t7, 0x20
/* 16DC */ ori    $t7, $t7, 0x4
/* 16E0 */ lui    $t9, 0xD900
/* 16E4 */ sw     $t9, 0x0($t6)
/* 16E8 */ sw     $t7, 0x4($t6)
/* 16EC */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 16F0 */ addiu  $a0, $sp, 0x114
/* 16F4 */ jalr   $t9
/* 16F8 */ nop
/* 16FC */ lw     $gp, 0x44($sp)
/* 1700 */ addiu  $a0, $sp, 0x114
/* 1704 */ addiu  $a1, $zero, 0xFF
/* 1708 */ lw     $t8, GOT_data($gp)
/* 170C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1710 */ addiu  $a2, $zero, 0xFF
/* 1714 */ lh     $t8, %lo(data_5C)($t8)
/* 1718 */ addiu  $a3, $zero, 0xFF
/* 171C */ jalr   $t9
/* 1720 */ sw     $t8, 0x10($sp)
/* 1724 */ lw     $gp, 0x44($sp)
/* 1728 */ addiu  $a0, $sp, 0x114
/* 172C */ or     $a2, $zero, $zero
/* 1730 */ lw     $s4, GOT_data($gp)
/* 1734 */ lw     $t8, GOT_bss($gp)
/* 1738 */ lw     $s5, GOT_data($gp)
/* 173C */ lh     $s4, %lo(data_58)($s4)
/* 1740 */ lh     $t8, %lo(bss_C2C)($t8)
/* 1744 */ lw     $s3, GOT_data($gp)
/* 1748 */ sll    $t9, $s4, 2
/* 174C */ or     $s4, $t9, $zero
/* 1750 */ sll    $t9, $t8, 2
/* 1754 */ sw     $t9, 0x120($sp)
/* 1758 */ lw     $t9, GOT_text($gp)
/* 175C */ lh     $s5, %lo(data_4C)($s5)
/* 1760 */ lh     $s3, %lo(data_54)($s3)
/* 1764 */ lw     $a1, GOT_bss($gp)
/* 1768 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 176C */ sll    $t6, $s5, 2
/* 1770 */ sll    $t7, $s3, 2
/* 1774 */ addiu  $s5, $t6, -0x40
/* 1778 */ or     $s3, $t7, $zero
/* 177C */ jalr   $t9
/* 1780 */ lw     $a1, %lo(bss_5E0)($a1)
/* 1784 */ lw     $gp, 0x44($sp)
/* 1788 */ lui    $s6, 0xE100
/* 178C */ lui    $s7, 0xF100
/* 1790 */ lw     $fp, GOT_D_80092A90($gp)
/* 1794 */ lw     $v0, 0x114($sp)
/* 1798 */ addu   $s0, $s4, $s5
/* 179C */ lw     $t9, 0x120($sp)
/* 17A0 */ andi   $t1, $s0, 0xFFF
/* 17A4 */ sll    $t8, $t1, 12
/* 17A8 */ lui    $at, 0xE400
/* 17AC */ subu   $s1, $s4, $s5
/* 17B0 */ addiu  $t7, $v0, 0x8
/* 17B4 */ sw     $t7, 0x114($sp)
/* 17B8 */ andi   $s2, $s1, 0xFFF
/* 17BC */ or     $t6, $t8, $at
/* 17C0 */ or     $t1, $t8, $zero
/* 17C4 */ addu   $t2, $s3, $t9
/* 17C8 */ andi   $t0, $t2, 0xFFF
/* 17CC */ sll    $t8, $s2, 12
/* 17D0 */ andi   $t3, $s3, 0xFFF
/* 17D4 */ or     $t9, $t8, $t3
/* 17D8 */ or     $t7, $t6, $t0
/* 17DC */ or     $s2, $t8, $zero
/* 17E0 */ sw     $t7, 0x0($v0)
/* 17E4 */ sw     $t9, 0x4($v0)
/* 17E8 */ lw     $t6, 0x114($sp)
/* 17EC */ addiu  $a0, $sp, 0x114
/* 17F0 */ or     $a2, $zero, $zero
/* 17F4 */ addiu  $t7, $t6, 0x8
/* 17F8 */ sw     $t7, 0x114($sp)
/* 17FC */ sw     $zero, 0x4($t6)
/* 1800 */ sw     $s6, 0x0($t6)
/* 1804 */ lw     $t8, 0x114($sp)
/* 1808 */ lui    $t6, 0x400
/* 180C */ ori    $t6, $t6, 0x400
/* 1810 */ addiu  $t9, $t8, 0x8
/* 1814 */ sw     $t9, 0x114($sp)
/* 1818 */ sw     $t6, 0x4($t8)
/* 181C */ sw     $s7, 0x0($t8)
/* 1820 */ lw     $t8, 0x0($fp)
/* 1824 */ addiu  $t7, $zero, 0x1
/* 1828 */ lw     $t9, GOT_text($gp)
/* 182C */ sb     $t7, 0x28($t8)
/* 1830 */ lw     $a1, GOT_bss($gp)
/* 1834 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 1838 */ sw     $t3, 0x68($sp)
/* 183C */ sw     $t2, 0x74($sp)
/* 1840 */ sw     $t1, 0x7C($sp)
/* 1844 */ sw     $t0, 0x78($sp)
/* 1848 */ jalr   $t9
/* 184C */ lw     $a1, %lo(bss_5DC)($a1)
/* 1850 */ lw     $gp, 0x44($sp)
/* 1854 */ lw     $t0, 0x78($sp)
/* 1858 */ lw     $t1, 0x7C($sp)
/* 185C */ addiu  $s4, $zero, 0x1
/* 1860 */ lw     $v0, 0x114($sp)
/* 1864 */ lui    $at, 0xE400
/* 1868 */ or     $t7, $s2, $at
/* 186C */ addiu  $t6, $v0, 0x8
/* 1870 */ sw     $t6, 0x114($sp)
/* 1874 */ or     $t8, $t7, $t0
/* 1878 */ sw     $t8, 0x0($v0)
/* 187C */ lw     $t7, 0x68($sp)
/* 1880 */ addiu  $a1, $s1, -0x40
/* 1884 */ andi   $t9, $a1, 0xFFF
/* 1888 */ sll    $t6, $t9, 12
/* 188C */ or     $t8, $t6, $t7
/* 1890 */ sw     $t8, 0x4($v0)
/* 1894 */ lw     $t9, 0x114($sp)
/* 1898 */ addiu  $a3, $s0, 0x40
/* 189C */ lui    $at, 0xE400
/* 18A0 */ addiu  $t6, $t9, 0x8
/* 18A4 */ sw     $t6, 0x114($sp)
/* 18A8 */ sw     $zero, 0x4($t9)
/* 18AC */ sw     $s6, 0x0($t9)
/* 18B0 */ lw     $t7, 0x114($sp)
/* 18B4 */ lui    $t9, 0x400
/* 18B8 */ ori    $t9, $t9, 0x400
/* 18BC */ addiu  $t8, $t7, 0x8
/* 18C0 */ sw     $t8, 0x114($sp)
/* 18C4 */ sw     $t9, 0x4($t7)
/* 18C8 */ sw     $s7, 0x0($t7)
/* 18CC */ lw     $t6, 0x0($fp)
/* 18D0 */ andi   $t9, $a3, 0xFFF
/* 18D4 */ addiu  $s0, $s0, 0x40
/* 18D8 */ sb     $s4, 0x28($t6)
/* 18DC */ lw     $t2, 0x114($sp)
/* 18E0 */ sll    $t6, $t9, 12
/* 18E4 */ or     $t7, $t6, $at
/* 18E8 */ addiu  $t8, $t2, 0x8
/* 18EC */ sw     $t8, 0x114($sp)
/* 18F0 */ or     $t8, $t7, $t0
/* 18F4 */ sw     $a1, 0x64($sp)
/* 18F8 */ sw     $t8, 0x0($t2)
/* 18FC */ lw     $t9, 0x68($sp)
/* 1900 */ addiu  $s1, $s1, -0x40
/* 1904 */ addiu  $a3, $a3, 0x40
/* 1908 */ or     $t6, $t1, $t9
/* 190C */ sw     $t6, 0x4($t2)
/* 1910 */ lw     $t7, 0x114($sp)
/* 1914 */ addiu  $t8, $t7, 0x8
/* 1918 */ sw     $t8, 0x114($sp)
/* 191C */ lui    $t9, 0x1E0
/* 1920 */ sw     $t9, 0x4($t7)
/* 1924 */ sw     $s6, 0x0($t7)
/* 1928 */ lw     $t6, 0x114($sp)
/* 192C */ lui    $t8, 0xFC00
/* 1930 */ ori    $t8, $t8, 0x400
/* 1934 */ addiu  $t7, $t6, 0x8
/* 1938 */ sw     $t7, 0x114($sp)
/* 193C */ sw     $t8, 0x4($t6)
/* 1940 */ sw     $s7, 0x0($t6)
/* 1944 */ lw     $t9, 0x0($fp)
/* 1948 */ lw     $a1, GOT_bss($gp)
/* 194C */ addiu  $a0, $sp, 0x114
/* 1950 */ sb     $s4, 0x28($t9)
/* 1954 */ lw     $t6, 0x64($sp)
/* 1958 */ lw     $t9, GOT_text($gp)
/* 195C */ sw     $a3, 0x60($sp)
/* 1960 */ addiu  $t7, $t6, -0x40
/* 1964 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 1968 */ sw     $t7, 0x64($sp)
/* 196C */ or     $a2, $zero, $zero
/* 1970 */ jalr   $t9
/* 1974 */ lw     $a1, %lo(bss_5E4)($a1)
/* 1978 */ lw     $gp, 0x44($sp)
/* 197C */ addiu  $t8, $zero, 0x80
/* 1980 */ sw     $t8, 0x10($sp)
/* 1984 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1988 */ addiu  $a0, $sp, 0x114
/* 198C */ addiu  $a1, $zero, 0xFF
/* 1990 */ addiu  $a2, $zero, 0x80
/* 1994 */ jalr   $t9
/* 1998 */ addiu  $a3, $zero, 0x80
/* 199C */ lw     $gp, 0x44($sp)
/* 19A0 */ lw     $v0, 0x114($sp)
/* 19A4 */ andi   $t1, $s0, 0xFFF
/* 19A8 */ sll    $t7, $t1, 12
/* 19AC */ lui    $at, 0xE400
/* 19B0 */ addiu  $t8, $s3, 0x20
/* 19B4 */ addiu  $t6, $v0, 0x8
/* 19B8 */ sw     $t6, 0x114($sp)
/* 19BC */ andi   $t9, $t8, 0xFFF
/* 19C0 */ or     $s5, $t7, $at
/* 19C4 */ or     $t6, $s5, $t9
/* 19C8 */ sw     $t6, 0x0($v0)
/* 19CC */ lw     $t8, 0x68($sp)
/* 19D0 */ or     $t1, $t7, $zero
/* 19D4 */ andi   $s2, $s1, 0xFFF
/* 19D8 */ sll    $t7, $s2, 12
/* 19DC */ or     $t9, $t7, $t8
/* 19E0 */ or     $s2, $t7, $zero
/* 19E4 */ sw     $t9, 0x4($v0)
/* 19E8 */ lw     $t6, 0x114($sp)
/* 19EC */ addiu  $t8, $zero, 0xE0
/* 19F0 */ addiu  $a0, $sp, 0x114
/* 19F4 */ addiu  $t7, $t6, 0x8
/* 19F8 */ sw     $t7, 0x114($sp)
/* 19FC */ sw     $t8, 0x4($t6)
/* 1A00 */ sw     $s6, 0x0($t6)
/* 1A04 */ lw     $t9, 0x114($sp)
/* 1A08 */ lui    $t7, 0x400
/* 1A0C */ ori    $t7, $t7, 0xFC00
/* 1A10 */ addiu  $t6, $t9, 0x8
/* 1A14 */ sw     $t6, 0x114($sp)
/* 1A18 */ sw     $t7, 0x4($t9)
/* 1A1C */ sw     $s7, 0x0($t9)
/* 1A20 */ lw     $t8, 0x0($fp)
/* 1A24 */ addiu  $a1, $zero, 0xFF
/* 1A28 */ addiu  $a2, $zero, 0xFF
/* 1A2C */ sb     $s4, 0x28($t8)
/* 1A30 */ lw     $t2, 0x114($sp)
/* 1A34 */ lw     $v0, 0x74($sp)
/* 1A38 */ addiu  $t6, $t2, 0x8
/* 1A3C */ sw     $t6, 0x114($sp)
/* 1A40 */ addiu  $v0, $v0, -0x18
/* 1A44 */ addiu  $t7, $v0, 0x20
/* 1A48 */ andi   $t8, $t7, 0xFFF
/* 1A4C */ andi   $t6, $v0, 0xFFF
/* 1A50 */ or     $t7, $s2, $t6
/* 1A54 */ or     $t9, $s5, $t8
/* 1A58 */ sw     $t9, 0x0($t2)
/* 1A5C */ sw     $t7, 0x4($t2)
/* 1A60 */ lw     $t8, 0x114($sp)
/* 1A64 */ addiu  $t9, $t8, 0x8
/* 1A68 */ sw     $t9, 0x114($sp)
/* 1A6C */ sw     $zero, 0x4($t8)
/* 1A70 */ sw     $s6, 0x0($t8)
/* 1A74 */ lw     $t6, 0x114($sp)
/* 1A78 */ lui    $t8, 0x400
/* 1A7C */ ori    $t8, $t8, 0x400
/* 1A80 */ addiu  $t7, $t6, 0x8
/* 1A84 */ sw     $t7, 0x114($sp)
/* 1A88 */ sw     $t8, 0x4($t6)
/* 1A8C */ sw     $s7, 0x0($t6)
/* 1A90 */ lw     $t9, 0x0($fp)
/* 1A94 */ lw     $t6, GOT_data($gp)
/* 1A98 */ addiu  $a3, $zero, 0xFF
/* 1A9C */ sb     $s4, 0x28($t9)
/* 1AA0 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1AA4 */ lh     $t6, %lo(data_5C)($t6)
/* 1AA8 */ sw     $t1, 0x7C($sp)
/* 1AAC */ jalr   $t9
/* 1AB0 */ sw     $t6, 0x10($sp)
/* 1AB4 */ lw     $gp, 0x44($sp)
/* 1AB8 */ addiu  $a0, $sp, 0x114
/* 1ABC */ or     $a2, $zero, $zero
/* 1AC0 */ lw     $t9, GOT_text($gp)
/* 1AC4 */ lw     $a1, GOT_bss($gp)
/* 1AC8 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 1ACC */ jalr   $t9
/* 1AD0 */ lw     $a1, %lo(bss_5D8)($a1)
/* 1AD4 */ lw     $gp, 0x44($sp)
/* 1AD8 */ lw     $t1, 0x7C($sp)
/* 1ADC */ lw     $v1, 0x114($sp)
/* 1AE0 */ addiu  $v0, $s3, -0x2C
/* 1AE4 */ addiu  $t9, $v0, 0x40
/* 1AE8 */ addiu  $t8, $v1, 0x8
/* 1AEC */ sw     $t8, 0x114($sp)
/* 1AF0 */ andi   $t6, $t9, 0xFFF
/* 1AF4 */ andi   $s1, $v0, 0xFFF
/* 1AF8 */ or     $t8, $s2, $s1
/* 1AFC */ or     $t7, $s5, $t6
/* 1B00 */ sw     $t7, 0x0($v1)
/* 1B04 */ sw     $t8, 0x4($v1)
/* 1B08 */ lw     $t9, 0x114($sp)
/* 1B0C */ addiu  $t7, $zero, 0x1FF
/* 1B10 */ addiu  $a0, $sp, 0x114
/* 1B14 */ addiu  $t6, $t9, 0x8
/* 1B18 */ sw     $t6, 0x114($sp)
/* 1B1C */ sw     $t7, 0x4($t9)
/* 1B20 */ sw     $s6, 0x0($t9)
/* 1B24 */ lw     $t8, 0x114($sp)
/* 1B28 */ lui    $t6, 0x400
/* 1B2C */ ori    $t6, $t6, 0xFC00
/* 1B30 */ addiu  $t9, $t8, 0x8
/* 1B34 */ sw     $t9, 0x114($sp)
/* 1B38 */ sw     $t6, 0x4($t8)
/* 1B3C */ sw     $s7, 0x0($t8)
/* 1B40 */ lw     $t7, 0x0($fp)
/* 1B44 */ lw     $t9, GOT_text($gp)
/* 1B48 */ lw     $a1, GOT_bss($gp)
/* 1B4C */ sb     $s4, 0x28($t7)
/* 1B50 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 1B54 */ sw     $t1, 0x7C($sp)
/* 1B58 */ or     $a2, $zero, $zero
/* 1B5C */ jalr   $t9
/* 1B60 */ lw     $a1, %lo(bss_5D8)($a1)
/* 1B64 */ lw     $gp, 0x44($sp)
/* 1B68 */ lw     $s0, 0x74($sp)
/* 1B6C */ lw     $v0, 0x114($sp)
/* 1B70 */ addiu  $a0, $sp, 0x114
/* 1B74 */ addiu  $s0, $s0, -0x10
/* 1B78 */ addiu  $t3, $s0, 0x40
/* 1B7C */ addiu  $t9, $v0, 0x8
/* 1B80 */ sw     $t9, 0x114($sp)
/* 1B84 */ andi   $t6, $t3, 0xFFF
/* 1B88 */ andi   $t4, $s0, 0xFFF
/* 1B8C */ or     $t8, $s2, $t4
/* 1B90 */ or     $t7, $s5, $t6
/* 1B94 */ sw     $t7, 0x0($v0)
/* 1B98 */ sw     $t8, 0x4($v0)
/* 1B9C */ lw     $t9, 0x114($sp)
/* 1BA0 */ or     $t3, $t6, $zero
/* 1BA4 */ addiu  $t6, $t9, 0x8
/* 1BA8 */ sw     $t6, 0x114($sp)
/* 1BAC */ addiu  $t7, $zero, 0x1FF
/* 1BB0 */ sw     $t7, 0x4($t9)
/* 1BB4 */ sw     $s6, 0x0($t9)
/* 1BB8 */ lw     $t8, 0x114($sp)
/* 1BBC */ lui    $t6, 0x400
/* 1BC0 */ ori    $t6, $t6, 0xFC00
/* 1BC4 */ addiu  $t9, $t8, 0x8
/* 1BC8 */ sw     $t9, 0x114($sp)
/* 1BCC */ sw     $t6, 0x4($t8)
/* 1BD0 */ sw     $s7, 0x0($t8)
/* 1BD4 */ lw     $t7, 0x0($fp)
/* 1BD8 */ lw     $t9, GOT_text($gp)
/* 1BDC */ lw     $a1, GOT_bss($gp)
/* 1BE0 */ sb     $s4, 0x28($t7)
/* 1BE4 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 1BE8 */ sw     $t4, 0x54($sp)
/* 1BEC */ sw     $t3, 0x58($sp)
/* 1BF0 */ or     $a2, $zero, $zero
/* 1BF4 */ jalr   $t9
/* 1BF8 */ lw     $a1, %lo(bss_5D4)($a1)
/* 1BFC */ lw     $gp, 0x44($sp)
/* 1C00 */ lw     $t1, 0x7C($sp)
/* 1C04 */ lw     $t3, 0x58($sp)
/* 1C08 */ lw     $t4, 0x54($sp)
/* 1C0C */ lw     $v0, 0x114($sp)
/* 1C10 */ lui    $at, 0xE400
/* 1C14 */ addiu  $v1, $s3, 0x14
/* 1C18 */ andi   $t6, $v1, 0xFFF
/* 1C1C */ or     $a2, $s2, $at
/* 1C20 */ addiu  $t9, $v0, 0x8
/* 1C24 */ sw     $t9, 0x114($sp)
/* 1C28 */ or     $t7, $a2, $t6
/* 1C2C */ sw     $t7, 0x0($v0)
/* 1C30 */ lw     $a3, 0x64($sp)
/* 1C34 */ or     $v1, $t6, $zero
/* 1C38 */ addiu  $t9, $zero, 0x1FF
/* 1C3C */ andi   $t8, $a3, 0xFFF
/* 1C40 */ sll    $a3, $t8, 12
/* 1C44 */ or     $t6, $a3, $s1
/* 1C48 */ sw     $t6, 0x4($v0)
/* 1C4C */ lw     $t7, 0x114($sp)
/* 1C50 */ addiu  $t8, $t7, 0x8
/* 1C54 */ sw     $t8, 0x114($sp)
/* 1C58 */ sw     $t9, 0x4($t7)
/* 1C5C */ sw     $s6, 0x0($t7)
/* 1C60 */ lw     $t6, 0x114($sp)
/* 1C64 */ lui    $t8, 0x400
/* 1C68 */ ori    $t8, $t8, 0xFC00
/* 1C6C */ addiu  $t7, $t6, 0x8
/* 1C70 */ sw     $t7, 0x114($sp)
/* 1C74 */ sw     $t8, 0x4($t6)
/* 1C78 */ sw     $s7, 0x0($t6)
/* 1C7C */ lw     $t9, 0x0($fp)
/* 1C80 */ lui    $at, 0xE400
/* 1C84 */ lui    $t5, 0x1E0
/* 1C88 */ sb     $s4, 0x28($t9)
/* 1C8C */ lw     $t2, 0x114($sp)
/* 1C90 */ lw     $t0, 0x60($sp)
/* 1C94 */ lui    $ra, 0xFC00
/* 1C98 */ addiu  $t7, $t2, 0x8
/* 1C9C */ andi   $t8, $t0, 0xFFF
/* 1CA0 */ sll    $t9, $t8, 12
/* 1CA4 */ sw     $t7, 0x114($sp)
/* 1CA8 */ or     $t0, $t9, $at
/* 1CAC */ or     $t7, $t0, $v1
/* 1CB0 */ or     $t8, $t1, $s1
/* 1CB4 */ ori    $ra, $ra, 0xFC00
/* 1CB8 */ ori    $t5, $t5, 0x1FF
/* 1CBC */ sw     $t8, 0x4($t2)
/* 1CC0 */ sw     $t7, 0x0($t2)
/* 1CC4 */ lw     $t9, 0x114($sp)
/* 1CC8 */ addiu  $a1, $zero, 0xFF
/* 1CCC */ addiu  $t6, $t9, 0x8
/* 1CD0 */ sw     $t6, 0x114($sp)
/* 1CD4 */ sw     $t5, 0x4($t9)
/* 1CD8 */ sw     $s6, 0x0($t9)
/* 1CDC */ lw     $t7, 0x114($sp)
/* 1CE0 */ addiu  $t8, $t7, 0x8
/* 1CE4 */ sw     $t8, 0x114($sp)
/* 1CE8 */ sw     $ra, 0x4($t7)
/* 1CEC */ sw     $s7, 0x0($t7)
/* 1CF0 */ lw     $t9, 0x0($fp)
/* 1CF4 */ sb     $s4, 0x28($t9)
/* 1CF8 */ lw     $a0, 0x114($sp)
/* 1CFC */ lw     $t8, 0x74($sp)
/* 1D00 */ addiu  $t7, $a0, 0x8
/* 1D04 */ sw     $t7, 0x114($sp)
/* 1D08 */ addiu  $t9, $t8, 0x30
/* 1D0C */ andi   $t6, $t9, 0xFFF
/* 1D10 */ andi   $t8, $s0, 0xFFF
/* 1D14 */ or     $t9, $a3, $t8
/* 1D18 */ or     $t7, $a2, $t6
/* 1D1C */ sw     $t7, 0x0($a0)
/* 1D20 */ sw     $t9, 0x4($a0)
/* 1D24 */ lw     $t6, 0x114($sp)
/* 1D28 */ addiu  $t8, $zero, 0x1FF
/* 1D2C */ addiu  $t7, $t6, 0x8
/* 1D30 */ sw     $t7, 0x114($sp)
/* 1D34 */ sw     $t8, 0x4($t6)
/* 1D38 */ sw     $s6, 0x0($t6)
/* 1D3C */ lw     $t9, 0x114($sp)
/* 1D40 */ lui    $t7, 0x400
/* 1D44 */ ori    $t7, $t7, 0xFC00
/* 1D48 */ addiu  $t6, $t9, 0x8
/* 1D4C */ sw     $t6, 0x114($sp)
/* 1D50 */ sw     $t7, 0x4($t9)
/* 1D54 */ sw     $s7, 0x0($t9)
/* 1D58 */ lw     $t8, 0x0($fp)
/* 1D5C */ sb     $s4, 0x28($t8)
/* 1D60 */ lw     $t9, 0x114($sp)
/* 1D64 */ or     $t7, $t0, $t3
/* 1D68 */ or     $t8, $t1, $t4
/* 1D6C */ addiu  $t6, $t9, 0x8
/* 1D70 */ sw     $t6, 0x114($sp)
/* 1D74 */ sw     $t8, 0x4($t9)
/* 1D78 */ sw     $t7, 0x0($t9)
/* 1D7C */ lw     $t9, 0x114($sp)
/* 1D80 */ addiu  $s3, $sp, 0x114
/* 1D84 */ addiu  $t6, $t9, 0x8
/* 1D88 */ sw     $t6, 0x114($sp)
/* 1D8C */ sw     $t5, 0x4($t9)
/* 1D90 */ sw     $s6, 0x0($t9)
/* 1D94 */ lw     $t7, 0x114($sp)
/* 1D98 */ addiu  $t8, $t7, 0x8
/* 1D9C */ sw     $t8, 0x114($sp)
/* 1DA0 */ sw     $ra, 0x4($t7)
/* 1DA4 */ sw     $s7, 0x0($t7)
/* 1DA8 */ lw     $t9, 0x0($fp)
/* 1DAC */ addiu  $t6, $zero, 0xFF
/* 1DB0 */ or     $a0, $s3, $zero
/* 1DB4 */ sb     $s4, 0x28($t9)
/* 1DB8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1DBC */ sw     $t6, 0x10($sp)
/* 1DC0 */ addiu  $a2, $zero, 0xFF
/* 1DC4 */ jalr   $t9
/* 1DC8 */ addiu  $a3, $zero, 0xFF
/* 1DCC */ lw     $gp, 0x44($sp)
/* 1DD0 */ or     $a0, $s3, $zero
/* 1DD4 */ sw     $zero, 0x10($sp)
/* 1DD8 */ lw     $s0, GOT_data($gp)
/* 1DDC */ lw     $t9, GOT_bss($gp)
/* 1DE0 */ lw     $t8, GOT_data($gp)
/* 1DE4 */ addiu  $s0, $s0, %lo(data_54)
/* 1DE8 */ lw     $t9, %lo(bss_5BC)($t9)
/* 1DEC */ lh     $t7, 0x0($s0)
/* 1DF0 */ lw     $s1, GOT_data($gp)
/* 1DF4 */ lw     $s2, GOT_data($gp)
/* 1DF8 */ lh     $t8, %lo(data_50)($t8)
/* 1DFC */ sra    $t6, $t9, 8
/* 1E00 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 1E04 */ addiu  $s1, $s1, %lo(data_58)
/* 1E08 */ addiu  $s2, $s2, %lo(data_60)
/* 1E0C */ addu   $a3, $t7, $t8
/* 1E10 */ lh     $t7, 0x0($s2)
/* 1E14 */ lh     $a2, 0x0($s1)
/* 1E18 */ lw     $a1, GOT_bss($gp)
/* 1E1C */ addiu  $a3, $a3, -0x18
/* 1E20 */ sw     $t6, 0x14($sp)
/* 1E24 */ sw     $zero, 0x1C($sp)
/* 1E28 */ sw     $t7, 0x18($sp)
/* 1E2C */ addiu  $a2, $a2, -0x8
/* 1E30 */ jalr   $t9
/* 1E34 */ lw     $a1, %lo(bss_5A0)($a1)
/* 1E38 */ lw     $gp, 0x44($sp)
/* 1E3C */ lh     $a2, 0x0($s0)
/* 1E40 */ lh     $v0, 0x0($s1)
/* 1E44 */ lw     $t8, GOT_bss($gp)
/* 1E48 */ lw     $v1, GOT_data($gp)
/* 1E4C */ addiu  $a0, $zero, 0x3
/* 1E50 */ lh     $t8, %lo(bss_C2C)($t8)
/* 1E54 */ lh     $v1, %lo(data_4C)($v1)
/* 1E58 */ addu   $t9, $a2, $t8
/* 1E5C */ sw     $t9, 0x10($sp)
/* 1E60 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 1E64 */ subu   $a1, $v0, $v1
/* 1E68 */ addu   $a3, $v0, $v1
/* 1E6C */ jalr   $t9
/* 1E70 */ nop
/* 1E74 */ lw     $gp, 0x44($sp)
/* 1E78 */ addiu  $a0, $zero, 0x3
/* 1E7C */ addiu  $a1, $zero, 0x1
/* 1E80 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 1E84 */ jalr   $t9
/* 1E88 */ nop
/* 1E8C */ lw     $gp, 0x44($sp)
/* 1E90 */ addiu  $a0, $zero, 0x3
/* 1E94 */ or     $a1, $zero, $zero
/* 1E98 */ lw     $t9, GOT_fontSetWindowBoxColour($gp)
/* 1E9C */ or     $a2, $zero, $zero
/* 1EA0 */ or     $a3, $zero, $zero
/* 1EA4 */ jalr   $t9
/* 1EA8 */ sw     $zero, 0x10($sp)
/* 1EAC */ lw     $gp, 0x44($sp)
/* 1EB0 */ addiu  $a0, $zero, 0x3
/* 1EB4 */ lw     $t9, GOT_fontClearWindow($gp)
/* 1EB8 */ jalr   $t9
/* 1EBC */ nop
/* 1EC0 */ lw     $gp, 0x44($sp)
/* 1EC4 */ lh     $t7, 0x0($s2)
/* 1EC8 */ addiu  $t6, $zero, 0xFF
/* 1ECC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1ED0 */ sw     $t6, 0x10($sp)
/* 1ED4 */ addiu  $a0, $zero, 0x3
/* 1ED8 */ or     $a1, $zero, $zero
/* 1EDC */ or     $a2, $zero, $zero
/* 1EE0 */ addiu  $a3, $zero, 0xFF
/* 1EE4 */ jalr   $t9
/* 1EE8 */ sw     $t7, 0x14($sp)
/* 1EEC */ lw     $gp, 0x44($sp)
/* 1EF0 */ addiu  $s3, $zero, 0x3
/* 1EF4 */ lw     $s5, GOT_bss($gp)
/* 1EF8 */ lw     $s4, GOT_bss($gp)
/* 1EFC */ addiu  $s5, $s5, %lo(bss_C30)
/* 1F00 */ lw     $s2, 0x0($s5)
/* 1F04 */ addiu  $s4, $s4, %lo(bss_C2E)
/* 1F08 */ lh     $v0, 0x0($s4)
/* 1F0C */ lbu    $t8, 0x0($s2)
/* 1F10 */ or     $s1, $v0, $zero
/* 1F14 */ slt    $at, $v0, $t8
/* 1F18 */ beqz   $at, .L1F94
/* 1F1C */ addiu  $t9, $v0, 0x3
/* 1F20 */ slt    $at, $v0, $t9
/* 1F24 */ beqz   $at, .L1F94
/* 1F28 */ sll    $s0, $v0, 2
/* 1F2C */ lw     $t6, 0x8($s2)
.L1F30:
/* 1F30 */ addiu  $t9, $zero, 0x4
/* 1F34 */ addiu  $t8, $zero, 0x1
/* 1F38 */ addu   $t7, $t6, $s0
/* 1F3C */ lw     $a3, 0x0($t7)
/* 1F40 */ sw     $t9, 0x14($sp)
/* 1F44 */ lw     $t9, GOT_fontAddText($gp)
/* 1F48 */ sw     $t8, 0x10($sp)
/* 1F4C */ addiu  $a0, $zero, 0x3
/* 1F50 */ addiu  $a1, $zero, -0x8000
/* 1F54 */ jalr   $t9
/* 1F58 */ or     $a2, $s3, $zero
/* 1F5C */ lw     $s2, 0x0($s5)
/* 1F60 */ addiu  $s1, $s1, 0x1
/* 1F64 */ addiu  $s0, $s0, 0x4
/* 1F68 */ lbu    $t6, 0x0($s2)
/* 1F6C */ addiu  $s3, $s3, 0x10
/* 1F70 */ lw     $gp, 0x44($sp)
/* 1F74 */ slt    $at, $s1, $t6
/* 1F78 */ beqz   $at, .L1F94
/* 1F7C */ nop
/* 1F80 */ lh     $t7, 0x0($s4)
/* 1F84 */ addiu  $t8, $t7, 0x3
/* 1F88 */ slt    $at, $s1, $t8
/* 1F8C */ bnel   $at, $zero, .L1F30
/* 1F90 */ lw     $t6, 0x8($s2)
.L1F94:
/* 1F94 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 1F98 */ addiu  $a0, $sp, 0x114
/* 1F9C */ lw     $a1, 0x134($sp)
/* 1FA0 */ lw     $a2, 0x138($sp)
/* 1FA4 */ jalr   $t9
/* 1FA8 */ addiu  $a3, $zero, 0x3
/* 1FAC */ lw     $t9, 0x114($sp)
/* 1FB0 */ lw     $t6, 0x130($sp)
/* 1FB4 */ lw     $gp, 0x44($sp)
/* 1FB8 */ sw     $t9, 0x0($t6)
/* 1FBC */ lw     $ra, 0x4C($sp)
.L1FC0:
/* 1FC0 */ lw     $s0, 0x24($sp)
/* 1FC4 */ lw     $s1, 0x28($sp)
/* 1FC8 */ lw     $s2, 0x2C($sp)
/* 1FCC */ lw     $s3, 0x30($sp)
/* 1FD0 */ lw     $s4, 0x34($sp)
/* 1FD4 */ lw     $s5, 0x38($sp)
/* 1FD8 */ lw     $s6, 0x3C($sp)
/* 1FDC */ lw     $s7, 0x40($sp)
/* 1FE0 */ lw     $fp, 0x48($sp)
/* 1FE4 */ jr     $ra
/* 1FE8 */ addiu  $sp, $sp, 0x130

# Moves through the items of the open page and uses one with A.
glabel hudUpdateItemMenu
/* 1FEC */ lui    $gp, 0x0
/* 1FF0 */ ori    $gp, $gp, 0x0
/* 1FF4 */ nop
/* 1FF8 */ addiu  $sp, $sp, -0x50
/* 1FFC */ sw     $ra, 0x2C($sp)
/* 2000 */ sw     $gp, 0x28($sp)
/* 2004 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2008 */ jalr   $t9
/* 200C */ nop
/* 2010 */ lw     $gp, 0x28($sp)
/* 2014 */ sw     $v0, 0x48($sp)
/* 2018 */ beqz   $v0, .L26C8
/* 201C */ sb     $zero, 0x37($sp)
/* 2020 */ lhu    $t6, 0xB0($v0)
/* 2024 */ andi   $t7, $t6, 0x1000
/* 2028 */ beqz   $t7, .L204C
/* 202C */ nop
/* 2030 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2034 */ or     $a0, $zero, $zero
/* 2038 */ addiu  $a1, $zero, 0x7
/* 203C */ jalr   $t9
/* 2040 */ nop
/* 2044 */ b      .L2074
/* 2048 */ lw     $gp, 0x28($sp)
.L204C:
/* 204C */ lw     $v0, GOT_data($gp)
/* 2050 */ lb     $v0, %lo(data_74)($v0)
/* 2054 */ beqz   $v0, .L2074
/* 2058 */ nop
/* 205C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 2060 */ or     $a0, $zero, $zero
/* 2064 */ andi   $a1, $v0, 0xFFFF
/* 2068 */ jalr   $t9
/* 206C */ nop
/* 2070 */ lw     $gp, 0x28($sp)
.L2074:
/* 2074 */ lw     $t8, GOT_bss($gp)
/* 2078 */ lb     $t8, %lo(bss_C48)($t8)
/* 207C */ beqz   $t8, .L2098
/* 2080 */ nop
/* 2084 */ lw     $t9, GOT_bss($gp)
/* 2088 */ lw     $at, GOT_bss($gp)
/* 208C */ lw     $t9, %lo(bss_C54)($t9)
/* 2090 */ b      .L20EC
/* 2094 */ sw     $t9, %lo(bss_C50)($at)
.L2098:
/* 2098 */ lw     $t9, GOT_joyGetPressed($gp)
/* 209C */ or     $a0, $zero, $zero
/* 20A0 */ jalr   $t9
/* 20A4 */ nop
/* 20A8 */ lw     $gp, 0x28($sp)
/* 20AC */ lw     $t4, 0x48($sp)
/* 20B0 */ lw     $at, GOT_bss($gp)
/* 20B4 */ sw     $v0, %lo(bss_C50)($at)
/* 20B8 */ lhu    $t5, 0xB0($t4)
/* 20BC */ andi   $t6, $t5, 0x1000
/* 20C0 */ bnez   $t6, .L20D8
/* 20C4 */ nop
/* 20C8 */ lw     $t7, GOT_data($gp)
/* 20CC */ lb     $t7, %lo(data_74)($t7)
/* 20D0 */ beqz   $t7, .L20EC
/* 20D4 */ nop
.L20D8:
/* 20D8 */ lw     $t8, GOT_bss($gp)
/* 20DC */ lw     $at, GOT_bss($gp)
/* 20E0 */ lw     $t8, %lo(bss_C50)($t8)
/* 20E4 */ ori    $t9, $t8, 0x4000
/* 20E8 */ sw     $t9, %lo(bss_C50)($at)
.L20EC:
/* 20EC */ lw     $v0, GOT_bss($gp)
/* 20F0 */ addiu  $at, $zero, 0x1
/* 20F4 */ lb     $v0, %lo(bss_C3C)($v0)
/* 20F8 */ beqz   $v0, .L218C
/* 20FC */ nop
/* 2100 */ beq    $v0, $at, .L2118
/* 2104 */ addiu  $at, $zero, 0x2
/* 2108 */ beq    $v0, $at, .L2154
/* 210C */ nop
/* 2110 */ b      .L218C
/* 2114 */ nop
.L2118:
/* 2118 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 211C */ sw     $zero, 0x10($sp)
/* 2120 */ sw     $zero, 0x14($sp)
/* 2124 */ lw     $t4, 0x0($t4)
/* 2128 */ sw     $zero, 0x18($sp)
/* 212C */ or     $a0, $zero, $zero
/* 2130 */ lw     $t5, 0x0($t4)
/* 2134 */ addiu  $a1, $zero, 0x79C
/* 2138 */ addiu  $a2, $zero, 0x7F
/* 213C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 2140 */ or     $a3, $zero, $zero
/* 2144 */ jalr   $t9
/* 2148 */ nop
/* 214C */ b      .L218C
/* 2150 */ lw     $gp, 0x28($sp)
.L2154:
/* 2154 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 2158 */ sw     $zero, 0x10($sp)
/* 215C */ sw     $zero, 0x14($sp)
/* 2160 */ lw     $t6, 0x0($t6)
/* 2164 */ sw     $zero, 0x18($sp)
/* 2168 */ or     $a0, $zero, $zero
/* 216C */ lw     $t7, 0x0($t6)
/* 2170 */ addiu  $a1, $zero, 0x814
/* 2174 */ addiu  $a2, $zero, 0x7F
/* 2178 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 217C */ or     $a3, $zero, $zero
/* 2180 */ jalr   $t9
/* 2184 */ nop
/* 2188 */ lw     $gp, 0x28($sp)
.L218C:
/* 218C */ lw     $at, GOT_bss($gp)
/* 2190 */ addiu  $a2, $zero, -0x1
/* 2194 */ lw     $v1, GOT_bss($gp)
/* 2198 */ sh     $a2, %lo(bss_C38)($at)
/* 219C */ lw     $at, GOT_bss($gp)
/* 21A0 */ lw     $t4, GOT_data($gp)
/* 21A4 */ lb     $v1, %lo(bss_C3E)($v1)
/* 21A8 */ sb     $zero, %lo(bss_C3C)($at)
/* 21AC */ lw     $at, GOT_bss($gp)
/* 21B0 */ addiu  $t4, $t4, %lo(data_8F0)
/* 21B4 */ sll    $t8, $v1, 4
/* 21B8 */ addu   $v0, $t8, $t4
/* 21BC */ sb     $a2, %lo(bss_C3D)($at)
/* 21C0 */ lw     $t5, 0x8($v0)
/* 21C4 */ lw     $t6, 0xC($v0)
/* 21C8 */ addiu  $at, $zero, 0x7
/* 21CC */ lw     $a0, 0x0($v0)
/* 21D0 */ addiu  $a3, $v0, 0x4
/* 21D4 */ sw     $t5, 0x40($sp)
/* 21D8 */ beq    $v1, $at, .L21E8
/* 21DC */ sw     $t6, 0x3C($sp)
/* 21E0 */ addiu  $at, $zero, 0x8
/* 21E4 */ bne    $v1, $at, .L21F0
.L21E8:
/* 21E8 */ addiu  $t7, $zero, 0x1
/* 21EC */ sb     $t7, 0x37($sp)
.L21F0:
/* 21F0 */ lh     $t9, 0x0($a3)
/* 21F4 */ lw     $at, GOT_bss($gp)
/* 21F8 */ sw     $a3, 0x4C($sp)
/* 21FC */ lb     $a1, 0x37($sp)
/* 2200 */ sh     $t9, %lo(bss_C40)($at)
/* 2204 */ lw     $t9, GOT_text($gp)
/* 2208 */ addiu  $t9, $t9, %lo(hudBuildItemList)
/* 220C */ jalr   $t9
/* 2210 */ nop
/* 2214 */ lw     $gp, 0x28($sp)
/* 2218 */ or     $a0, $v0, $zero
/* 221C */ lw     $a1, GOT_bss($gp)
/* 2220 */ addiu  $a1, $a1, %lo(bss_C44)
/* 2224 */ bnez   $v0, .L2248
/* 2228 */ sw     $v0, 0x0($a1)
/* 222C */ lw     $t9, GOT_text($gp)
/* 2230 */ lw     $at, GOT_data($gp)
/* 2234 */ addiu  $t9, $t9, %lo(hudCloseMenu)
/* 2238 */ jalr   $t9
/* 223C */ sb     $zero, %lo(data_9D0)($at)
/* 2240 */ b      .L26C8
/* 2244 */ lw     $gp, 0x28($sp)
.L2248:
/* 2248 */ lw     $v0, GOT_bss($gp)
/* 224C */ addiu  $v0, $v0, %lo(bss_C40)
/* 2250 */ lh     $v1, 0x0($v0)
/* 2254 */ slt    $at, $v1, $a0
/* 2258 */ bnez   $at, .L2268
/* 225C */ nop
/* 2260 */ sh     $zero, 0x0($v0)
/* 2264 */ lh     $v1, 0x0($v0)
.L2268:
/* 2268 */ lw     $t4, GOT_bss($gp)
/* 226C */ lw     $t9, GOT_text($gp)
/* 2270 */ sll    $t8, $v1, 1
/* 2274 */ addiu  $t4, $t4, %lo(bss_418)
/* 2278 */ addu   $t5, $t8, $t4
/* 227C */ lh     $t6, 0x0($t5)
/* 2280 */ lw     $at, GOT_data($gp)
/* 2284 */ addiu  $t9, $t9, %lo(hudMenuIsOpen)
/* 2288 */ jalr   $t9
/* 228C */ sh     $t6, %lo(data_18)($at)
/* 2290 */ beqz   $v0, .L266C
/* 2294 */ lw     $gp, 0x28($sp)
/* 2298 */ lw     $t7, GOT_bss($gp)
/* 229C */ lw     $t9, 0x3C($sp)
/* 22A0 */ lw     $t7, %lo(bss_C50)($t7)
/* 22A4 */ and    $t8, $t7, $t9
/* 22A8 */ beqz   $t8, .L2348
/* 22AC */ nop
/* 22B0 */ lw     $t0, GOT_data($gp)
/* 22B4 */ addiu  $t0, $t0, %lo(data_4)
/* 22B8 */ lb     $t4, 0x0($t0)
/* 22BC */ slti   $at, $t4, 0x8
/* 22C0 */ beqz   $at, .L2348
/* 22C4 */ nop
/* 22C8 */ lw     $t1, GOT_data($gp)
/* 22CC */ addiu  $t1, $t1, %lo(data_7C)
/* 22D0 */ lbu    $t5, 0x0($t1)
/* 22D4 */ bnez   $t5, .L2348
/* 22D8 */ nop
/* 22DC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 22E0 */ sw     $zero, 0x10($sp)
/* 22E4 */ sw     $zero, 0x14($sp)
/* 22E8 */ lw     $t6, 0x0($t6)
/* 22EC */ sw     $zero, 0x18($sp)
/* 22F0 */ or     $a0, $zero, $zero
/* 22F4 */ lw     $t7, 0x0($t6)
/* 22F8 */ addiu  $a1, $zero, 0x28A
/* 22FC */ addiu  $a2, $zero, 0x7F
/* 2300 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 2304 */ or     $a3, $zero, $zero
/* 2308 */ jalr   $t9
/* 230C */ nop
/* 2310 */ lw     $gp, 0x28($sp)
/* 2314 */ addiu  $t6, $zero, 0x1
/* 2318 */ lw     $t3, GOT_data($gp)
/* 231C */ lw     $t0, GOT_data($gp)
/* 2320 */ lw     $t1, GOT_data($gp)
/* 2324 */ addiu  $t3, $t3, %lo(data_78)
/* 2328 */ lh     $t8, 0x0($t3)
/* 232C */ addiu  $t0, $t0, %lo(data_4)
/* 2330 */ lb     $t5, 0x0($t0)
/* 2334 */ addiu  $t4, $t8, 0x1
/* 2338 */ sh     $t4, 0x0($t3)
/* 233C */ beqz   $t5, .L2348
/* 2340 */ addiu  $t1, $t1, %lo(data_7C)
/* 2344 */ sb     $t6, 0x0($t1)
.L2348:
/* 2348 */ lw     $t3, GOT_data($gp)
/* 234C */ lw     $t0, GOT_data($gp)
/* 2350 */ lw     $t1, GOT_data($gp)
/* 2354 */ addiu  $t3, $t3, %lo(data_78)
/* 2358 */ lh     $v0, 0x0($t3)
/* 235C */ addiu  $t7, $zero, 0xFF
/* 2360 */ addiu  $t0, $t0, %lo(data_4)
/* 2364 */ slti   $at, $v0, 0x100
/* 2368 */ bnez   $at, .L2378
/* 236C */ addiu  $t1, $t1, %lo(data_7C)
/* 2370 */ sh     $t7, 0x0($t3)
/* 2374 */ lh     $v0, 0x0($t3)
.L2378:
/* 2378 */ lw     $v1, GOT_bss($gp)
/* 237C */ addiu  $at, $zero, -0x1
/* 2380 */ lh     $v1, %lo(bss_C7A)($v1)
/* 2384 */ beq    $v1, $at, .L2398
/* 2388 */ nop
/* 238C */ lw     $t2, GOT_bss($gp)
/* 2390 */ addiu  $t2, $t2, %lo(bss_C40)
/* 2394 */ sh     $v1, 0x0($t2)
.L2398:
/* 2398 */ lw     $t2, GOT_bss($gp)
/* 239C */ blez   $v0, .L2448
/* 23A0 */ addiu  $t2, $t2, %lo(bss_C40)
/* 23A4 */ lb     $t9, 0x0($t0)
/* 23A8 */ bnez   $t9, .L2448
/* 23AC */ nop
/* 23B0 */ lw     $a0, GOT_bss($gp)
/* 23B4 */ addiu  $t8, $v0, -0x1
/* 23B8 */ sh     $t8, 0x0($t3)
/* 23BC */ lw     $a0, %lo(bss_C44)($a0)
/* 23C0 */ addiu  $v0, $zero, 0x2
/* 23C4 */ slti   $at, $a0, 0x2
/* 23C8 */ bnez   $at, .L266C
/* 23CC */ nop
/* 23D0 */ bnel   $v0, $a0, .L23E8
/* 23D4 */ addiu  $at, $zero, 0x4
/* 23D8 */ lh     $v1, 0x0($t2)
/* 23DC */ addiu  $at, $zero, 0x1
/* 23E0 */ beq    $v1, $at, .L23FC
/* 23E4 */ addiu  $at, $zero, 0x4
.L23E8:
/* 23E8 */ bne    $a0, $at, .L2414
/* 23EC */ lh     $v1, 0x0($t2)
/* 23F0 */ addiu  $at, $zero, 0x3
/* 23F4 */ bne    $v1, $at, .L2414
/* 23F8 */ nop
.L23FC:
/* 23FC */ lw     $at, GOT_data($gp)
/* 2400 */ addiu  $t4, $zero, 0x40
/* 2404 */ sb     $t4, 0x0($t0)
/* 2408 */ sb     $v0, %lo(data_8)($at)
/* 240C */ b      .L2428
/* 2410 */ sb     $zero, 0x0($t1)
.L2414:
/* 2414 */ lw     $at, GOT_data($gp)
/* 2418 */ addiu  $t5, $zero, 0x20
/* 241C */ sb     $t5, 0x0($t0)
/* 2420 */ sb     $v0, %lo(data_8)($at)
/* 2424 */ sb     $zero, 0x0($t1)
.L2428:
/* 2428 */ addiu  $t6, $v1, 0x1
/* 242C */ sh     $t6, 0x0($t2)
/* 2430 */ lh     $t7, 0x0($t2)
/* 2434 */ slt    $at, $t7, $a0
/* 2438 */ bnez   $at, .L266C
/* 243C */ nop
/* 2440 */ b      .L266C
/* 2444 */ sh     $zero, 0x0($t2)
.L2448:
/* 2448 */ lw     $v0, GOT_bss($gp)
/* 244C */ lw     $v0, %lo(bss_C50)($v0)
/* 2450 */ andi   $t9, $v0, 0x4000
/* 2454 */ beqz   $t9, .L24AC
/* 2458 */ andi   $t5, $v0, 0x8000
/* 245C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 2460 */ sw     $zero, 0x10($sp)
/* 2464 */ sw     $zero, 0x14($sp)
/* 2468 */ lw     $t8, 0x0($t8)
/* 246C */ sw     $zero, 0x18($sp)
/* 2470 */ or     $a0, $zero, $zero
/* 2474 */ lw     $t4, 0x0($t8)
/* 2478 */ addiu  $a1, $zero, 0x28C
/* 247C */ addiu  $a2, $zero, 0x7F
/* 2480 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2484 */ or     $a3, $zero, $zero
/* 2488 */ jalr   $t9
/* 248C */ nop
/* 2490 */ lw     $gp, 0x28($sp)
/* 2494 */ lw     $t9, GOT_text($gp)
/* 2498 */ addiu  $t9, $t9, %lo(hudCloseMenu)
/* 249C */ jalr   $t9
/* 24A0 */ nop
/* 24A4 */ b      .L266C
/* 24A8 */ lw     $gp, 0x28($sp)
.L24AC:
/* 24AC */ beqz   $t5, .L266C
/* 24B0 */ nop
/* 24B4 */ lw     $t9, GOT_text($gp)
/* 24B8 */ addiu  $t9, $t9, %lo(hudMenuIsOpen)
/* 24BC */ jalr   $t9
/* 24C0 */ nop
/* 24C4 */ beqz   $v0, .L266C
/* 24C8 */ lw     $gp, 0x28($sp)
/* 24CC */ lw     $v1, GOT_bss($gp)
/* 24D0 */ lw     $t7, GOT_bss($gp)
/* 24D4 */ lb     $t9, 0x37($sp)
/* 24D8 */ lh     $v1, %lo(bss_C40)($v1)
/* 24DC */ addiu  $t7, $t7, %lo(bss_318)
/* 24E0 */ lw     $a0, 0x48($sp)
/* 24E4 */ sll    $t6, $v1, 2
/* 24E8 */ addu   $t8, $t6, $t7
/* 24EC */ lw     $t4, 0x0($t8)
/* 24F0 */ bnez   $t9, .L25A4
/* 24F4 */ sw     $t4, 0x38($sp)
/* 24F8 */ lw     $t9, GOT_objSendMessage($gp)
/* 24FC */ lw     $a1, 0x40($sp)
/* 2500 */ or     $a2, $zero, $zero
/* 2504 */ jalr   $t9
/* 2508 */ or     $a3, $t4, $zero
/* 250C */ lw     $gp, 0x28($sp)
/* 2510 */ lw     $t5, 0x38($sp)
/* 2514 */ or     $a0, $zero, $zero
/* 2518 */ lw     $v1, GOT_bss($gp)
/* 251C */ lw     $at, GOT_bss($gp)
/* 2520 */ lw     $t6, GOT_bss($gp)
/* 2524 */ lh     $v1, %lo(bss_C40)($v1)
/* 2528 */ sh     $t5, %lo(bss_C38)($at)
/* 252C */ addiu  $t6, $t6, %lo(bss_4D8)
/* 2530 */ lw     $t4, GOT_bss($gp)
/* 2534 */ addu   $t7, $v1, $t6
/* 2538 */ lbu    $t8, 0x0($t7)
/* 253C */ lw     $at, GOT_bss($gp)
/* 2540 */ addiu  $t4, $t4, %lo(bss_498)
/* 2544 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 2548 */ addu   $t9, $v1, $t4
/* 254C */ sb     $t8, %lo(bss_C3C)($at)
/* 2550 */ lb     $t5, 0x0($t9)
/* 2554 */ lw     $at, GOT_bss($gp)
/* 2558 */ lw     $t6, 0x0($t6)
/* 255C */ sw     $zero, 0x18($sp)
/* 2560 */ sw     $zero, 0x14($sp)
/* 2564 */ sw     $zero, 0x10($sp)
/* 2568 */ sb     $t5, %lo(bss_C3D)($at)
/* 256C */ lw     $t7, 0x0($t6)
/* 2570 */ addiu  $a1, $zero, 0x28B
/* 2574 */ addiu  $a2, $zero, 0x7F
/* 2578 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 257C */ or     $a3, $zero, $zero
/* 2580 */ jalr   $t9
/* 2584 */ nop
/* 2588 */ lw     $gp, 0x28($sp)
/* 258C */ lw     $t9, GOT_text($gp)
/* 2590 */ addiu  $t9, $t9, %lo(hudCloseMenu)
/* 2594 */ jalr   $t9
/* 2598 */ nop
/* 259C */ b      .L266C
/* 25A0 */ lw     $gp, 0x28($sp)
.L25A4:
/* 25A4 */ lw     $t8, GOT_bss($gp)
/* 25A8 */ addiu  $t8, $t8, %lo(bss_518)
/* 25AC */ addu   $t4, $v1, $t8
/* 25B0 */ lbu    $t5, 0x0($t4)
/* 25B4 */ beqz   $t5, .L2620
/* 25B8 */ nop
/* 25BC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 25C0 */ sw     $zero, 0x10($sp)
/* 25C4 */ sw     $zero, 0x14($sp)
/* 25C8 */ lw     $t6, 0x0($t6)
/* 25CC */ sw     $zero, 0x18($sp)
/* 25D0 */ or     $a0, $zero, $zero
/* 25D4 */ lw     $t7, 0x0($t6)
/* 25D8 */ addiu  $a1, $zero, 0x28B
/* 25DC */ addiu  $a2, $zero, 0x7F
/* 25E0 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 25E4 */ or     $a3, $zero, $zero
/* 25E8 */ jalr   $t9
/* 25EC */ nop
/* 25F0 */ lw     $gp, 0x28($sp)
/* 25F4 */ lw     $t9, GOT_text($gp)
/* 25F8 */ addiu  $t9, $t9, %lo(hudCloseMenu)
/* 25FC */ jalr   $t9
/* 2600 */ nop
/* 2604 */ lw     $gp, 0x28($sp)
/* 2608 */ lw     $t8, 0x38($sp)
/* 260C */ lw     $at, GOT_bss($gp)
/* 2610 */ sh     $t8, %lo(bss_C38)($at)
/* 2614 */ lw     $at, GOT_bss($gp)
/* 2618 */ b      .L266C
/* 261C */ sb     $zero, %lo(bss_C3C)($at)
.L2620:
/* 2620 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 2624 */ sw     $zero, 0x10($sp)
/* 2628 */ sw     $zero, 0x14($sp)
/* 262C */ lw     $t4, 0x0($t4)
/* 2630 */ sw     $zero, 0x18($sp)
/* 2634 */ or     $a0, $zero, $zero
/* 2638 */ lw     $t5, 0x0($t4)
/* 263C */ addiu  $a1, $zero, 0xA0
/* 2640 */ addiu  $a2, $zero, 0x7F
/* 2644 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 2648 */ or     $a3, $zero, $zero
/* 264C */ jalr   $t9
/* 2650 */ nop
/* 2654 */ lw     $gp, 0x28($sp)
/* 2658 */ addiu  $t6, $zero, -0x1
/* 265C */ lw     $at, GOT_bss($gp)
/* 2660 */ sh     $t6, %lo(bss_C38)($at)
/* 2664 */ lw     $at, GOT_bss($gp)
/* 2668 */ sb     $zero, %lo(bss_C3C)($at)
.L266C:
/* 266C */ lw     $t9, GOT_text($gp)
/* 2670 */ addiu  $t9, $t9, %lo(hudMenuIsClosed)
/* 2674 */ jalr   $t9
/* 2678 */ nop
/* 267C */ beqz   $v0, .L26A0
/* 2680 */ lw     $gp, 0x28($sp)
/* 2684 */ lw     $at, GOT_data($gp)
/* 2688 */ sb     $zero, %lo(data_9D0)($at)
/* 268C */ lw     $at, GOT_bss($gp)
/* 2690 */ sw     $zero, %lo(bss_C4C)($at)
/* 2694 */ lw     $at, GOT_data($gp)
/* 2698 */ b      .L26B8
/* 269C */ sh     $zero, %lo(data_78)($at)
.L26A0:
/* 26A0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 26A4 */ or     $a0, $zero, $zero
/* 26A8 */ ori    $a1, $zero, 0xC000
/* 26AC */ jalr   $t9
/* 26B0 */ nop
/* 26B4 */ lw     $gp, 0x28($sp)
.L26B8:
/* 26B8 */ lw     $t7, GOT_bss($gp)
/* 26BC */ lw     $t8, 0x4C($sp)
/* 26C0 */ lh     $t7, %lo(bss_C40)($t7)
/* 26C4 */ sh     $t7, 0x0($t8)
.L26C8:
/* 26C8 */ lw     $ra, 0x2C($sp)
/* 26CC */ addiu  $sp, $sp, 0x50
/* 26D0 */ jr     $ra
/* 26D4 */ nop

# Texture number for the number that the player's current-spell export returns.
glabel hudGetSpellIcon
/* 26D8 */ lui    $gp, 0x0
/* 26DC */ ori    $gp, $gp, 0x0
/* 26E0 */ nop
/* 26E4 */ lw     $t6, GOT_data($gp)
/* 26E8 */ lh     $t6, %lo(data_8C)($t6)
/* 26EC */ bne    $a0, $t6, .L2700
/* 26F0 */ nop
/* 26F4 */ lw     $v0, GOT_data($gp)
/* 26F8 */ jr     $ra
/* 26FC */ lh     $v0, %lo(data_9C)($v0)
.L2700:
/* 2700 */ lw     $t7, GOT_data($gp)
/* 2704 */ lh     $t7, %lo(data_8C+2)($t7)
/* 2708 */ bne    $a0, $t7, .L271C
/* 270C */ nop
/* 2710 */ lw     $v0, GOT_data($gp)
/* 2714 */ jr     $ra
/* 2718 */ lh     $v0, %lo(data_9C+2)($v0)
.L271C:
/* 271C */ lw     $t8, GOT_data($gp)
/* 2720 */ lh     $t8, %lo(data_90)($t8)
/* 2724 */ bne    $a0, $t8, .L2738
/* 2728 */ nop
/* 272C */ lw     $v0, GOT_data($gp)
/* 2730 */ jr     $ra
/* 2734 */ lh     $v0, %lo(data_A0)($v0)
.L2738:
/* 2738 */ lw     $t9, GOT_data($gp)
/* 273C */ addiu  $v0, $zero, 0x3
/* 2740 */ sll    $v1, $v0, 1
/* 2744 */ addiu  $t9, $t9, %lo(data_8C)
/* 2748 */ addu   $a1, $v1, $t9
/* 274C */ lh     $t0, 0x0($a1)
/* 2750 */ bnel   $a0, $t0, .L2770
/* 2754 */ lh     $t3, 0x2($a1)
/* 2758 */ lw     $t1, GOT_data($gp)
/* 275C */ addiu  $t1, $t1, %lo(data_9C)
/* 2760 */ addu   $t2, $v1, $t1
/* 2764 */ jr     $ra
/* 2768 */ lh     $v0, 0x0($t2)
/* 276C */ lh     $t3, 0x2($a1)
.L2770:
/* 2770 */ bnel   $a0, $t3, .L2790
/* 2774 */ lh     $t6, 0x4($a1)
/* 2778 */ lw     $t4, GOT_data($gp)
/* 277C */ addiu  $t4, $t4, %lo(data_9C)
/* 2780 */ addu   $t5, $v1, $t4
/* 2784 */ jr     $ra
/* 2788 */ lh     $v0, 0x2($t5)
/* 278C */ lh     $t6, 0x4($a1)
.L2790:
/* 2790 */ bnel   $a0, $t6, .L27B0
/* 2794 */ lh     $t9, 0x6($a1)
/* 2798 */ lw     $t7, GOT_data($gp)
/* 279C */ addiu  $t7, $t7, %lo(data_9C)
/* 27A0 */ addu   $t8, $v1, $t7
/* 27A4 */ jr     $ra
/* 27A8 */ lh     $v0, 0x4($t8)
/* 27AC */ lh     $t9, 0x6($a1)
.L27B0:
/* 27B0 */ addiu  $v0, $zero, -0x1
/* 27B4 */ bne    $a0, $t9, .L27D0
/* 27B8 */ nop
/* 27BC */ lw     $t0, GOT_data($gp)
/* 27C0 */ addiu  $t0, $t0, %lo(data_9C)
/* 27C4 */ addu   $t1, $v1, $t0
/* 27C8 */ jr     $ra
/* 27CC */ lh     $v0, 0x6($t1)
.L27D0:
/* 27D0 */ jr     $ra
/* 27D4 */ nop

# Draws the icon of the current spell and of the sidekick's command, the pickup icon and the bar.
glabel hudDrawActionIcons
/* 27D8 */ lui    $gp, 0x0
/* 27DC */ ori    $gp, $gp, 0x0
/* 27E0 */ nop
/* 27E4 */ addiu  $sp, $sp, -0xC8
/* 27E8 */ sw     $s6, 0x3C($sp)
/* 27EC */ or     $s6, $a0, $zero
/* 27F0 */ sw     $ra, 0x44($sp)
/* 27F4 */ sw     $gp, 0x40($sp)
/* 27F8 */ sw     $s5, 0x38($sp)
/* 27FC */ sw     $s4, 0x34($sp)
/* 2800 */ sw     $s3, 0x30($sp)
/* 2804 */ sw     $s2, 0x2C($sp)
/* 2808 */ sw     $s1, 0x28($sp)
/* 280C */ sw     $s0, 0x24($sp)
/* 2810 */ sw     $a1, 0xCC($sp)
/* 2814 */ sw     $a2, 0xD0($sp)
/* 2818 */ lw     $t9, GOT_objGetPlayer($gp)
/* 281C */ jalr   $t9
/* 2820 */ nop
/* 2824 */ lw     $gp, 0x40($sp)
/* 2828 */ or     $s0, $v0, $zero
/* 282C */ sb     $zero, 0x5D($sp)
/* 2830 */ lw     $t9, GOT_objGetSidekick($gp)
/* 2834 */ sb     $zero, 0x5C($sp)
/* 2838 */ jalr   $t9
/* 283C */ nop
/* 2840 */ lw     $gp, 0x40($sp)
/* 2844 */ sw     $v0, 0x58($sp)
/* 2848 */ or     $a0, $s6, $zero
/* 284C */ lw     $t9, GOT_text($gp)
/* 2850 */ lw     $a1, GOT_bss($gp)
/* 2854 */ addiu  $t9, $t9, %lo(hudDrawPickupIcon)
/* 2858 */ jalr   $t9
/* 285C */ addiu  $a1, $a1, %lo(bss_C88)
/* 2860 */ lw     $t6, 0x68($s0)
/* 2864 */ lw     $gp, 0x40($sp)
/* 2868 */ or     $a0, $s0, $zero
/* 286C */ lw     $t7, 0x0($t6)
/* 2870 */ lw     $t9, 0xCC($t7)
/* 2874 */ jalr   $t9
/* 2878 */ nop
/* 287C */ lw     $gp, 0x40($sp)
/* 2880 */ or     $s0, $v0, $zero
/* 2884 */ lw     $s1, GOT_bss($gp)
/* 2888 */ addiu  $s1, $s1, %lo(bss_598)
/* 288C */ lw     $v1, 0x0($s1)
/* 2890 */ beqz   $v1, .L28E8
/* 2894 */ nop
/* 2898 */ lw     $s3, GOT_bss($gp)
/* 289C */ addiu  $s3, $s3, %lo(bss_5A4)
/* 28A0 */ lh     $t8, 0x0($s3)
/* 28A4 */ beq    $v0, $t8, .L28E8
/* 28A8 */ nop
/* 28AC */ lw     $s4, GOT_bss($gp)
/* 28B0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 28B4 */ addiu  $s4, $s4, %lo(bss_59C)
/* 28B8 */ jalr   $t9
/* 28BC */ lw     $a0, 0x0($s4)
/* 28C0 */ lw     $gp, 0x40($sp)
/* 28C4 */ lw     $a0, 0x0($s1)
/* 28C8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 28CC */ jalr   $t9
/* 28D0 */ nop
/* 28D4 */ addiu  $s2, $zero, -0x1
/* 28D8 */ lw     $gp, 0x40($sp)
/* 28DC */ sh     $s2, 0x0($s3)
/* 28E0 */ sw     $zero, 0x0($s1)
/* 28E4 */ or     $v1, $zero, $zero
.L28E8:
/* 28E8 */ lw     $s3, GOT_bss($gp)
/* 28EC */ lw     $s4, GOT_bss($gp)
/* 28F0 */ addiu  $s2, $zero, -0x1
/* 28F4 */ addiu  $s3, $s3, %lo(bss_5A4)
/* 28F8 */ bnez   $v1, .L2954
/* 28FC */ addiu  $s4, $s4, %lo(bss_59C)
/* 2900 */ beql   $s0, $s2, .L2958
/* 2904 */ lw     $t0, 0x0($s1)
/* 2908 */ lw     $t9, GOT_text($gp)
/* 290C */ or     $a0, $s0, $zero
/* 2910 */ addiu  $t9, $t9, %lo(hudGetSpellIcon)
/* 2914 */ jalr   $t9
/* 2918 */ nop
/* 291C */ lw     $gp, 0x40($sp)
/* 2920 */ beq    $v0, $s2, .L2954
/* 2924 */ or     $a0, $v0, $zero
/* 2928 */ lw     $t9, GOT_texLoad($gp)
/* 292C */ jalr   $t9
/* 2930 */ nop
/* 2934 */ lw     $gp, 0x40($sp)
/* 2938 */ sw     $v0, 0x0($s1)
/* 293C */ addiu  $a0, $zero, 0x574
/* 2940 */ lw     $t9, GOT_texLoad($gp)
/* 2944 */ jalr   $t9
/* 2948 */ nop
/* 294C */ lw     $gp, 0x40($sp)
/* 2950 */ sw     $v0, 0x0($s4)
.L2954:
/* 2954 */ lw     $t0, 0x0($s1)
.L2958:
/* 2958 */ sh     $s0, 0x0($s3)
/* 295C */ or     $a0, $s6, $zero
/* 2960 */ beqz   $t0, .L29C0
/* 2964 */ addiu  $a2, $zero, 0xFD
/* 2968 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 296C */ addiu  $t1, $zero, 0xFF
/* 2970 */ sw     $t1, 0x18($sp)
/* 2974 */ lw     $a1, 0x0($s4)
/* 2978 */ addiu  $a3, $zero, 0xA9
/* 297C */ sw     $zero, 0x10($sp)
/* 2980 */ sw     $zero, 0x14($sp)
/* 2984 */ jalr   $t9
/* 2988 */ sw     $zero, 0x1C($sp)
/* 298C */ lw     $gp, 0x40($sp)
/* 2990 */ addiu  $t2, $zero, 0xFF
/* 2994 */ sw     $t2, 0x18($sp)
/* 2998 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 299C */ or     $a0, $s6, $zero
/* 29A0 */ lw     $a1, 0x0($s1)
/* 29A4 */ addiu  $a2, $zero, 0x106
/* 29A8 */ addiu  $a3, $zero, 0xB4
/* 29AC */ sw     $zero, 0x10($sp)
/* 29B0 */ sw     $zero, 0x14($sp)
/* 29B4 */ jalr   $t9
/* 29B8 */ sw     $zero, 0x1C($sp)
/* 29BC */ lw     $gp, 0x40($sp)
.L29C0:
/* 29C0 */ lw     $a2, 0x58($sp)
/* 29C4 */ beqz   $a2, .L2B28
/* 29C8 */ nop
/* 29CC */ lw     $t3, 0x68($a2)
/* 29D0 */ or     $a0, $a2, $zero
/* 29D4 */ addiu  $a1, $sp, 0x64
/* 29D8 */ lw     $t4, 0x0($t3)
/* 29DC */ lw     $t9, 0x6C($t4)
/* 29E0 */ jalr   $t9
/* 29E4 */ nop
/* 29E8 */ lw     $gp, 0x40($sp)
/* 29EC */ lw     $s0, GOT_bss($gp)
/* 29F0 */ addiu  $s0, $s0, %lo(bss_5A8)
/* 29F4 */ lw     $v1, 0x0($s0)
/* 29F8 */ beqz   $v1, .L2A50
/* 29FC */ nop
/* 2A00 */ lw     $s1, GOT_bss($gp)
/* 2A04 */ lw     $v0, 0x64($sp)
/* 2A08 */ addiu  $s1, $s1, %lo(bss_5B0)
/* 2A0C */ lh     $t5, 0x0($s1)
/* 2A10 */ beq    $v0, $t5, .L2A50
/* 2A14 */ nop
/* 2A18 */ lw     $s3, GOT_bss($gp)
/* 2A1C */ lw     $t9, GOT_texFreeTexture($gp)
/* 2A20 */ addiu  $s3, $s3, %lo(bss_5AC)
/* 2A24 */ jalr   $t9
/* 2A28 */ lw     $a0, 0x0($s3)
/* 2A2C */ lw     $gp, 0x40($sp)
/* 2A30 */ lw     $a0, 0x0($s0)
/* 2A34 */ lw     $t9, GOT_texFreeTexture($gp)
/* 2A38 */ jalr   $t9
/* 2A3C */ nop
/* 2A40 */ lw     $gp, 0x40($sp)
/* 2A44 */ sh     $s2, 0x0($s1)
/* 2A48 */ sw     $zero, 0x0($s0)
/* 2A4C */ or     $v1, $zero, $zero
.L2A50:
/* 2A50 */ lw     $s1, GOT_bss($gp)
/* 2A54 */ lw     $s3, GOT_bss($gp)
/* 2A58 */ lw     $v0, 0x64($sp)
/* 2A5C */ addiu  $s1, $s1, %lo(bss_5B0)
/* 2A60 */ bnez   $v1, .L2AC0
/* 2A64 */ addiu  $s3, $s3, %lo(bss_5AC)
/* 2A68 */ blez   $v0, .L2AC0
/* 2A6C */ nop
/* 2A70 */ lw     $t7, GOT_data($gp)
/* 2A74 */ sll    $t6, $v0, 1
/* 2A78 */ addiu  $t7, $t7, %lo(data_AC)
/* 2A7C */ addu   $t8, $t6, $t7
/* 2A80 */ lh     $a0, 0x0($t8)
/* 2A84 */ beq    $a0, $s2, .L2AC0
/* 2A88 */ nop
/* 2A8C */ lw     $t9, GOT_texLoad($gp)
/* 2A90 */ jalr   $t9
/* 2A94 */ nop
/* 2A98 */ lw     $gp, 0x40($sp)
/* 2A9C */ sw     $v0, 0x0($s0)
/* 2AA0 */ addiu  $a0, $zero, 0x584
/* 2AA4 */ lw     $t9, GOT_texLoad($gp)
/* 2AA8 */ jalr   $t9
/* 2AAC */ nop
/* 2AB0 */ sw     $v0, 0x0($s3)
/* 2AB4 */ lw     $v0, 0x64($sp)
/* 2AB8 */ lw     $gp, 0x40($sp)
/* 2ABC */ lw     $v1, 0x0($s0)
.L2AC0:
/* 2AC0 */ beqz   $v1, .L2B28
/* 2AC4 */ sh     $v0, 0x0($s1)
/* 2AC8 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 2ACC */ addiu  $t0, $zero, 0xFF
/* 2AD0 */ sw     $t0, 0x18($sp)
/* 2AD4 */ or     $a0, $s6, $zero
/* 2AD8 */ lw     $a1, 0x0($s3)
/* 2ADC */ addiu  $a2, $zero, 0xFD
/* 2AE0 */ addiu  $a3, $zero, 0x79
/* 2AE4 */ sw     $zero, 0x10($sp)
/* 2AE8 */ sw     $zero, 0x14($sp)
/* 2AEC */ jalr   $t9
/* 2AF0 */ sw     $zero, 0x1C($sp)
/* 2AF4 */ lw     $gp, 0x40($sp)
/* 2AF8 */ addiu  $t1, $zero, 0xFF
/* 2AFC */ sw     $t1, 0x18($sp)
/* 2B00 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 2B04 */ or     $a0, $s6, $zero
/* 2B08 */ lw     $a1, 0x0($s0)
/* 2B0C */ addiu  $a2, $zero, 0x106
/* 2B10 */ addiu  $a3, $zero, 0x84
/* 2B14 */ sw     $zero, 0x10($sp)
/* 2B18 */ sw     $zero, 0x14($sp)
/* 2B1C */ jalr   $t9
/* 2B20 */ sw     $zero, 0x1C($sp)
/* 2B24 */ lw     $gp, 0x40($sp)
.L2B28:
/* 2B28 */ lw     $t9, GOT_text($gp)
/* 2B2C */ or     $a0, $s6, $zero
/* 2B30 */ addiu  $t9, $t9, %lo(hudBarDraw)
/* 2B34 */ jalr   $t9
/* 2B38 */ nop
/* 2B3C */ lw     $gp, 0x40($sp)
/* 2B40 */ lw     $a3, GOT_bss($gp)
/* 2B44 */ addiu  $a3, $a3, %lo(bss_C44)
/* 2B48 */ lw     $v1, 0x0($a3)
/* 2B4C */ beql   $v1, $zero, .L3238
/* 2B50 */ lw     $ra, 0x44($sp)
/* 2B54 */ lw     $v0, GOT_data($gp)
/* 2B58 */ slti   $at, $v1, 0x4
/* 2B5C */ lh     $v0, %lo(data_10)($v0)
/* 2B60 */ beqz   $v0, .L3094
/* 2B64 */ nop
/* 2B68 */ beqz   $at, .L2B78
/* 2B6C */ addiu  $s5, $zero, 0x3
/* 2B70 */ b      .L2B80
/* 2B74 */ addiu  $s0, $zero, 0x1
.L2B78:
/* 2B78 */ addiu  $s5, $zero, 0x5
/* 2B7C */ addiu  $s0, $zero, 0x2
.L2B80:
/* 2B80 */ lw     $t9, GOT_text($gp)
/* 2B84 */ or     $a0, $s6, $zero
/* 2B88 */ addiu  $t9, $t9, %lo(hudSetMenuScissor)
/* 2B8C */ jalr   $t9
/* 2B90 */ nop
/* 2B94 */ lw     $gp, 0x40($sp)
/* 2B98 */ sll    $t2, $s5, 2
/* 2B9C */ subu   $t2, $t2, $s5
/* 2BA0 */ lw     $a3, GOT_bss($gp)
/* 2BA4 */ lw     $s2, GOT_bss($gp)
/* 2BA8 */ sll    $t2, $t2, 2
/* 2BAC */ addiu  $a3, $a3, %lo(bss_C44)
/* 2BB0 */ lw     $v1, 0x0($a3)
/* 2BB4 */ addiu  $t3, $zero, 0x5F
/* 2BB8 */ addiu  $s2, $s2, %lo(bss_C60)
/* 2BBC */ sh     $zero, 0xA($s2)
/* 2BC0 */ subu   $a2, $t3, $t2
/* 2BC4 */ blez   $v1, .L2BE4
/* 2BC8 */ sw     $zero, 0xC($s2)
/* 2BCC */ addiu  $v0, $sp, 0x70
/* 2BD0 */ addu   $a0, $v1, $v0
.L2BD4:
/* 2BD4 */ addiu  $v0, $v0, 0x1
/* 2BD8 */ sltu   $at, $v0, $a0
/* 2BDC */ bnez   $at, .L2BD4
/* 2BE0 */ sb     $zero, -0x1($v0)
.L2BE4:
/* 2BE4 */ slt    $at, $v1, $s5
/* 2BE8 */ beqz   $at, .L2C10
/* 2BEC */ or     $s4, $v1, $zero
/* 2BF0 */ addiu  $t9, $sp, 0x70
/* 2BF4 */ addu   $v0, $s4, $t9
/* 2BF8 */ addu   $a1, $s5, $t9
/* 2BFC */ addiu  $a0, $zero, 0x1
.L2C00:
/* 2C00 */ addiu  $v0, $v0, 0x1
/* 2C04 */ sltu   $at, $v0, $a1
/* 2C08 */ bnez   $at, .L2C00
/* 2C0C */ sb     $a0, -0x1($v0)
.L2C10:
/* 2C10 */ slt    $at, $v1, $s5
/* 2C14 */ beqz   $at, .L2C20
/* 2C18 */ nop
/* 2C1C */ sw     $s5, 0x0($a3)
.L2C20:
/* 2C20 */ lw     $s3, GOT_data($gp)
/* 2C24 */ addiu  $s3, $s3, %lo(data_4)
/* 2C28 */ lb     $v0, 0x0($s3)
/* 2C2C */ blez   $v0, .L2C40
/* 2C30 */ slti   $at, $v0, 0x19
/* 2C34 */ addiu  $s0, $s0, 0x1
/* 2C38 */ addiu  $a2, $a2, -0x18
/* 2C3C */ addiu  $s5, $s5, 0x1
.L2C40:
/* 2C40 */ bnez   $at, .L2C54
/* 2C44 */ nop
/* 2C48 */ addiu  $s0, $s0, 0x1
/* 2C4C */ addiu  $a2, $a2, -0x18
/* 2C50 */ addiu  $s5, $s5, 0x1
.L2C54:
/* 2C54 */ lw     $v0, GOT_bss($gp)
/* 2C58 */ lw     $t6, GOT_bss($gp)
/* 2C5C */ lw     $v1, GOT_data($gp)
/* 2C60 */ lh     $v0, %lo(bss_C28)($v0)
/* 2C64 */ lh     $t6, %lo(bss_C40)($t6)
/* 2C68 */ lh     $v1, %lo(data_C)($v1)
/* 2C6C */ addu   $t5, $a2, $v0
/* 2C70 */ subu   $s1, $t6, $s0
/* 2C74 */ bgez   $s1, .L2C84
/* 2C78 */ subu   $a2, $t5, $v1
/* 2C7C */ lw     $t7, 0x0($a3)
/* 2C80 */ addu   $s1, $s1, $t7
.L2C84:
/* 2C84 */ blez   $s5, .L2F24
/* 2C88 */ or     $s4, $zero, $zero
/* 2C8C */ sw     $a2, 0xB8($sp)
/* 2C90 */ addiu  $t8, $sp, 0x70
.L2C94:
/* 2C94 */ addu   $t0, $s1, $t8
/* 2C98 */ lb     $t1, 0x0($t0)
/* 2C9C */ lw     $t3, 0xB8($sp)
/* 2CA0 */ bnez   $t1, .L2E3C
/* 2CA4 */ nop
/* 2CA8 */ lw     $t2, GOT_bss($gp)
/* 2CAC */ lw     $t3, GOT_bss($gp)
/* 2CB0 */ sw     $zero, 0x4($s2)
/* 2CB4 */ lh     $t2, %lo(bss_C40)($t2)
/* 2CB8 */ lw     $v1, GOT_data($gp)
/* 2CBC */ addiu  $t3, $t3, %lo(bss_518)
/* 2CC0 */ addu   $v0, $s1, $t3
/* 2CC4 */ bne    $s1, $t2, .L2CE4
/* 2CC8 */ lbu    $v1, %lo(data_10+1)($v1)
/* 2CCC */ lb     $t4, 0x0($s3)
/* 2CD0 */ bnel   $t4, $zero, .L2CE8
/* 2CD4 */ sh     $zero, 0x8($s2)
/* 2CD8 */ sh     $zero, 0x8($s2)
/* 2CDC */ b      .L2CEC
/* 2CE0 */ sh     $zero, 0xA($s2)
.L2CE4:
/* 2CE4 */ sh     $zero, 0x8($s2)
.L2CE8:
/* 2CE8 */ sh     $zero, 0xA($s2)
.L2CEC:
/* 2CEC */ lbu    $t9, 0x0($v0)
/* 2CF0 */ sll    $t0, $s4, 2
/* 2CF4 */ sll    $t5, $s1, 2
/* 2CF8 */ beqz   $t9, .L2E30
/* 2CFC */ subu   $t0, $t0, $s4
/* 2D00 */ lw     $t6, GOT_bss($gp)
/* 2D04 */ lw     $t3, GOT_bss($gp)
/* 2D08 */ lw     $t1, 0xB8($sp)
/* 2D0C */ addiu  $t6, $t6, %lo(bss_98)
/* 2D10 */ addu   $t7, $t5, $t6
/* 2D14 */ lw     $t8, 0x0($t7)
/* 2D18 */ addiu  $t3, $t3, %lo(bss_558)
/* 2D1C */ addu   $t2, $s1, $t3
/* 2D20 */ sw     $t8, 0x0($s2)
/* 2D24 */ lw     $t9, GOT_trackIsHighRes($gp)
/* 2D28 */ sll    $t0, $t0, 3
/* 2D2C */ sw     $t2, 0x50($sp)
/* 2D30 */ sb     $v1, 0x5F($sp)
/* 2D34 */ jalr   $t9
/* 2D38 */ addu   $s0, $t0, $t1
/* 2D3C */ lw     $gp, 0x40($sp)
/* 2D40 */ beqz   $v0, .L2D88
/* 2D44 */ lbu    $v1, 0x5F($sp)
/* 2D48 */ addiu  $t9, $zero, 0xFF
/* 2D4C */ sw     $t9, 0x10($sp)
/* 2D50 */ lw     $t9, GOT_texDrawRects($gp)
/* 2D54 */ lb     $t4, 0x0($s3)
/* 2D58 */ addiu  $t5, $zero, 0xFF
/* 2D5C */ addiu  $t6, $zero, 0xFF
/* 2D60 */ sw     $t6, 0x18($sp)
/* 2D64 */ sw     $t5, 0x14($sp)
/* 2D68 */ or     $a0, $s6, $zero
/* 2D6C */ or     $a1, $s2, $zero
/* 2D70 */ addiu  $a2, $zero, 0x105
/* 2D74 */ sw     $v1, 0x1C($sp)
/* 2D78 */ jalr   $t9
/* 2D7C */ addu   $a3, $s0, $t4
/* 2D80 */ b      .L2DC4
/* 2D84 */ lw     $gp, 0x40($sp)
.L2D88:
/* 2D88 */ lw     $t9, GOT_texDrawRects($gp)
/* 2D8C */ lb     $t7, 0x0($s3)
/* 2D90 */ addiu  $t8, $zero, 0xFF
/* 2D94 */ addiu  $t0, $zero, 0xFF
/* 2D98 */ addiu  $t1, $zero, 0xFF
/* 2D9C */ sw     $t1, 0x18($sp)
/* 2DA0 */ sw     $t0, 0x14($sp)
/* 2DA4 */ sw     $t8, 0x10($sp)
/* 2DA8 */ or     $a0, $s6, $zero
/* 2DAC */ or     $a1, $s2, $zero
/* 2DB0 */ addiu  $a2, $zero, 0x106
/* 2DB4 */ sw     $v1, 0x1C($sp)
/* 2DB8 */ jalr   $t9
/* 2DBC */ addu   $a3, $s0, $t7
/* 2DC0 */ lw     $gp, 0x40($sp)
.L2DC4:
/* 2DC4 */ lw     $t3, 0x50($sp)
/* 2DC8 */ or     $a0, $s6, $zero
/* 2DCC */ or     $a1, $s2, $zero
/* 2DD0 */ lbu    $v0, 0x0($t3)
/* 2DD4 */ addiu  $a2, $zero, 0x114
/* 2DD8 */ addiu  $t6, $zero, 0xFF
/* 2DDC */ slti   $at, $v0, 0x2
/* 2DE0 */ bnez   $at, .L2E30
/* 2DE4 */ addiu  $t4, $v0, -0x2
/* 2DE8 */ lw     $t2, GOT_bss($gp)
/* 2DEC */ sll    $t9, $t4, 8
/* 2DF0 */ lb     $t5, 0x0($s3)
/* 2DF4 */ lw     $t2, %lo(bss_6B0)($t2)
/* 2DF8 */ sw     $t9, 0x4($s2)
/* 2DFC */ addiu  $t7, $zero, 0xFF
/* 2E00 */ sw     $t2, 0x0($s2)
/* 2E04 */ lw     $t9, GOT_texDrawRects($gp)
/* 2E08 */ addiu  $t8, $zero, 0xFF
/* 2E0C */ addiu  $t0, $zero, 0xFF
/* 2E10 */ addu   $a3, $s0, $t5
/* 2E14 */ addiu  $a3, $a3, 0x9
/* 2E18 */ sw     $t0, 0x1C($sp)
/* 2E1C */ sw     $t8, 0x18($sp)
/* 2E20 */ sw     $t7, 0x14($sp)
/* 2E24 */ jalr   $t9
/* 2E28 */ sw     $t6, 0x10($sp)
/* 2E2C */ lw     $gp, 0x40($sp)
.L2E30:
/* 2E30 */ lw     $v1, GOT_bss($gp)
/* 2E34 */ b      .L2EF8
/* 2E38 */ lw     $v1, %lo(bss_C44)($v1)
.L2E3C:
/* 2E3C */ lw     $t9, GOT_trackIsHighRes($gp)
/* 2E40 */ sll    $t1, $s4, 2
/* 2E44 */ subu   $t1, $t1, $s4
/* 2E48 */ sll    $t1, $t1, 3
/* 2E4C */ jalr   $t9
/* 2E50 */ addu   $s0, $t1, $t3
/* 2E54 */ beqz   $v0, .L2EAC
/* 2E58 */ lw     $gp, 0x40($sp)
/* 2E5C */ addiu  $t9, $zero, 0xFF
/* 2E60 */ sw     $t9, 0x14($sp)
/* 2E64 */ lw     $t9, GOT_texDrawRects($gp)
/* 2E68 */ lw     $a1, GOT_bss($gp)
/* 2E6C */ lb     $t2, 0x0($s3)
/* 2E70 */ addiu  $t4, $zero, 0xFF
/* 2E74 */ addiu  $t5, $zero, 0xFF
/* 2E78 */ addiu  $t6, $zero, 0xFF
/* 2E7C */ sw     $t6, 0x1C($sp)
/* 2E80 */ sw     $t5, 0x18($sp)
/* 2E84 */ sw     $t4, 0x10($sp)
/* 2E88 */ or     $a0, $s6, $zero
/* 2E8C */ addiu  $a2, $zero, 0x105
/* 2E90 */ addiu  $a1, $a1, %lo(bss_6B8)
/* 2E94 */ jalr   $t9
/* 2E98 */ addu   $a3, $s0, $t2
/* 2E9C */ lw     $gp, 0x40($sp)
/* 2EA0 */ lw     $v1, GOT_bss($gp)
/* 2EA4 */ b      .L2EF8
/* 2EA8 */ lw     $v1, %lo(bss_C44)($v1)
.L2EAC:
/* 2EAC */ lw     $t9, GOT_texDrawRects($gp)
/* 2EB0 */ lw     $a1, GOT_bss($gp)
/* 2EB4 */ lb     $t7, 0x0($s3)
/* 2EB8 */ addiu  $t8, $zero, 0xFF
/* 2EBC */ addiu  $t0, $zero, 0xFF
/* 2EC0 */ addiu  $t1, $zero, 0xFF
/* 2EC4 */ addiu  $t3, $zero, 0xFF
/* 2EC8 */ sw     $t3, 0x1C($sp)
/* 2ECC */ sw     $t1, 0x18($sp)
/* 2ED0 */ sw     $t0, 0x14($sp)
/* 2ED4 */ sw     $t8, 0x10($sp)
/* 2ED8 */ or     $a0, $s6, $zero
/* 2EDC */ addiu  $a2, $zero, 0x106
/* 2EE0 */ addiu  $a1, $a1, %lo(bss_6B8)
/* 2EE4 */ jalr   $t9
/* 2EE8 */ addu   $a3, $s0, $t7
/* 2EEC */ lw     $gp, 0x40($sp)
/* 2EF0 */ lw     $v1, GOT_bss($gp)
/* 2EF4 */ lw     $v1, %lo(bss_C44)($v1)
.L2EF8:
/* 2EF8 */ addiu  $s1, $s1, 0x1
/* 2EFC */ slt    $at, $s1, $v1
/* 2F00 */ bnez   $at, .L2F0C
/* 2F04 */ addiu  $s4, $s4, 0x1
/* 2F08 */ subu   $s1, $s1, $v1
.L2F0C:
/* 2F0C */ bnel   $s4, $s5, .L2C94
/* 2F10 */ addiu  $t8, $sp, 0x70
/* 2F14 */ lw     $v0, GOT_bss($gp)
/* 2F18 */ lw     $v1, GOT_data($gp)
/* 2F1C */ lh     $v0, %lo(bss_C28)($v0)
/* 2F20 */ lh     $v1, %lo(data_C)($v1)
.L2F24:
/* 2F24 */ lw     $t5, GOT_data($gp)
/* 2F28 */ addiu  $t9, $zero, 0xFF
/* 2F2C */ sw     $t9, 0x18($sp)
/* 2F30 */ lw     $t9, GOT_texDrawRects($gp)
/* 2F34 */ lw     $a1, GOT_bss($gp)
/* 2F38 */ lh     $t5, %lo(data_10)($t5)
/* 2F3C */ subu   $a3, $v0, $v1
/* 2F40 */ addiu  $t2, $zero, 0xFF
/* 2F44 */ addiu  $t4, $zero, 0xFF
/* 2F48 */ sw     $t4, 0x14($sp)
/* 2F4C */ sw     $t2, 0x10($sp)
/* 2F50 */ addiu  $a3, $a3, 0x52
/* 2F54 */ or     $a0, $s6, $zero
/* 2F58 */ addiu  $a2, $zero, 0x10A
/* 2F5C */ addiu  $a1, $a1, %lo(bss_9A0)
/* 2F60 */ jalr   $t9
/* 2F64 */ sw     $t5, 0x1C($sp)
/* 2F68 */ lw     $gp, 0x40($sp)
/* 2F6C */ addiu  $t8, $zero, 0xFF
/* 2F70 */ addiu  $t0, $zero, 0xFF
/* 2F74 */ lw     $t6, GOT_bss($gp)
/* 2F78 */ lw     $t7, GOT_data($gp)
/* 2F7C */ lw     $t3, GOT_data($gp)
/* 2F80 */ lh     $t6, %lo(bss_C28)($t6)
/* 2F84 */ lh     $t7, %lo(data_C)($t7)
/* 2F88 */ lw     $t9, GOT_texDrawRects($gp)
/* 2F8C */ lw     $a1, GOT_bss($gp)
/* 2F90 */ lh     $t3, %lo(data_10)($t3)
/* 2F94 */ addiu  $t1, $zero, 0xFF
/* 2F98 */ subu   $a3, $t6, $t7
/* 2F9C */ addiu  $a3, $a3, 0x52
/* 2FA0 */ sw     $t1, 0x18($sp)
/* 2FA4 */ sw     $t0, 0x14($sp)
/* 2FA8 */ sw     $t8, 0x10($sp)
/* 2FAC */ or     $a0, $s6, $zero
/* 2FB0 */ addiu  $a2, $zero, 0x11A
/* 2FB4 */ addiu  $a1, $a1, %lo(bss_9B8)
/* 2FB8 */ jalr   $t9
/* 2FBC */ sw     $t3, 0x1C($sp)
/* 2FC0 */ lw     $gp, 0x40($sp)
/* 2FC4 */ addiu  $t9, $zero, 0xFF
/* 2FC8 */ sw     $t9, 0x10($sp)
/* 2FCC */ lw     $t2, GOT_bss($gp)
/* 2FD0 */ lw     $t4, GOT_data($gp)
/* 2FD4 */ lw     $t7, GOT_data($gp)
/* 2FD8 */ lh     $t2, %lo(bss_C28)($t2)
/* 2FDC */ lh     $t4, %lo(data_C)($t4)
/* 2FE0 */ lw     $t9, GOT_texDrawRects($gp)
/* 2FE4 */ lw     $a1, GOT_bss($gp)
/* 2FE8 */ lh     $t7, %lo(data_10)($t7)
/* 2FEC */ addiu  $t5, $zero, 0xFF
/* 2FF0 */ addiu  $t6, $zero, 0xFF
/* 2FF4 */ subu   $a3, $t2, $t4
/* 2FF8 */ addiu  $a3, $a3, 0x66
/* 2FFC */ sw     $t6, 0x18($sp)
/* 3000 */ sw     $t5, 0x14($sp)
/* 3004 */ or     $a0, $s6, $zero
/* 3008 */ addiu  $a2, $zero, 0x10A
/* 300C */ addiu  $a1, $a1, %lo(bss_9D0)
/* 3010 */ jalr   $t9
/* 3014 */ sw     $t7, 0x1C($sp)
/* 3018 */ lw     $gp, 0x40($sp)
/* 301C */ addiu  $t1, $zero, 0xFF
/* 3020 */ addiu  $t3, $zero, 0xFF
/* 3024 */ lw     $t8, GOT_bss($gp)
/* 3028 */ lw     $t0, GOT_data($gp)
/* 302C */ lw     $t4, GOT_data($gp)
/* 3030 */ lh     $t8, %lo(bss_C28)($t8)
/* 3034 */ lh     $t0, %lo(data_C)($t0)
/* 3038 */ lw     $t9, GOT_texDrawRects($gp)
/* 303C */ lw     $a1, GOT_bss($gp)
/* 3040 */ lh     $t4, %lo(data_10)($t4)
/* 3044 */ addiu  $t2, $zero, 0xFF
/* 3048 */ subu   $a3, $t8, $t0
/* 304C */ addiu  $a3, $a3, 0x66
/* 3050 */ sw     $t2, 0x18($sp)
/* 3054 */ sw     $t3, 0x14($sp)
/* 3058 */ sw     $t1, 0x10($sp)
/* 305C */ or     $a0, $s6, $zero
/* 3060 */ addiu  $a2, $zero, 0x11A
/* 3064 */ addiu  $a1, $a1, %lo(bss_9E8)
/* 3068 */ jalr   $t9
/* 306C */ sw     $t4, 0x1C($sp)
/* 3070 */ lw     $gp, 0x40($sp)
/* 3074 */ or     $a0, $s6, $zero
/* 3078 */ lw     $t9, GOT_text($gp)
/* 307C */ addiu  $t9, $t9, %lo(hudResetScissor)
/* 3080 */ jalr   $t9
/* 3084 */ nop
/* 3088 */ lw     $gp, 0x40($sp)
/* 308C */ lw     $v0, GOT_data($gp)
/* 3090 */ lh     $v0, %lo(data_10)($v0)
.L3094:
/* 3094 */ lw     $t9, GOT_data($gp)
/* 3098 */ addiu  $at, $zero, 0xFF
/* 309C */ lb     $t9, %lo(data_0)($t9)
/* 30A0 */ bnez   $t9, .L30C8
/* 30A4 */ nop
/* 30A8 */ beq    $v0, $at, .L30C8
/* 30AC */ nop
/* 30B0 */ beqz   $v0, .L3160
/* 30B4 */ nop
/* 30B8 */ lw     $t5, GOT_data($gp)
/* 30BC */ lh     $t5, %lo(data_14)($t5)
/* 30C0 */ bnez   $t5, .L3160
/* 30C4 */ nop
.L30C8:
/* 30C8 */ lw     $t6, GOT_bss($gp)
/* 30CC */ lw     $a0, GOT_data($gp)
/* 30D0 */ lbu    $t6, %lo(bss_C3E)($t6)
/* 30D4 */ lh     $a0, %lo(data_14)($a0)
/* 30D8 */ sltiu  $at, $t6, 0x9
/* 30DC */ beql   $at, $zero, .L3134
/* 30E0 */ addiu  $t1, $zero, 0x1
/* 30E4 */ lw     $at, GOT_ro($gp)
/* 30E8 */ sll    $t6, $t6, 2
/* 30EC */ addu   $at, $at, $t6
/* 30F0 */ lw     $t6, %lo(jtbl_4C)($at)
/* 30F4 */ addu   $t6, $t6, $gp
/* 30F8 */ jr     $t6
/* 30FC */ nop
.L3100:
/* 3100 */ addiu  $t7, $zero, 0x3
/* 3104 */ addiu  $a1, $zero, 0x2A
/* 3108 */ b      .L3144
/* 310C */ sb     $t7, 0x5C($sp)
.L3110:
/* 3110 */ b      .L3144
/* 3114 */ addiu  $a1, $zero, 0x36
.L3118:
/* 3118 */ addiu  $t8, $zero, -0x2
/* 311C */ addiu  $t0, $zero, 0x9
/* 3120 */ sb     $t8, 0x5D($sp)
/* 3124 */ sb     $t0, 0x5C($sp)
/* 3128 */ b      .L3144
/* 312C */ addiu  $a1, $zero, 0x31
.L3130:
/* 3130 */ addiu  $t1, $zero, 0x1
.L3134:
/* 3134 */ addiu  $t3, $zero, 0x9
/* 3138 */ sb     $t1, 0x5D($sp)
/* 313C */ sb     $t3, 0x5C($sp)
/* 3140 */ addiu  $a1, $zero, 0x32
.L3144:
/* 3144 */ slt    $at, $a0, $v0
/* 3148 */ beqz   $at, .L3158
/* 314C */ nop
/* 3150 */ b      .L31B0
/* 3154 */ andi   $v1, $v0, 0xFF
.L3158:
/* 3158 */ b      .L31B0
/* 315C */ andi   $v1, $a0, 0xFF
.L3160:
/* 3160 */ lw     $a0, GOT_data($gp)
/* 3164 */ lw     $t2, 0x58($sp)
/* 3168 */ or     $v1, $zero, $zero
/* 316C */ lh     $a0, %lo(data_14)($a0)
/* 3170 */ lbu    $a1, 0x5E($sp)
/* 3174 */ beqz   $a0, .L31B0
/* 3178 */ nop
/* 317C */ beqz   $t2, .L31A0
/* 3180 */ addiu  $a1, $zero, 0x2A
/* 3184 */ lh     $t4, 0x46($t2)
/* 3188 */ addiu  $at, $zero, 0x25
/* 318C */ andi   $v1, $a0, 0xFF
/* 3190 */ bnel   $t4, $at, .L31A4
/* 3194 */ addiu  $t9, $zero, 0x3
/* 3198 */ b      .L31B0
/* 319C */ addiu  $a1, $zero, 0x36
.L31A0:
/* 31A0 */ addiu  $t9, $zero, 0x3
.L31A4:
/* 31A4 */ sb     $t9, 0x5C($sp)
/* 31A8 */ b      .L31B0
/* 31AC */ andi   $v1, $a0, 0xFF
.L31B0:
/* 31B0 */ beql   $v1, $zero, .L3238
/* 31B4 */ lw     $ra, 0x44($sp)
/* 31B8 */ lw     $t6, GOT_data($gp)
/* 31BC */ lw     $t9, GOT_texLoad($gp)
/* 31C0 */ sll    $t5, $a1, 1
/* 31C4 */ addiu  $t6, $t6, %lo(data_9D8)
/* 31C8 */ addu   $t7, $t5, $t6
/* 31CC */ lh     $a0, 0x0($t7)
/* 31D0 */ jalr   $t9
/* 31D4 */ sb     $v1, 0x5F($sp)
/* 31D8 */ lw     $gp, 0x40($sp)
/* 31DC */ lbu    $v1, 0x5F($sp)
/* 31E0 */ lb     $a2, 0x5D($sp)
/* 31E4 */ lw     $s0, GOT_data($gp)
/* 31E8 */ lb     $a3, 0x5C($sp)
/* 31EC */ or     $a0, $s6, $zero
/* 31F0 */ addiu  $s0, $s0, %lo(data_68)
/* 31F4 */ sw     $v0, 0x0($s0)
/* 31F8 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 31FC */ or     $a1, $v0, $zero
/* 3200 */ sw     $zero, 0x10($sp)
/* 3204 */ sw     $zero, 0x14($sp)
/* 3208 */ sw     $zero, 0x1C($sp)
/* 320C */ sw     $v1, 0x18($sp)
/* 3210 */ addiu  $a2, $a2, 0x105
/* 3214 */ jalr   $t9
/* 3218 */ addiu  $a3, $a3, 0xA
/* 321C */ lw     $gp, 0x40($sp)
/* 3220 */ lw     $a0, 0x0($s0)
/* 3224 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3228 */ jalr   $t9
/* 322C */ nop
/* 3230 */ lw     $gp, 0x40($sp)
/* 3234 */ lw     $ra, 0x44($sp)
.L3238:
/* 3238 */ lw     $s0, 0x24($sp)
/* 323C */ lw     $s1, 0x28($sp)
/* 3240 */ lw     $s2, 0x2C($sp)
/* 3244 */ lw     $s3, 0x30($sp)
/* 3248 */ lw     $s4, 0x34($sp)
/* 324C */ lw     $s5, 0x38($sp)
/* 3250 */ lw     $s6, 0x3C($sp)
/* 3254 */ jr     $ra
/* 3258 */ addiu  $sp, $sp, 0xC8

# Lists the items of a page whose game bit is set, and loads their icons.
glabel hudBuildItemList
/* 325C */ lui    $gp, 0x0
/* 3260 */ ori    $gp, $gp, 0x0
/* 3264 */ nop
/* 3268 */ addiu  $sp, $sp, -0x278
/* 326C */ sw     $s2, 0x1C($sp)
/* 3270 */ sll    $s2, $a1, 24
/* 3274 */ sra    $t6, $s2, 24
/* 3278 */ or     $s2, $t6, $zero
/* 327C */ sw     $ra, 0x3C($sp)
/* 3280 */ sw     $fp, 0x38($sp)
/* 3284 */ sw     $gp, 0x34($sp)
/* 3288 */ sw     $s7, 0x30($sp)
/* 328C */ sw     $s6, 0x2C($sp)
/* 3290 */ sw     $s5, 0x28($sp)
/* 3294 */ sw     $s4, 0x24($sp)
/* 3298 */ sw     $s3, 0x20($sp)
/* 329C */ sw     $s1, 0x18($sp)
/* 32A0 */ sw     $s0, 0x14($sp)
/* 32A4 */ sw     $a0, 0x278($sp)
/* 32A8 */ sw     $a1, 0x27C($sp)
/* 32AC */ lw     $v0, GOT_bss($gp)
/* 32B0 */ lw     $v1, GOT_bss($gp)
/* 32B4 */ lw     $a3, GOT_bss($gp)
/* 32B8 */ lw     $a2, GOT_bss($gp)
/* 32BC */ lw     $a0, GOT_bss($gp)
/* 32C0 */ addiu  $s1, $sp, 0x164
/* 32C4 */ addiu  $s0, $sp, 0x64
/* 32C8 */ addiu  $s6, $zero, -0x1
/* 32CC */ addiu  $a1, $zero, 0x1
/* 32D0 */ addiu  $v0, $v0, %lo(bss_98)
/* 32D4 */ addiu  $v1, $v1, %lo(bss_198)
/* 32D8 */ addiu  $a3, $a3, %lo(bss_298)
/* 32DC */ addiu  $a2, $a2, %lo(bss_558)
/* 32E0 */ addiu  $a0, $a0, %lo(bss_598)
.L32E4:
/* 32E4 */ lw     $t7, 0x0($v0)
/* 32E8 */ lw     $t8, 0x0($v1)
/* 32EC */ addiu  $a2, $a2, 0x1
/* 32F0 */ sltu   $at, $a2, $a0
/* 32F4 */ addiu  $s1, $s1, 0x4
/* 32F8 */ addiu  $v0, $v0, 0x4
/* 32FC */ addiu  $s0, $s0, 0x4
/* 3300 */ addiu  $v1, $v1, 0x4
/* 3304 */ addiu  $a3, $a3, 0x2
/* 3308 */ sw     $zero, -0x4($v0)
/* 330C */ sh     $s6, -0x2($a3)
/* 3310 */ sb     $a1, -0x1($a2)
/* 3314 */ sw     $zero, -0x4($v1)
/* 3318 */ sw     $t7, -0x4($s1)
/* 331C */ bnez   $at, .L32E4
/* 3320 */ sw     $t8, -0x4($s0)
/* 3324 */ or     $s7, $zero, $zero
/* 3328 */ bnez   $s2, .L3550
/* 332C */ or     $fp, $zero, $zero
/* 3330 */ lw     $at, GOT_bss($gp)
/* 3334 */ lw     $t9, 0x278($sp)
/* 3338 */ sll    $t1, $zero, 2
/* 333C */ sh     $s6, %lo(bss_C7A)($at)
/* 3340 */ lh     $t0, 0x0($t9)
/* 3344 */ subu   $t1, $t1, $zero
/* 3348 */ sll    $t1, $t1, 2
/* 334C */ bltz   $t0, .L3694
/* 3350 */ addu   $s1, $t9, $t1
/* 3354 */ lh     $a0, 0x0($s1)
.L3358:
/* 3358 */ lw     $t9, GOT_bitTableGet($gp)
/* 335C */ jalr   $t9
/* 3360 */ nop
/* 3364 */ lw     $gp, 0x34($sp)
/* 3368 */ beqz   $v0, .L3534
/* 336C */ or     $s5, $v0, $zero
/* 3370 */ lw     $t3, GOT_data($gp)
/* 3374 */ lw     $t2, 0x278($sp)
/* 3378 */ sll    $v0, $s7, 2
/* 337C */ addiu  $t3, $t3, %lo(data_698)
/* 3380 */ bne    $t2, $t3, .L3450
/* 3384 */ sll    $t5, $s7, 1
/* 3388 */ lw     $t4, GOT_bss($gp)
/* 338C */ lw     $t6, GOT_bss($gp)
/* 3390 */ lw     $t7, GOT_bss($gp)
/* 3394 */ lw     $t8, GOT_bss($gp)
/* 3398 */ lw     $t0, GOT_bss($gp)
/* 339C */ lw     $t9, GOT_texLoad($gp)
/* 33A0 */ addiu  $t4, $t4, %lo(bss_98)
/* 33A4 */ addiu  $t6, $t6, %lo(bss_298)
/* 33A8 */ addiu  $t7, $t7, %lo(bss_318)
/* 33AC */ addiu  $t8, $t8, %lo(bss_558)
/* 33B0 */ addiu  $t0, $t0, %lo(bss_518)
/* 33B4 */ addu   $s2, $s7, $t0
/* 33B8 */ addu   $s4, $s7, $t8
/* 33BC */ addu   $s3, $v0, $t7
/* 33C0 */ addu   $s6, $t5, $t6
/* 33C4 */ addu   $s0, $v0, $t4
/* 33C8 */ jalr   $t9
/* 33CC */ lh     $a0, 0x4($s1)
/* 33D0 */ sw     $v0, 0x0($s0)
/* 33D4 */ lh     $t9, 0x4($s1)
/* 33D8 */ slti   $at, $s5, 0xB
/* 33DC */ lw     $gp, 0x34($sp)
/* 33E0 */ sh     $t9, 0x0($s6)
/* 33E4 */ lh     $t1, 0x0($s1)
/* 33E8 */ or     $a1, $s7, $zero
/* 33EC */ bnez   $at, .L33F8
/* 33F0 */ sw     $t1, 0x0($s3)
/* 33F4 */ addiu  $s5, $zero, 0xA
.L33F8:
/* 33F8 */ lw     $t9, GOT_text($gp)
/* 33FC */ sb     $s5, 0x0($s4)
/* 3400 */ lw     $a0, 0x278($sp)
/* 3404 */ addiu  $t9, $t9, %lo(hudCopyItemInfo)
/* 3408 */ jalr   $t9
/* 340C */ or     $a2, $fp, $zero
/* 3410 */ lh     $a0, 0x2($s1)
/* 3414 */ lw     $gp, 0x34($sp)
/* 3418 */ bltzl  $a0, .L3438
/* 341C */ addiu  $t2, $zero, 0x1
/* 3420 */ lw     $t9, GOT_bitTableGet($gp)
/* 3424 */ jalr   $t9
/* 3428 */ nop
/* 342C */ bnez   $v0, .L3444
/* 3430 */ lw     $gp, 0x34($sp)
/* 3434 */ addiu  $t2, $zero, 0x1
.L3438:
/* 3438 */ sb     $t2, 0x0($s2)
/* 343C */ b      .L3534
/* 3440 */ addiu  $s7, $s7, 0x1
.L3444:
/* 3444 */ sb     $zero, 0x0($s2)
/* 3448 */ b      .L3534
/* 344C */ addiu  $s7, $s7, 0x1
.L3450:
/* 3450 */ lh     $a0, 0x2($s1)
/* 3454 */ bltz   $a0, .L3470
/* 3458 */ nop
/* 345C */ lw     $t9, GOT_bitTableGet($gp)
/* 3460 */ jalr   $t9
/* 3464 */ nop
/* 3468 */ bnez   $v0, .L3534
/* 346C */ lw     $gp, 0x34($sp)
.L3470:
/* 3470 */ lw     $v1, GOT_bss($gp)
/* 3474 */ lw     $t3, GOT_bss($gp)
/* 3478 */ lw     $t5, GOT_bss($gp)
/* 347C */ lw     $t6, GOT_bss($gp)
/* 3480 */ lw     $t7, GOT_bss($gp)
/* 3484 */ lw     $t8, GOT_bss($gp)
/* 3488 */ lb     $v1, %lo(bss_C78)($v1)
/* 348C */ sll    $v0, $s7, 2
/* 3490 */ sll    $t4, $s7, 1
/* 3494 */ addiu  $t3, $t3, %lo(bss_98)
/* 3498 */ addiu  $t5, $t5, %lo(bss_298)
/* 349C */ addiu  $t6, $t6, %lo(bss_318)
/* 34A0 */ addiu  $t7, $t7, %lo(bss_558)
/* 34A4 */ addiu  $t8, $t8, %lo(bss_518)
/* 34A8 */ addu   $s2, $s7, $t8
/* 34AC */ addu   $s4, $s7, $t7
/* 34B0 */ addu   $s3, $v0, $t6
/* 34B4 */ addu   $s6, $t4, $t5
/* 34B8 */ beqz   $v1, .L34D4
/* 34BC */ addu   $s0, $v0, $t3
/* 34C0 */ lh     $t0, 0x0($s1)
/* 34C4 */ bne    $v1, $t0, .L34D4
/* 34C8 */ nop
/* 34CC */ lw     $at, GOT_bss($gp)
/* 34D0 */ sh     $s7, %lo(bss_C7A)($at)
.L34D4:
/* 34D4 */ lw     $t9, GOT_texLoad($gp)
/* 34D8 */ lh     $a0, 0x4($s1)
/* 34DC */ jalr   $t9
/* 34E0 */ nop
/* 34E4 */ sw     $v0, 0x0($s0)
/* 34E8 */ lh     $t9, 0x4($s1)
/* 34EC */ slti   $at, $s5, 0xB
/* 34F0 */ lw     $gp, 0x34($sp)
/* 34F4 */ sh     $t9, 0x0($s6)
/* 34F8 */ lh     $t1, 0x0($s1)
/* 34FC */ or     $a1, $s7, $zero
/* 3500 */ bnez   $at, .L350C
/* 3504 */ sw     $t1, 0x0($s3)
/* 3508 */ addiu  $s5, $zero, 0xA
.L350C:
/* 350C */ lw     $t9, GOT_text($gp)
/* 3510 */ sb     $s5, 0x0($s4)
/* 3514 */ lw     $a0, 0x278($sp)
/* 3518 */ addiu  $t9, $t9, %lo(hudCopyItemInfo)
/* 351C */ jalr   $t9
/* 3520 */ or     $a2, $fp, $zero
/* 3524 */ addiu  $t2, $zero, 0x1
/* 3528 */ lw     $gp, 0x34($sp)
/* 352C */ sb     $t2, 0x0($s2)
/* 3530 */ addiu  $s7, $s7, 0x1
.L3534:
/* 3534 */ lh     $a0, 0xC($s1)
/* 3538 */ addiu  $fp, $fp, 0x1
/* 353C */ addiu  $s1, $s1, 0xC
/* 3540 */ bgez   $a0, .L3358
/* 3544 */ nop
/* 3548 */ b      .L3694
/* 354C */ or     $fp, $zero, $zero
.L3550:
/* 3550 */ lw     $t9, GOT_objGetSidekick($gp)
/* 3554 */ jalr   $t9
/* 3558 */ nop
/* 355C */ lw     $gp, 0x34($sp)
/* 3560 */ beqz   $v0, .L3588
/* 3564 */ or     $a0, $v0, $zero
/* 3568 */ lw     $t3, 0x68($v0)
/* 356C */ lw     $t4, 0x0($t3)
/* 3570 */ lw     $t9, 0x38($t4)
/* 3574 */ jalr   $t9
/* 3578 */ nop
/* 357C */ lw     $gp, 0x34($sp)
/* 3580 */ b      .L358C
/* 3584 */ sw     $v0, 0x268($sp)
.L3588:
/* 3588 */ sw     $zero, 0x268($sp)
.L358C:
/* 358C */ lw     $t5, 0x268($sp)
/* 3590 */ lw     $t6, 0x278($sp)
/* 3594 */ beql   $t5, $s6, .L3698
/* 3598 */ addiu  $s1, $sp, 0x164
/* 359C */ lh     $t7, 0x0($t6)
/* 35A0 */ sll    $t8, $fp, 2
/* 35A4 */ subu   $t8, $t8, $fp
/* 35A8 */ bltz   $t7, .L3694
/* 35AC */ sll    $t8, $t8, 2
/* 35B0 */ addu   $s1, $t6, $t8
/* 35B4 */ lh     $a0, 0x0($s1)
/* 35B8 */ lw     $t0, 0x268($sp)
.L35BC:
/* 35BC */ sll    $v0, $s7, 2
/* 35C0 */ and    $t1, $a0, $t0
/* 35C4 */ beql   $t1, $zero, .L3680
/* 35C8 */ lh     $a0, 0xC($s1)
/* 35CC */ lw     $t9, GOT_bss($gp)
/* 35D0 */ lw     $t2, GOT_bss($gp)
/* 35D4 */ lw     $t3, GOT_bss($gp)
/* 35D8 */ addiu  $t9, $t9, %lo(bss_518)
/* 35DC */ lw     $t4, GOT_bss($gp)
/* 35E0 */ lw     $t5, GOT_bss($gp)
/* 35E4 */ addu   $s2, $s7, $t9
/* 35E8 */ lw     $t9, GOT_texLoad($gp)
/* 35EC */ addiu  $t2, $t2, %lo(bss_98)
/* 35F0 */ addiu  $t3, $t3, %lo(bss_318)
/* 35F4 */ addiu  $t4, $t4, %lo(bss_558)
/* 35F8 */ addiu  $t5, $t5, %lo(bss_198)
/* 35FC */ addu   $s5, $v0, $t5
/* 3600 */ addu   $s4, $s7, $t4
/* 3604 */ addu   $s3, $v0, $t3
/* 3608 */ addu   $s0, $v0, $t2
/* 360C */ jalr   $t9
/* 3610 */ lh     $a0, 0x4($s1)
/* 3614 */ addiu  $t7, $zero, 0x1
/* 3618 */ sw     $v0, 0x0($s0)
/* 361C */ sb     $t7, 0x0($s4)
/* 3620 */ lh     $a0, 0x6($s1)
/* 3624 */ lw     $gp, 0x34($sp)
/* 3628 */ beql   $s6, $a0, .L364C
/* 362C */ sw     $zero, 0x0($s5)
/* 3630 */ lw     $t9, GOT_texLoad($gp)
/* 3634 */ jalr   $t9
/* 3638 */ nop
/* 363C */ lw     $gp, 0x34($sp)
/* 3640 */ b      .L364C
/* 3644 */ sw     $v0, 0x0($s5)
/* 3648 */ sw     $zero, 0x0($s5)
.L364C:
/* 364C */ lw     $t9, GOT_text($gp)
/* 3650 */ lh     $t6, 0x2($s1)
/* 3654 */ lw     $a0, 0x278($sp)
/* 3658 */ addiu  $t9, $t9, %lo(hudCopyItemInfo)
/* 365C */ or     $a1, $s7, $zero
/* 3660 */ or     $a2, $fp, $zero
/* 3664 */ jalr   $t9
/* 3668 */ sw     $t6, 0x0($s3)
/* 366C */ addiu  $t8, $zero, 0x1
/* 3670 */ lw     $gp, 0x34($sp)
/* 3674 */ sb     $t8, 0x0($s2)
/* 3678 */ addiu  $s7, $s7, 0x1
/* 367C */ lh     $a0, 0xC($s1)
.L3680:
/* 3680 */ addiu  $fp, $fp, 0x1
/* 3684 */ addiu  $s1, $s1, 0xC
/* 3688 */ bgezl  $a0, .L35BC
/* 368C */ lw     $t0, 0x268($sp)
/* 3690 */ or     $fp, $zero, $zero
.L3694:
/* 3694 */ addiu  $s1, $sp, 0x164
.L3698:
/* 3698 */ addiu  $s0, $sp, 0x64
/* 369C */ addiu  $s2, $sp, 0x164
.L36A0:
/* 36A0 */ lw     $a0, 0x0($s1)
/* 36A4 */ beql   $a0, $zero, .L36C0
/* 36A8 */ lw     $a0, 0x0($s0)
/* 36AC */ lw     $t9, GOT_texFreeTexture($gp)
/* 36B0 */ jalr   $t9
/* 36B4 */ nop
/* 36B8 */ lw     $gp, 0x34($sp)
/* 36BC */ lw     $a0, 0x0($s0)
.L36C0:
/* 36C0 */ beql   $a0, $zero, .L36DC
/* 36C4 */ addiu  $s0, $s0, 0x4
/* 36C8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 36CC */ jalr   $t9
/* 36D0 */ nop
/* 36D4 */ lw     $gp, 0x34($sp)
/* 36D8 */ addiu  $s0, $s0, 0x4
.L36DC:
/* 36DC */ bne    $s0, $s2, .L36A0
/* 36E0 */ addiu  $s1, $s1, 0x4
/* 36E4 */ or     $v0, $s7, $zero
/* 36E8 */ lw     $ra, 0x3C($sp)
/* 36EC */ lw     $s0, 0x14($sp)
/* 36F0 */ lw     $s1, 0x18($sp)
/* 36F4 */ lw     $s2, 0x1C($sp)
/* 36F8 */ lw     $s3, 0x20($sp)
/* 36FC */ lw     $s4, 0x24($sp)
/* 3700 */ lw     $s5, 0x28($sp)
/* 3704 */ lw     $s6, 0x2C($sp)
/* 3708 */ lw     $s7, 0x30($sp)
/* 370C */ lw     $fp, 0x38($sp)
/* 3710 */ jr     $ra
/* 3714 */ addiu  $sp, $sp, 0x278

# Number of items of a page whose game bit is set.
glabel hudCountItems
/* 3718 */ lui    $gp, 0x0
/* 371C */ ori    $gp, $gp, 0x0
/* 3720 */ nop
/* 3724 */ addiu  $sp, $sp, -0x30
/* 3728 */ sw     $s3, 0x24($sp)
/* 372C */ sw     $a1, 0x34($sp)
/* 3730 */ sll    $t6, $a1, 24
/* 3734 */ sra    $a1, $t6, 24
/* 3738 */ or     $s3, $a0, $zero
/* 373C */ sw     $ra, 0x2C($sp)
/* 3740 */ sw     $gp, 0x28($sp)
/* 3744 */ sw     $s2, 0x20($sp)
/* 3748 */ sw     $s1, 0x1C($sp)
/* 374C */ sw     $s0, 0x18($sp)
/* 3750 */ or     $s1, $zero, $zero
/* 3754 */ bnez   $a1, .L37E4
/* 3758 */ or     $s2, $zero, $zero
/* 375C */ lh     $t8, 0x0($s3)
/* 3760 */ bltzl  $t8, .L3864
/* 3764 */ or     $v0, $s1, $zero
/* 3768 */ sll    $t9, $zero, 2
/* 376C */ lw     $s2, GOT_data($gp)
/* 3770 */ subu   $t9, $t9, $zero
/* 3774 */ sll    $t9, $t9, 2
/* 3778 */ addu   $s0, $s3, $t9
/* 377C */ lh     $a0, 0x0($s0)
/* 3780 */ addiu  $s2, $s2, %lo(data_698)
.L3784:
/* 3784 */ lw     $t9, GOT_bitTableGet($gp)
/* 3788 */ jalr   $t9
/* 378C */ nop
/* 3790 */ beqz   $v0, .L37CC
/* 3794 */ lw     $gp, 0x28($sp)
/* 3798 */ bnel   $s3, $s2, .L37AC
/* 379C */ lh     $a0, 0x2($s0)
/* 37A0 */ b      .L37CC
/* 37A4 */ addiu  $s1, $s1, 0x1
/* 37A8 */ lh     $a0, 0x2($s0)
.L37AC:
/* 37AC */ bltzl  $a0, .L37CC
/* 37B0 */ addiu  $s1, $s1, 0x1
/* 37B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 37B8 */ jalr   $t9
/* 37BC */ nop
/* 37C0 */ bnez   $v0, .L37CC
/* 37C4 */ lw     $gp, 0x28($sp)
/* 37C8 */ addiu  $s1, $s1, 0x1
.L37CC:
/* 37CC */ lh     $a0, 0xC($s0)
/* 37D0 */ addiu  $s0, $s0, 0xC
/* 37D4 */ bgez   $a0, .L3784
/* 37D8 */ nop
/* 37DC */ b      .L3864
/* 37E0 */ or     $v0, $s1, $zero
.L37E4:
/* 37E4 */ lw     $t9, GOT_objGetSidekick($gp)
/* 37E8 */ jalr   $t9
/* 37EC */ nop
/* 37F0 */ lw     $gp, 0x28($sp)
/* 37F4 */ beqz   $v0, .L381C
/* 37F8 */ or     $a0, $v0, $zero
/* 37FC */ lw     $t0, 0x68($v0)
/* 3800 */ lw     $t1, 0x0($t0)
/* 3804 */ lw     $t9, 0x38($t1)
/* 3808 */ jalr   $t9
/* 380C */ nop
/* 3810 */ lw     $gp, 0x28($sp)
/* 3814 */ b      .L3820
/* 3818 */ or     $v1, $v0, $zero
.L381C:
/* 381C */ or     $v1, $zero, $zero
.L3820:
/* 3820 */ blezl  $v1, .L3864
/* 3824 */ or     $v0, $s1, $zero
/* 3828 */ lh     $t2, 0x0($s3)
/* 382C */ sll    $t3, $s2, 2
/* 3830 */ subu   $t3, $t3, $s2
/* 3834 */ bltz   $t2, .L3860
/* 3838 */ sll    $t3, $t3, 2
/* 383C */ addu   $s0, $s3, $t3
/* 3840 */ lh     $a0, 0x0($s0)
.L3844:
/* 3844 */ beql   $a0, $zero, .L3854
/* 3848 */ lh     $a0, 0xC($s0)
/* 384C */ addiu  $s1, $s1, 0x1
/* 3850 */ lh     $a0, 0xC($s0)
.L3854:
/* 3854 */ addiu  $s0, $s0, 0xC
/* 3858 */ bgez   $a0, .L3844
/* 385C */ nop
.L3860:
/* 3860 */ or     $v0, $s1, $zero
.L3864:
/* 3864 */ lw     $ra, 0x2C($sp)
/* 3868 */ lw     $s0, 0x18($sp)
/* 386C */ lw     $s1, 0x1C($sp)
/* 3870 */ lw     $s2, 0x20($sp)
/* 3874 */ lw     $s3, 0x24($sp)
/* 3878 */ jr     $ra
/* 387C */ addiu  $sp, $sp, 0x30

# Copies text number and two bytes of an item to the page list.
glabel hudCopyItemInfo
/* 3880 */ lui    $gp, 0x0
/* 3884 */ ori    $gp, $gp, 0x0
/* 3888 */ nop
/* 388C */ sll    $t6, $a2, 2
/* 3890 */ subu   $t6, $t6, $a2
/* 3894 */ lw     $t9, GOT_bss($gp)
/* 3898 */ sll    $t6, $t6, 2
/* 389C */ addu   $v0, $a0, $t6
/* 38A0 */ lh     $t7, 0x8($v0)
/* 38A4 */ sll    $t8, $a1, 1
/* 38A8 */ addiu  $t9, $t9, %lo(bss_418)
/* 38AC */ lw     $t2, GOT_bss($gp)
/* 38B0 */ addu   $t0, $t8, $t9
/* 38B4 */ sh     $t7, 0x0($t0)
/* 38B8 */ lb     $t1, 0xA($v0)
/* 38BC */ addiu  $t2, $t2, %lo(bss_498)
/* 38C0 */ lw     $t5, GOT_bss($gp)
/* 38C4 */ addu   $t3, $a1, $t2
/* 38C8 */ sb     $t1, 0x0($t3)
/* 38CC */ lbu    $t4, 0xB($v0)
/* 38D0 */ addiu  $t5, $t5, %lo(bss_4D8)
/* 38D4 */ addu   $t6, $a1, $t5
/* 38D8 */ sb     $t4, 0x0($t6)
/* 38DC */ jr     $ra
/* 38E0 */ nop

# Finds frame n of an animated texture and loads it.
glabel hudLoadTextureFrame
/* 38E4 */ lui    $gp, 0x0
/* 38E8 */ ori    $gp, $gp, 0x0
/* 38EC */ nop
/* 38F0 */ addiu  $sp, $sp, -0x28
/* 38F4 */ sw     $ra, 0x1C($sp)
/* 38F8 */ sw     $gp, 0x18($sp)
/* 38FC */ sw     $a0, 0x28($sp)
/* 3900 */ lw     $t6, 0x28($sp)
/* 3904 */ or     $v1, $zero, $zero
/* 3908 */ blez   $a2, .L398C
/* 390C */ lw     $a3, 0x0($t6)
/* 3910 */ andi   $v0, $a2, 0x3
/* 3914 */ beqz   $v0, .L3940
/* 3918 */ or     $a0, $v0, $zero
/* 391C */ lw     $v0, 0x14($a1)
.L3920:
/* 3920 */ addiu  $v1, $v1, 0x1
/* 3924 */ beqz   $v0, .L3930
/* 3928 */ nop
/* 392C */ or     $a1, $v0, $zero
.L3930:
/* 3930 */ bnel   $a0, $v1, .L3920
/* 3934 */ lw     $v0, 0x14($a1)
/* 3938 */ beql   $v1, $a2, .L3990
/* 393C */ lw     $t7, 0x8($a1)
.L3940:
/* 3940 */ lw     $v0, 0x14($a1)
.L3944:
/* 3944 */ addiu  $v1, $v1, 0x4
/* 3948 */ beqz   $v0, .L3958
/* 394C */ nop
/* 3950 */ or     $a1, $v0, $zero
/* 3954 */ lw     $v0, 0x14($v0)
.L3958:
/* 3958 */ beqz   $v0, .L3968
/* 395C */ nop
/* 3960 */ or     $a1, $v0, $zero
/* 3964 */ lw     $v0, 0x14($v0)
.L3968:
/* 3968 */ beqz   $v0, .L3978
/* 396C */ nop
/* 3970 */ or     $a1, $v0, $zero
/* 3974 */ lw     $v0, 0x14($v0)
.L3978:
/* 3978 */ beqz   $v0, .L3984
/* 397C */ nop
/* 3980 */ or     $a1, $v0, $zero
.L3984:
/* 3984 */ bnel   $v1, $a2, .L3944
/* 3988 */ lw     $v0, 0x14($a1)
.L398C:
/* 398C */ lw     $t7, 0x8($a1)
.L3990:
/* 3990 */ lui    $at, 0x8000
/* 3994 */ ori    $at, $at, 0x20
/* 3998 */ lw     $t8, 0x0($t7)
/* 399C */ addu   $t9, $a1, $at
/* 39A0 */ sw     $t9, 0x4($a3)
/* 39A4 */ addiu  $a3, $a3, 0x8
/* 39A8 */ sw     $t8, -0x8($a3)
/* 39AC */ or     $v0, $a3, $zero
/* 39B0 */ lui    $t0, 0xDE00
/* 39B4 */ sw     $t0, 0x0($v0)
/* 39B8 */ lw     $t1, 0x8($a1)
/* 39BC */ lui    $at, 0x8000
/* 39C0 */ ori    $at, $at, 0x8
/* 39C4 */ addu   $t2, $t1, $at
/* 39C8 */ sw     $t2, 0x4($v0)
/* 39CC */ addiu  $a3, $a3, 0x8
/* 39D0 */ lw     $t9, GOT_texResetState($gp)
/* 39D4 */ sw     $a3, 0x24($sp)
/* 39D8 */ jalr   $t9
/* 39DC */ nop
/* 39E0 */ lw     $a3, 0x24($sp)
/* 39E4 */ lw     $t3, 0x28($sp)
/* 39E8 */ lw     $gp, 0x18($sp)
/* 39EC */ sw     $a3, 0x0($t3)
/* 39F0 */ lw     $ra, 0x1C($sp)
/* 39F4 */ jr     $ra
/* 39F8 */ addiu  $sp, $sp, 0x28

# Is the C button menu fully open?
glabel hudMenuIsOpen
/* 39FC */ lui    $gp, 0x0
/* 3A00 */ ori    $gp, $gp, 0x0
/* 3A04 */ nop
/* 3A08 */ lw     $t6, GOT_data($gp)
/* 3A0C */ lb     $t6, %lo(data_0)($t6)
/* 3A10 */ bnez   $t6, .L3A20
/* 3A14 */ nop
/* 3A18 */ jr     $ra
/* 3A1C */ or     $v0, $zero, $zero
.L3A20:
/* 3A20 */ lw     $t7, GOT_data($gp)
/* 3A24 */ lw     $t8, GOT_bss($gp)
/* 3A28 */ addiu  $v0, $zero, 0x1
/* 3A2C */ lh     $t7, %lo(data_C)($t7)
/* 3A30 */ lh     $t8, %lo(bss_C28)($t8)
/* 3A34 */ beq    $t7, $t8, .L3A44
/* 3A38 */ nop
/* 3A3C */ jr     $ra
/* 3A40 */ or     $v0, $zero, $zero
.L3A44:
/* 3A44 */ jr     $ra
/* 3A48 */ nop

# Is the C button menu fully closed?
glabel hudMenuIsClosed
/* 3A4C */ lui    $gp, 0x0
/* 3A50 */ ori    $gp, $gp, 0x0
/* 3A54 */ nop
/* 3A58 */ lw     $t6, GOT_data($gp)
/* 3A5C */ lb     $t6, %lo(data_0)($t6)
/* 3A60 */ beqz   $t6, .L3A70
/* 3A64 */ nop
/* 3A68 */ jr     $ra
/* 3A6C */ or     $v0, $zero, $zero
.L3A70:
/* 3A70 */ lw     $t7, GOT_bss($gp)
/* 3A74 */ addiu  $v0, $zero, 0x1
/* 3A78 */ lh     $t7, %lo(bss_C28)($t7)
/* 3A7C */ beqz   $t7, .L3A8C
/* 3A80 */ nop
/* 3A84 */ jr     $ra
/* 3A88 */ or     $v0, $zero, $zero
.L3A8C:
/* 3A8C */ jr     $ra
/* 3A90 */ nop

# Starts to close the C button menu.
glabel hudCloseMenu
/* 3A94 */ lui    $gp, 0x0
/* 3A98 */ ori    $gp, $gp, 0x0
/* 3A9C */ nop
/* 3AA0 */ lw     $at, GOT_data($gp)
/* 3AA4 */ sb     $zero, %lo(data_0)($at)
/* 3AA8 */ jr     $ra
/* 3AAC */ nop

# Starts to open the C button menu.
glabel hudOpenMenu
/* 3AB0 */ lui    $gp, 0x0
/* 3AB4 */ ori    $gp, $gp, 0x0
/* 3AB8 */ nop
/* 3ABC */ lw     $at, GOT_data($gp)
/* 3AC0 */ addiu  $t6, $zero, 0x1
/* 3AC4 */ sb     $t6, %lo(data_0)($at)
/* 3AC8 */ jr     $ra
/* 3ACC */ nop

# Height, opacity and scroll steps of the C button menu.
glabel hudAnimateMenu
/* 3AD0 */ lui    $gp, 0x0
/* 3AD4 */ ori    $gp, $gp, 0x0
/* 3AD8 */ nop
/* 3ADC */ lw     $a2, GOT_data($gp)
/* 3AE0 */ addiu  $a2, $a2, %lo(data_4)
/* 3AE4 */ lw     $v0, GOT_D_8008C950($gp)
/* 3AE8 */ lw     $t7, GOT_data($gp)
/* 3AEC */ lb     $t6, 0x0($a2)
/* 3AF0 */ lbu    $v0, 0x0($v0)
/* 3AF4 */ lb     $t7, %lo(data_8)($t7)
/* 3AF8 */ sllv   $t8, $v0, $t7
/* 3AFC */ subu   $t9, $t6, $t8
/* 3B00 */ sb     $t9, 0x0($a2)
/* 3B04 */ lb     $t0, 0x0($a2)
/* 3B08 */ bgez   $t0, .L3B14
/* 3B0C */ nop
/* 3B10 */ sb     $zero, 0x0($a2)
.L3B14:
/* 3B14 */ lw     $v1, GOT_data($gp)
/* 3B18 */ lb     $v1, %lo(data_0)($v1)
/* 3B1C */ beqz   $v1, .L3B68
/* 3B20 */ nop
/* 3B24 */ lw     $a0, GOT_data($gp)
/* 3B28 */ sll    $t2, $v0, 3
/* 3B2C */ addiu  $t5, $zero, 0xFF
/* 3B30 */ addiu  $a0, $a0, %lo(data_10)
/* 3B34 */ lh     $t1, 0x0($a0)
/* 3B38 */ addu   $t3, $t1, $t2
/* 3B3C */ sh     $t3, 0x0($a0)
/* 3B40 */ lh     $t4, 0x0($a0)
/* 3B44 */ slti   $at, $t4, 0x100
/* 3B48 */ bnez   $at, .L3B54
/* 3B4C */ nop
/* 3B50 */ sh     $t5, 0x0($a0)
.L3B54:
/* 3B54 */ lw     $a1, GOT_bss($gp)
/* 3B58 */ lw     $a3, GOT_bss($gp)
/* 3B5C */ lh     $a1, %lo(bss_C28)($a1)
/* 3B60 */ b      .L3BA4
/* 3B64 */ addiu  $a3, $a3, %lo(bss_C28)
.L3B68:
/* 3B68 */ lw     $a3, GOT_bss($gp)
/* 3B6C */ addiu  $a3, $a3, %lo(bss_C28)
/* 3B70 */ lh     $a1, 0x0($a3)
/* 3B74 */ bnez   $a1, .L3BA4
/* 3B78 */ nop
/* 3B7C */ lw     $a0, GOT_data($gp)
/* 3B80 */ sll    $t6, $v0, 3
/* 3B84 */ addiu  $a0, $a0, %lo(data_10)
/* 3B88 */ lh     $t7, 0x0($a0)
/* 3B8C */ subu   $t8, $t7, $t6
/* 3B90 */ sh     $t8, 0x0($a0)
/* 3B94 */ lh     $t9, 0x0($a0)
/* 3B98 */ bgez   $t9, .L3BA4
/* 3B9C */ nop
/* 3BA0 */ sh     $zero, 0x0($a0)
.L3BA4:
/* 3BA4 */ lw     $a0, GOT_data($gp)
/* 3BA8 */ beqz   $v1, .L3C20
/* 3BAC */ lh     $a0, %lo(data_10)($a0)
/* 3BB0 */ slti   $at, $a0, 0x41
/* 3BB4 */ bnez   $at, .L3C20
/* 3BB8 */ sll    $t0, $v0, 2
/* 3BBC */ lw     $v1, GOT_data($gp)
/* 3BC0 */ addu   $t1, $a1, $t0
/* 3BC4 */ sh     $t1, 0x0($a3)
/* 3BC8 */ lh     $t2, 0x0($a3)
/* 3BCC */ lh     $v1, %lo(data_C)($v1)
/* 3BD0 */ slt    $at, $v1, $t2
/* 3BD4 */ beqz   $at, .L3BF4
/* 3BD8 */ nop
/* 3BDC */ sh     $v1, 0x0($a3)
/* 3BE0 */ lw     $v1, GOT_data($gp)
/* 3BE4 */ lw     $a1, GOT_data($gp)
/* 3BE8 */ addiu  $v1, $v1, %lo(data_118)
/* 3BEC */ b      .L3C78
/* 3BF0 */ addiu  $a1, $a1, %lo(data_11C)
.L3BF4:
/* 3BF4 */ lw     $v1, GOT_data($gp)
/* 3BF8 */ lw     $a1, GOT_data($gp)
/* 3BFC */ addiu  $v1, $v1, %lo(data_118)
/* 3C00 */ addiu  $a1, $a1, %lo(data_11C)
/* 3C04 */ lb     $t3, 0x0($v1)
/* 3C08 */ lb     $t5, 0x0($a1)
/* 3C0C */ addiu  $t4, $t3, 0x1
/* 3C10 */ addiu  $t7, $t5, -0x1
/* 3C14 */ sb     $t4, 0x0($v1)
/* 3C18 */ b      .L3C78
/* 3C1C */ sb     $t7, 0x0($a1)
.L3C20:
/* 3C20 */ sll    $t6, $v0, 2
/* 3C24 */ subu   $t8, $a1, $t6
/* 3C28 */ sh     $t8, 0x0($a3)
/* 3C2C */ lh     $t9, 0x0($a3)
/* 3C30 */ bgez   $t9, .L3C50
/* 3C34 */ nop
/* 3C38 */ lw     $a1, GOT_data($gp)
/* 3C3C */ lw     $v1, GOT_data($gp)
/* 3C40 */ sh     $zero, 0x0($a3)
/* 3C44 */ addiu  $a1, $a1, %lo(data_11C)
/* 3C48 */ b      .L3C78
/* 3C4C */ addiu  $v1, $v1, %lo(data_118)
.L3C50:
/* 3C50 */ lw     $v1, GOT_data($gp)
/* 3C54 */ lw     $a1, GOT_data($gp)
/* 3C58 */ addiu  $v1, $v1, %lo(data_118)
/* 3C5C */ addiu  $a1, $a1, %lo(data_11C)
/* 3C60 */ lb     $t0, 0x0($v1)
/* 3C64 */ lb     $t2, 0x0($a1)
/* 3C68 */ addiu  $t1, $t0, -0x1
/* 3C6C */ addiu  $t3, $t2, 0x1
/* 3C70 */ sb     $t1, 0x0($v1)
/* 3C74 */ sb     $t3, 0x0($a1)
.L3C78:
/* 3C78 */ beqz   $a0, .L3D20
/* 3C7C */ nop
/* 3C80 */ lb     $t4, 0x0($a2)
/* 3C84 */ blezl  $t4, .L3CA8
/* 3C88 */ lb     $v0, 0x0($v1)
/* 3C8C */ lb     $t5, 0x0($v1)
/* 3C90 */ lb     $t6, 0x0($a1)
/* 3C94 */ addiu  $t7, $t5, 0x1
/* 3C98 */ addiu  $t8, $t6, 0x1
/* 3C9C */ sb     $t7, 0x0($v1)
/* 3CA0 */ sb     $t8, 0x0($a1)
/* 3CA4 */ lb     $v0, 0x0($v1)
.L3CA8:
/* 3CA8 */ slti   $at, $v0, 0x3
/* 3CAC */ bnez   $at, .L3CCC
/* 3CB0 */ nop
/* 3CB4 */ addiu  $t9, $v0, -0x3
.L3CB8:
/* 3CB8 */ sb     $t9, 0x0($v1)
/* 3CBC */ lb     $v0, 0x0($v1)
/* 3CC0 */ slti   $at, $v0, 0x3
/* 3CC4 */ beql   $at, $zero, .L3CB8
/* 3CC8 */ addiu  $t9, $v0, -0x3
.L3CCC:
/* 3CCC */ bgez   $v0, .L3CE4
/* 3CD0 */ addiu  $t0, $v0, 0x3
.L3CD4:
/* 3CD4 */ sb     $t0, 0x0($v1)
/* 3CD8 */ lb     $v0, 0x0($v1)
/* 3CDC */ bltzl  $v0, .L3CD4
/* 3CE0 */ addiu  $t0, $v0, 0x3
.L3CE4:
/* 3CE4 */ lb     $v0, 0x0($a1)
/* 3CE8 */ slti   $at, $v0, 0x3
/* 3CEC */ bnez   $at, .L3D08
/* 3CF0 */ addiu  $t1, $v0, -0x3
.L3CF4:
/* 3CF4 */ sb     $t1, 0x0($a1)
/* 3CF8 */ lb     $v0, 0x0($a1)
/* 3CFC */ slti   $at, $v0, 0x3
/* 3D00 */ beql   $at, $zero, .L3CF4
/* 3D04 */ addiu  $t1, $v0, -0x3
.L3D08:
/* 3D08 */ bgez   $v0, .L3D20
/* 3D0C */ addiu  $t2, $v0, 0x3
.L3D10:
/* 3D10 */ sb     $t2, 0x0($a1)
/* 3D14 */ lb     $v0, 0x0($a1)
/* 3D18 */ bltzl  $v0, .L3D10
/* 3D1C */ addiu  $t2, $v0, 0x3
.L3D20:
/* 3D20 */ jr     $ra
/* 3D24 */ nop

# Draws the pages of the C button menu with the items.
glabel hudDrawItemMenu
/* 3D28 */ lui    $gp, 0x0
/* 3D2C */ ori    $gp, $gp, 0x0
/* 3D30 */ nop
/* 3D34 */ addiu  $sp, $sp, -0x58
/* 3D38 */ sw     $ra, 0x2C($sp)
/* 3D3C */ sw     $gp, 0x28($sp)
/* 3D40 */ sw     $a0, 0x58($sp)
/* 3D44 */ sw     $a1, 0x5C($sp)
/* 3D48 */ sw     $a2, 0x60($sp)
/* 3D4C */ lw     $t9, GOT_objGetSidekick($gp)
/* 3D50 */ jalr   $t9
/* 3D54 */ nop
/* 3D58 */ lw     $gp, 0x28($sp)
/* 3D5C */ sw     $v0, 0x50($sp)
/* 3D60 */ lw     $t9, GOT_objGetPlayer($gp)
/* 3D64 */ jalr   $t9
/* 3D68 */ nop
/* 3D6C */ lw     $t6, 0x50($sp)
/* 3D70 */ lw     $gp, 0x28($sp)
/* 3D74 */ or     $t3, $zero, $zero
/* 3D78 */ beqz   $t6, .L3D90
/* 3D7C */ or     $a2, $zero, $zero
/* 3D80 */ lh     $t3, 0x46($t6)
/* 3D84 */ xori   $t7, $t3, 0x25
/* 3D88 */ sltiu  $t7, $t7, 0x1
/* 3D8C */ andi   $t3, $t7, 0xFF
.L3D90:
/* 3D90 */ lw     $v1, GOT_data($gp)
/* 3D94 */ lh     $v1, %lo(data_10)($v1)
/* 3D98 */ bnel   $v1, $zero, .L42BC
/* 3D9C */ mtc1   $zero, $f4
/* 3DA0 */ lw     $at, GOT_bss($gp)
/* 3DA4 */ mtc1   $zero, $f4
/* 3DA8 */ lwc1   $f6, %lo(bss_8C)($at)
/* 3DAC */ c.eq.s $f4, $f6
/* 3DB0 */ nop
/* 3DB4 */ bc1tl  .L42C8
/* 3DB8 */ lw     $t9, 0x58($sp)
/* 3DBC */ beqz   $v0, .L3E1C
/* 3DC0 */ or     $a1, $zero, $zero
/* 3DC4 */ lh     $t9, 0x46($v0)
/* 3DC8 */ addiu  $at, $zero, 0x1F
/* 3DCC */ addiu  $v0, $zero, 0x1
/* 3DD0 */ bne    $t9, $at, .L3DE0
/* 3DD4 */ nop
/* 3DD8 */ b      .L3DE0
/* 3DDC */ or     $v0, $zero, $zero
.L3DE0:
/* 3DE0 */ lw     $t7, GOT_data($gp)
/* 3DE4 */ lw     $t9, GOT_text($gp)
/* 3DE8 */ sll    $t6, $v0, 4
/* 3DEC */ addiu  $t7, $t7, %lo(data_8F0)
/* 3DF0 */ addu   $t8, $t6, $t7
/* 3DF4 */ lw     $a0, 0x0($t8)
/* 3DF8 */ addiu  $t9, $t9, %lo(hudCountItems)
/* 3DFC */ sb     $t3, 0x49($sp)
/* 3E00 */ jalr   $t9
/* 3E04 */ sb     $a2, 0x44($sp)
/* 3E08 */ lw     $gp, 0x28($sp)
/* 3E0C */ lbu    $a2, 0x44($sp)
/* 3E10 */ beqz   $v0, .L3E1C
/* 3E14 */ lbu    $t3, 0x49($sp)
/* 3E18 */ addiu  $a2, $zero, 0x2
.L3E1C:
/* 3E1C */ lw     $t9, 0x50($sp)
/* 3E20 */ beqz   $t9, .L3E8C
/* 3E24 */ nop
/* 3E28 */ lh     $t6, 0x46($t9)
/* 3E2C */ addiu  $at, $zero, 0x25
/* 3E30 */ addiu  $v0, $zero, 0x7
/* 3E34 */ bne    $t6, $at, .L3E44
/* 3E38 */ nop
/* 3E3C */ b      .L3E44
/* 3E40 */ addiu  $v0, $zero, 0x8
.L3E44:
/* 3E44 */ lw     $t8, GOT_data($gp)
/* 3E48 */ sll    $t7, $v0, 4
/* 3E4C */ addiu  $a1, $zero, 0x1
/* 3E50 */ addiu  $t8, $t8, %lo(data_8F0)
/* 3E54 */ addu   $t9, $t7, $t8
/* 3E58 */ lw     $a0, 0x0($t9)
/* 3E5C */ lw     $t9, GOT_text($gp)
/* 3E60 */ sb     $t3, 0x49($sp)
/* 3E64 */ sb     $a2, 0x44($sp)
/* 3E68 */ addiu  $t9, $t9, %lo(hudCountItems)
/* 3E6C */ jalr   $t9
/* 3E70 */ nop
/* 3E74 */ lw     $gp, 0x28($sp)
/* 3E78 */ lbu    $a2, 0x44($sp)
/* 3E7C */ beqz   $v0, .L3E8C
/* 3E80 */ lbu    $t3, 0x49($sp)
/* 3E84 */ ori    $t6, $a2, 0x4
/* 3E88 */ andi   $a2, $t6, 0xFF
.L3E8C:
/* 3E8C */ lw     $t9, GOT_text($gp)
/* 3E90 */ lw     $a0, GOT_data($gp)
/* 3E94 */ or     $a1, $zero, $zero
/* 3E98 */ addiu  $t9, $t9, %lo(hudCountItems)
/* 3E9C */ sb     $a2, 0x44($sp)
/* 3EA0 */ sb     $t3, 0x49($sp)
/* 3EA4 */ jalr   $t9
/* 3EA8 */ lw     $a0, %lo(data_950)($a0)
/* 3EAC */ lw     $gp, 0x28($sp)
/* 3EB0 */ lbu    $a2, 0x44($sp)
/* 3EB4 */ beqz   $v0, .L3EC4
/* 3EB8 */ lbu    $t3, 0x49($sp)
/* 3EBC */ ori    $t8, $a2, 0x1
/* 3EC0 */ andi   $a2, $t8, 0xFF
.L3EC4:
/* 3EC4 */ andi   $t6, $a2, 0x2
/* 3EC8 */ sw     $t6, 0x38($sp)
/* 3ECC */ beqz   $t6, .L3F60
/* 3ED0 */ or     $v1, $a2, $zero
/* 3ED4 */ lw     $t9, GOT_texLoad($gp)
/* 3ED8 */ lw     $a0, GOT_data($gp)
/* 3EDC */ addiu  $t8, $zero, 0x2F
/* 3EE0 */ sb     $t8, 0x4B($sp)
/* 3EE4 */ sw     $a2, 0x3C($sp)
/* 3EE8 */ sb     $t3, 0x49($sp)
/* 3EEC */ jalr   $t9
/* 3EF0 */ lh     $a0, %lo(data_A34+2)($a0)
/* 3EF4 */ lw     $gp, 0x28($sp)
/* 3EF8 */ lw     $a0, 0x58($sp)
/* 3EFC */ or     $a1, $v0, $zero
/* 3F00 */ lw     $t0, GOT_data($gp)
/* 3F04 */ lw     $at, GOT_bss($gp)
/* 3F08 */ addiu  $a2, $zero, 0x113
/* 3F0C */ addiu  $t0, $t0, %lo(data_68)
/* 3F10 */ sw     $v0, 0x0($t0)
/* 3F14 */ lwc1   $f8, %lo(bss_8C)($at)
/* 3F18 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 3F1C */ addiu  $a3, $zero, 0x19
/* 3F20 */ trunc.w.s $f10, $f8
/* 3F24 */ sw     $zero, 0x10($sp)
/* 3F28 */ sw     $zero, 0x14($sp)
/* 3F2C */ sw     $zero, 0x1C($sp)
/* 3F30 */ mfc1   $t6, $f10
/* 3F34 */ jalr   $t9
/* 3F38 */ sw     $t6, 0x18($sp)
/* 3F3C */ lw     $gp, 0x28($sp)
/* 3F40 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3F44 */ lw     $a0, GOT_data($gp)
/* 3F48 */ jalr   $t9
/* 3F4C */ lw     $a0, %lo(data_68)($a0)
/* 3F50 */ lw     $gp, 0x28($sp)
/* 3F54 */ lw     $v1, 0x3C($sp)
/* 3F58 */ b      .L4034
/* 3F5C */ lbu    $t3, 0x49($sp)
.L3F60:
/* 3F60 */ lw     $at, GOT_bss($gp)
/* 3F64 */ addiu  $t7, $zero, 0x29
/* 3F68 */ addiu  $t8, $zero, 0xFF
/* 3F6C */ sb     $t7, 0x4B($sp)
/* 3F70 */ sw     $t8, 0x10($sp)
/* 3F74 */ addiu  $t8, $zero, 0x1
/* 3F78 */ cfc1   $t7, $31
/* 3F7C */ ctc1   $t8, $31
/* 3F80 */ lwc1   $f16, %lo(bss_8C)($at)
/* 3F84 */ lw     $a1, GOT_bss($gp)
/* 3F88 */ addiu  $t9, $zero, 0xFF
/* 3F8C */ cvt.w.s $f18, $f16
/* 3F90 */ addiu  $t6, $zero, 0xFF
/* 3F94 */ sw     $t6, 0x18($sp)
/* 3F98 */ sw     $t9, 0x14($sp)
/* 3F9C */ cfc1   $t8, $31
/* 3FA0 */ lw     $a0, 0x58($sp)
/* 3FA4 */ addiu  $a2, $zero, 0x112
/* 3FA8 */ andi   $t8, $t8, 0x78
/* 3FAC */ addiu  $a3, $zero, 0x22
/* 3FB0 */ beqz   $t8, .L4000
/* 3FB4 */ addiu  $a1, $a1, %lo(bss_A90)
/* 3FB8 */ lui    $at, 0x4F00
/* 3FBC */ mtc1   $at, $f18
/* 3FC0 */ addiu  $t8, $zero, 0x1
/* 3FC4 */ sub.s  $f18, $f16, $f18
/* 3FC8 */ ctc1   $t8, $31
/* 3FCC */ nop
/* 3FD0 */ cvt.w.s $f18, $f18
/* 3FD4 */ cfc1   $t8, $31
/* 3FD8 */ nop
/* 3FDC */ andi   $t8, $t8, 0x78
/* 3FE0 */ bnez   $t8, .L3FF8
/* 3FE4 */ nop
/* 3FE8 */ mfc1   $t8, $f18
/* 3FEC */ lui    $at, 0x8000
/* 3FF0 */ b      .L4010
/* 3FF4 */ or     $t8, $t8, $at
.L3FF8:
/* 3FF8 */ b      .L4010
/* 3FFC */ addiu  $t8, $zero, -0x1
.L4000:
/* 4000 */ mfc1   $t8, $f18
/* 4004 */ nop
/* 4008 */ bltz   $t8, .L3FF8
/* 400C */ nop
.L4010:
/* 4010 */ lw     $t9, GOT_texDrawRects($gp)
/* 4014 */ ctc1   $t7, $31
/* 4018 */ sw     $t8, 0x1C($sp)
/* 401C */ sw     $v1, 0x3C($sp)
/* 4020 */ jalr   $t9
/* 4024 */ sb     $t3, 0x49($sp)
/* 4028 */ lw     $gp, 0x28($sp)
/* 402C */ lw     $v1, 0x3C($sp)
/* 4030 */ lbu    $t3, 0x49($sp)
.L4034:
/* 4034 */ andi   $v0, $v1, 0x4
/* 4038 */ beqz   $v0, .L4044
/* 403C */ lw     $t9, 0x50($sp)
/* 4040 */ bnez   $t9, .L4050
.L4044:
/* 4044 */ andi   $t6, $v1, 0x1
/* 4048 */ beqz   $t6, .L412C
/* 404C */ lw     $a0, 0x58($sp)
.L4050:
/* 4050 */ beqz   $v0, .L4084
/* 4054 */ lw     $t7, 0x50($sp)
/* 4058 */ beqz   $t7, .L4084
/* 405C */ andi   $t8, $v1, 0x1
/* 4060 */ beql   $t8, $zero, .L4088
/* 4064 */ lw     $t7, 0x38($sp)
/* 4068 */ beqz   $t3, .L407C
/* 406C */ addiu  $t6, $zero, 0x2B
/* 4070 */ addiu  $t9, $zero, 0x26
/* 4074 */ b      .L4098
/* 4078 */ sb     $t9, 0x4B($sp)
.L407C:
/* 407C */ b      .L4098
/* 4080 */ sb     $t6, 0x4B($sp)
.L4084:
/* 4084 */ lw     $t7, 0x38($sp)
.L4088:
/* 4088 */ addiu  $t8, $zero, 0x30
/* 408C */ beql   $t7, $zero, .L409C
/* 4090 */ lbu    $t9, 0x4B($sp)
/* 4094 */ sb     $t8, 0x4B($sp)
.L4098:
/* 4098 */ lbu    $t9, 0x4B($sp)
.L409C:
/* 409C */ lw     $t7, GOT_data($gp)
/* 40A0 */ sll    $t6, $t9, 1
/* 40A4 */ lw     $t9, GOT_texLoad($gp)
/* 40A8 */ addiu  $t7, $t7, %lo(data_9D8)
/* 40AC */ addu   $t8, $t6, $t7
/* 40B0 */ lh     $a0, 0x0($t8)
/* 40B4 */ jalr   $t9
/* 40B8 */ sb     $t3, 0x49($sp)
/* 40BC */ lw     $gp, 0x28($sp)
/* 40C0 */ lw     $a0, 0x58($sp)
/* 40C4 */ or     $a1, $v0, $zero
/* 40C8 */ lw     $v1, GOT_data($gp)
/* 40CC */ lw     $at, GOT_bss($gp)
/* 40D0 */ addiu  $a2, $zero, 0xF5
/* 40D4 */ addiu  $v1, $v1, %lo(data_68)
/* 40D8 */ sw     $v0, 0x0($v1)
/* 40DC */ lwc1   $f4, %lo(bss_8C)($at)
/* 40E0 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 40E4 */ addiu  $a3, $zero, 0x11
/* 40E8 */ trunc.w.s $f6, $f4
/* 40EC */ sw     $zero, 0x10($sp)
/* 40F0 */ sw     $zero, 0x14($sp)
/* 40F4 */ sw     $zero, 0x1C($sp)
/* 40F8 */ mfc1   $t6, $f6
/* 40FC */ jalr   $t9
/* 4100 */ sw     $t6, 0x18($sp)
/* 4104 */ lw     $gp, 0x28($sp)
/* 4108 */ lw     $t9, GOT_texFreeTexture($gp)
/* 410C */ lw     $a0, GOT_data($gp)
/* 4110 */ jalr   $t9
/* 4114 */ lw     $a0, %lo(data_68)($a0)
/* 4118 */ lw     $gp, 0x28($sp)
/* 411C */ lbu    $t3, 0x49($sp)
/* 4120 */ lw     $v1, GOT_data($gp)
/* 4124 */ b      .L42C4
/* 4128 */ lh     $v1, %lo(data_10)($v1)
.L412C:
/* 412C */ lw     $at, GOT_bss($gp)
/* 4130 */ addiu  $t7, $zero, 0xFF
/* 4134 */ sw     $t7, 0x10($sp)
/* 4138 */ addiu  $t7, $zero, 0x1
/* 413C */ cfc1   $t6, $31
/* 4140 */ ctc1   $t7, $31
/* 4144 */ lwc1   $f8, %lo(bss_8C)($at)
/* 4148 */ lw     $a1, GOT_bss($gp)
/* 414C */ addiu  $t8, $zero, 0xFF
/* 4150 */ cvt.w.s $f10, $f8
/* 4154 */ addiu  $t9, $zero, 0xFF
/* 4158 */ sw     $t9, 0x18($sp)
/* 415C */ sw     $t8, 0x14($sp)
/* 4160 */ cfc1   $t7, $31
/* 4164 */ addiu  $a2, $zero, 0xFC
/* 4168 */ addiu  $a3, $zero, 0x2B
/* 416C */ andi   $t7, $t7, 0x78
/* 4170 */ beqz   $t7, .L41C0
/* 4174 */ addiu  $a1, $a1, %lo(bss_A30)
/* 4178 */ lui    $at, 0x4F00
/* 417C */ mtc1   $at, $f10
/* 4180 */ addiu  $t7, $zero, 0x1
/* 4184 */ sub.s  $f10, $f8, $f10
/* 4188 */ ctc1   $t7, $31
/* 418C */ nop
/* 4190 */ cvt.w.s $f10, $f10
/* 4194 */ cfc1   $t7, $31
/* 4198 */ nop
/* 419C */ andi   $t7, $t7, 0x78
/* 41A0 */ bnez   $t7, .L41B8
/* 41A4 */ nop
/* 41A8 */ mfc1   $t7, $f10
/* 41AC */ lui    $at, 0x8000
/* 41B0 */ b      .L41D0
/* 41B4 */ or     $t7, $t7, $at
.L41B8:
/* 41B8 */ b      .L41D0
/* 41BC */ addiu  $t7, $zero, -0x1
.L41C0:
/* 41C0 */ mfc1   $t7, $f10
/* 41C4 */ nop
/* 41C8 */ bltz   $t7, .L41B8
/* 41CC */ nop
.L41D0:
/* 41D0 */ lw     $t9, GOT_texDrawRects($gp)
/* 41D4 */ ctc1   $t6, $31
/* 41D8 */ sw     $t7, 0x1C($sp)
/* 41DC */ jalr   $t9
/* 41E0 */ sb     $t3, 0x49($sp)
/* 41E4 */ lw     $gp, 0x28($sp)
/* 41E8 */ addiu  $t8, $zero, 0xFF
/* 41EC */ sw     $t8, 0x10($sp)
/* 41F0 */ lw     $at, GOT_bss($gp)
/* 41F4 */ addiu  $t8, $zero, 0x1
/* 41F8 */ cfc1   $t7, $31
/* 41FC */ ctc1   $t8, $31
/* 4200 */ lwc1   $f16, %lo(bss_8C)($at)
/* 4204 */ lw     $a1, GOT_bss($gp)
/* 4208 */ addiu  $t9, $zero, 0xFF
/* 420C */ cvt.w.s $f18, $f16
/* 4210 */ addiu  $t6, $zero, 0xFF
/* 4214 */ sw     $t6, 0x18($sp)
/* 4218 */ sw     $t9, 0x14($sp)
/* 421C */ cfc1   $t8, $31
/* 4220 */ lw     $a0, 0x58($sp)
/* 4224 */ addiu  $a2, $zero, 0xF6
/* 4228 */ andi   $t8, $t8, 0x78
/* 422C */ addiu  $a3, $zero, 0x1A
/* 4230 */ beqz   $t8, .L4280
/* 4234 */ addiu  $a1, $a1, %lo(bss_A60)
/* 4238 */ lui    $at, 0x4F00
/* 423C */ mtc1   $at, $f18
/* 4240 */ addiu  $t8, $zero, 0x1
/* 4244 */ sub.s  $f18, $f16, $f18
/* 4248 */ ctc1   $t8, $31
/* 424C */ nop
/* 4250 */ cvt.w.s $f18, $f18
/* 4254 */ cfc1   $t8, $31
/* 4258 */ nop
/* 425C */ andi   $t8, $t8, 0x78
/* 4260 */ bnez   $t8, .L4278
/* 4264 */ nop
/* 4268 */ mfc1   $t8, $f18
/* 426C */ lui    $at, 0x8000
/* 4270 */ b      .L4290
/* 4274 */ or     $t8, $t8, $at
.L4278:
/* 4278 */ b      .L4290
/* 427C */ addiu  $t8, $zero, -0x1
.L4280:
/* 4280 */ mfc1   $t8, $f18
/* 4284 */ nop
/* 4288 */ bltz   $t8, .L4278
/* 428C */ nop
.L4290:
/* 4290 */ lw     $t9, GOT_texDrawRects($gp)
/* 4294 */ ctc1   $t7, $31
/* 4298 */ sw     $t8, 0x1C($sp)
/* 429C */ jalr   $t9
/* 42A0 */ nop
/* 42A4 */ lw     $gp, 0x28($sp)
/* 42A8 */ lbu    $t3, 0x49($sp)
/* 42AC */ lw     $v1, GOT_data($gp)
/* 42B0 */ b      .L42C4
/* 42B4 */ lh     $v1, %lo(data_10)($v1)
/* 42B8 */ mtc1   $zero, $f4
.L42BC:
/* 42BC */ lw     $at, GOT_bss($gp)
/* 42C0 */ swc1   $f4, %lo(bss_8C)($at)
.L42C4:
/* 42C4 */ lw     $t9, 0x58($sp)
.L42C8:
/* 42C8 */ addiu  $a0, $sp, 0x54
/* 42CC */ addiu  $a2, $zero, 0x102
/* 42D0 */ lw     $t6, 0x0($t9)
/* 42D4 */ addiu  $a3, $zero, 0x33
/* 42D8 */ beqz   $v1, .L4364
/* 42DC */ sw     $t6, 0x54($sp)
/* 42E0 */ addiu  $t9, $zero, 0xFF
/* 42E4 */ sw     $t9, 0x18($sp)
/* 42E8 */ lw     $t9, GOT_texDrawRects($gp)
/* 42EC */ lw     $a1, GOT_bss($gp)
/* 42F0 */ addiu  $t7, $zero, 0xFF
/* 42F4 */ addiu  $t8, $zero, 0xFF
/* 42F8 */ sw     $t8, 0x14($sp)
/* 42FC */ sw     $t7, 0x10($sp)
/* 4300 */ sw     $v1, 0x1C($sp)
/* 4304 */ sb     $t3, 0x49($sp)
/* 4308 */ jalr   $t9
/* 430C */ addiu  $a1, $a1, %lo(bss_6E8)
/* 4310 */ lw     $gp, 0x28($sp)
/* 4314 */ addiu  $t6, $zero, 0xFF
/* 4318 */ addiu  $t7, $zero, 0xFF
/* 431C */ lw     $t9, GOT_data($gp)
/* 4320 */ lw     $a3, GOT_bss($gp)
/* 4324 */ lw     $a1, GOT_bss($gp)
/* 4328 */ lh     $t9, %lo(data_10)($t9)
/* 432C */ lh     $a3, %lo(bss_C28)($a3)
/* 4330 */ addiu  $t8, $zero, 0xFF
/* 4334 */ sw     $t9, 0x1C($sp)
/* 4338 */ lw     $t9, GOT_texDrawRects($gp)
/* 433C */ sw     $t8, 0x18($sp)
/* 4340 */ sw     $t7, 0x14($sp)
/* 4344 */ sw     $t6, 0x10($sp)
/* 4348 */ addiu  $a0, $sp, 0x54
/* 434C */ addiu  $a2, $zero, 0x102
/* 4350 */ addiu  $a1, $a1, %lo(bss_6D0)
/* 4354 */ jalr   $t9
/* 4358 */ addiu  $a3, $a3, 0x3B
/* 435C */ lw     $gp, 0x28($sp)
/* 4360 */ lbu    $t3, 0x49($sp)
.L4364:
/* 4364 */ lw     $t6, 0x50($sp)
/* 4368 */ beqz   $t6, .L45F4
/* 436C */ nop
/* 4370 */ lw     $v0, GOT_bss($gp)
/* 4374 */ addiu  $a1, $zero, 0x3
/* 4378 */ addiu  $at, $zero, 0x7
/* 437C */ lb     $v0, %lo(bss_C3E)($v0)
/* 4380 */ sra    $a0, $a1, 1
/* 4384 */ andi   $t2, $a0, 0xFF
/* 4388 */ beq    $v0, $at, .L439C
/* 438C */ or     $t5, $a1, $zero
/* 4390 */ addiu  $at, $zero, 0x8
/* 4394 */ bne    $v0, $at, .L43AC
/* 4398 */ nop
.L439C:
/* 439C */ lw     $t7, GOT_data($gp)
/* 43A0 */ lh     $t7, %lo(data_10)($t7)
/* 43A4 */ bnez   $t7, .L43C8
/* 43A8 */ nop
.L43AC:
/* 43AC */ lw     $at, GOT_bss($gp)
/* 43B0 */ mtc1   $zero, $f8
/* 43B4 */ lwc1   $f6, %lo(bss_64)($at)
/* 43B8 */ c.le.s $f8, $f6
/* 43BC */ nop
/* 43C0 */ bc1f   .L4408
/* 43C4 */ nop
.L43C8:
/* 43C8 */ lw     $v0, GOT_data($gp)
/* 43CC */ lw     $t9, GOT_D_8008C950($gp)
/* 43D0 */ addiu  $v0, $v0, %lo(data_14)
/* 43D4 */ lbu    $t9, 0x0($t9)
/* 43D8 */ lh     $t8, 0x0($v0)
/* 43DC */ sll    $t6, $t9, 3
/* 43E0 */ addu   $t7, $t8, $t6
/* 43E4 */ sh     $t7, 0x0($v0)
/* 43E8 */ lh     $t1, 0x0($v0)
/* 43EC */ addiu  $t9, $zero, 0xFF
/* 43F0 */ slti   $at, $t1, 0x100
/* 43F4 */ bnez   $at, .L443C
/* 43F8 */ nop
/* 43FC */ sh     $t9, 0x0($v0)
/* 4400 */ b      .L443C
/* 4404 */ lh     $t1, 0x0($v0)
.L4408:
/* 4408 */ lw     $v0, GOT_data($gp)
/* 440C */ lw     $t6, GOT_D_8008C950($gp)
/* 4410 */ addiu  $v0, $v0, %lo(data_14)
/* 4414 */ lbu    $t6, 0x0($t6)
/* 4418 */ lh     $t8, 0x0($v0)
/* 441C */ sll    $t7, $t6, 3
/* 4420 */ subu   $t9, $t8, $t7
/* 4424 */ sh     $t9, 0x0($v0)
/* 4428 */ lh     $t1, 0x0($v0)
/* 442C */ bgez   $t1, .L443C
/* 4430 */ nop
/* 4434 */ sh     $zero, 0x0($v0)
/* 4438 */ lh     $t1, 0x0($v0)
.L443C:
/* 443C */ beqz   $t1, .L45F4
/* 4440 */ andi   $t8, $t5, 0x1
/* 4444 */ lw     $t4, GOT_bss($gp)
/* 4448 */ sra    $t7, $a1, 1
/* 444C */ addu   $t9, $t7, $t2
/* 4450 */ addiu  $t4, $t4, %lo(bss_10)
/* 4454 */ lw     $t7, 0x24($t4)
/* 4458 */ addu   $ra, $t9, $t8
/* 445C */ or     $t5, $t8, $zero
/* 4460 */ andi   $t6, $ra, 0xFF
/* 4464 */ andi   $t8, $a1, 0x1
/* 4468 */ sw     $a1, 0x10($t4)
/* 446C */ sw     $a1, 0x4($t4)
/* 4470 */ or     $ra, $t6, $zero
/* 4474 */ sb     $t8, 0x45($sp)
/* 4478 */ blez   $t7, .L45F4
/* 447C */ or     $t0, $zero, $zero
/* 4480 */ or     $v1, $zero, $zero
.L4484:
/* 4484 */ lw     $t1, GOT_data($gp)
/* 4488 */ slt    $at, $v1, $t2
/* 448C */ beqz   $at, .L44AC
/* 4490 */ lh     $t1, %lo(data_14)($t1)
/* 4494 */ beqz   $t3, .L44A4
/* 4498 */ nop
/* 449C */ b      .L452C
/* 44A0 */ addiu  $v0, $zero, 0x38
.L44A4:
/* 44A4 */ b      .L452C
/* 44A8 */ addiu  $v0, $zero, 0x2D
.L44AC:
/* 44AC */ bne    $t2, $v1, .L44D4
/* 44B0 */ slt    $at, $v1, $ra
/* 44B4 */ beqz   $t5, .L44D4
/* 44B8 */ nop
/* 44BC */ beqz   $t3, .L44CC
/* 44C0 */ nop
/* 44C4 */ b      .L452C
/* 44C8 */ addiu  $v0, $zero, 0x39
.L44CC:
/* 44CC */ b      .L452C
/* 44D0 */ addiu  $v0, $zero, 0x2E
.L44D4:
/* 44D4 */ beqz   $at, .L44F4
/* 44D8 */ or     $v0, $ra, $zero
/* 44DC */ beqz   $t3, .L44EC
/* 44E0 */ nop
/* 44E4 */ b      .L452C
/* 44E8 */ addiu  $v0, $zero, 0xD
.L44EC:
/* 44EC */ b      .L452C
/* 44F0 */ addiu  $v0, $zero, 0xC
.L44F4:
/* 44F4 */ bne    $v0, $v1, .L451C
/* 44F8 */ lbu    $t9, 0x45($sp)
/* 44FC */ beqz   $t9, .L451C
/* 4500 */ nop
/* 4504 */ beqz   $t3, .L4514
/* 4508 */ nop
/* 450C */ b      .L452C
/* 4510 */ addiu  $v0, $zero, 0x10
.L4514:
/* 4514 */ b      .L452C
/* 4518 */ addiu  $v0, $zero, 0x33
.L451C:
/* 451C */ beqz   $t3, .L452C
/* 4520 */ addiu  $v0, $zero, 0x2C
/* 4524 */ b      .L452C
/* 4528 */ addiu  $v0, $zero, 0x37
.L452C:
/* 452C */ lw     $t8, GOT_bss($gp)
/* 4530 */ sll    $t6, $v0, 2
/* 4534 */ subu   $t6, $t6, $v0
/* 4538 */ sll    $t6, $t6, 3
/* 453C */ addiu  $t8, $t8, %lo(bss_6B8)
/* 4540 */ addu   $a1, $t6, $t8
/* 4544 */ addiu  $t6, $zero, 0xFA
/* 4548 */ sb     $ra, 0x46($sp)
/* 454C */ addiu  $a0, $sp, 0x54
/* 4550 */ bgez   $v1, .L4560
/* 4554 */ sra    $t7, $v1, 2
/* 4558 */ addiu  $at, $v1, 0x3
/* 455C */ sra    $t7, $at, 2
.L4560:
/* 4560 */ sll    $t9, $t7, 3
/* 4564 */ addu   $t9, $t9, $t7
/* 4568 */ subu   $a2, $t6, $t9
/* 456C */ addiu  $t9, $zero, 0xFF
/* 4570 */ sw     $t9, 0x18($sp)
/* 4574 */ lw     $t9, GOT_texDrawRects($gp)
/* 4578 */ bgez   $v1, .L458C
/* 457C */ andi   $a3, $v1, 0x3
/* 4580 */ beqz   $a3, .L458C
/* 4584 */ nop
/* 4588 */ addiu  $a3, $a3, -0x4
.L458C:
/* 458C */ sll    $t8, $a3, 3
/* 4590 */ addiu  $t6, $zero, 0xFF
/* 4594 */ addiu  $t7, $zero, 0xFF
/* 4598 */ sw     $t7, 0x10($sp)
/* 459C */ sw     $t6, 0x14($sp)
/* 45A0 */ addiu  $a3, $t8, 0x15
/* 45A4 */ sw     $t1, 0x1C($sp)
/* 45A8 */ sb     $t0, 0x42($sp)
/* 45AC */ sw     $t2, 0x38($sp)
/* 45B0 */ sb     $t3, 0x49($sp)
/* 45B4 */ jalr   $t9
/* 45B8 */ sb     $t5, 0x47($sp)
/* 45BC */ lw     $gp, 0x28($sp)
/* 45C0 */ lbu    $t0, 0x42($sp)
/* 45C4 */ lw     $t2, 0x38($sp)
/* 45C8 */ lw     $t4, GOT_bss($gp)
/* 45CC */ addiu  $t0, $t0, 0x1
/* 45D0 */ andi   $v1, $t0, 0xFF
/* 45D4 */ addiu  $t4, $t4, %lo(bss_10)
/* 45D8 */ lw     $t7, 0x24($t4)
/* 45DC */ or     $t0, $v1, $zero
/* 45E0 */ lbu    $t3, 0x49($sp)
/* 45E4 */ slt    $at, $v1, $t7
/* 45E8 */ lbu    $t5, 0x47($sp)
/* 45EC */ bnez   $at, .L4484
/* 45F0 */ lbu    $ra, 0x46($sp)
.L45F4:
/* 45F4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 45F8 */ addiu  $t6, $zero, 0xFF
/* 45FC */ sw     $t6, 0x10($sp)
/* 4600 */ addiu  $a0, $sp, 0x54
/* 4604 */ addiu  $a1, $zero, 0xFF
/* 4608 */ addiu  $a2, $zero, 0xFF
/* 460C */ jalr   $t9
/* 4610 */ addiu  $a3, $zero, 0xFF
/* 4614 */ lw     $t9, 0x54($sp)
/* 4618 */ lw     $t8, 0x58($sp)
/* 461C */ lw     $gp, 0x28($sp)
/* 4620 */ sw     $t9, 0x0($t8)
/* 4624 */ lw     $ra, 0x2C($sp)
/* 4628 */ jr     $ra
/* 462C */ addiu  $sp, $sp, 0x58

# Cuts the picture off at the edge of the opening menu.
glabel hudSetMenuScissor
/* 4630 */ lui    $gp, 0x0
/* 4634 */ ori    $gp, $gp, 0x0
/* 4638 */ nop
/* 463C */ addiu  $sp, $sp, -0x20
/* 4640 */ sw     $ra, 0x1C($sp)
/* 4644 */ sw     $gp, 0x18($sp)
/* 4648 */ lw     $t9, GOT_trackIsHighRes($gp)
/* 464C */ sw     $a0, 0x20($sp)
/* 4650 */ jalr   $t9
/* 4654 */ nop
/* 4658 */ lw     $gp, 0x18($sp)
/* 465C */ beqz   $v0, .L46E4
/* 4660 */ lw     $a0, 0x20($sp)
/* 4664 */ lw     $v1, 0x0($a0)
/* 4668 */ lw     $t8, GOT_bss($gp)
/* 466C */ lui    $t7, 0xED4E
/* 4670 */ addiu  $t6, $v1, 0x8
/* 4674 */ sw     $t6, 0x0($a0)
/* 4678 */ ori    $t7, $t7, 0xB0C1
/* 467C */ sw     $t7, 0x0($v1)
/* 4680 */ lh     $t8, %lo(bss_C28)($t8)
/* 4684 */ lw     $at, GOT_ro($gp)
/* 4688 */ mtc1   $t8, $f4
/* 468C */ lwc1   $f8, %lo(ro_70)($at)
/* 4690 */ lw     $at, GOT_ro($gp)
/* 4694 */ cvt.s.w $f6, $f4
/* 4698 */ lwc1   $f16, %lo(ro_74)($at)
/* 469C */ lui    $at, 0x4000
/* 46A0 */ mtc1   $at, $f4
/* 46A4 */ lui    $at, 0x4080
/* 46A8 */ mul.s  $f10, $f6, $f8
/* 46AC */ mtc1   $at, $f8
/* 46B0 */ lui    $at, 0x5B
/* 46B4 */ ori    $at, $at, 0xB000
/* 46B8 */ add.s  $f18, $f10, $f16
/* 46BC */ add.s  $f6, $f18, $f4
/* 46C0 */ mul.s  $f10, $f6, $f8
/* 46C4 */ trunc.w.s $f16, $f10
/* 46C8 */ mfc1   $t0, $f16
/* 46CC */ nop
/* 46D0 */ andi   $t1, $t0, 0xFFF
/* 46D4 */ or     $t2, $t1, $at
/* 46D8 */ sw     $t2, 0x4($v1)
/* 46DC */ b      .L4740
/* 46E0 */ lw     $ra, 0x1C($sp)
.L46E4:
/* 46E4 */ lw     $v1, 0x0($a0)
/* 46E8 */ lw     $t5, GOT_bss($gp)
/* 46EC */ lui    $t4, 0xED41
/* 46F0 */ addiu  $t3, $v1, 0x8
/* 46F4 */ sw     $t3, 0x0($a0)
/* 46F8 */ ori    $t4, $t4, 0x80EC
/* 46FC */ sw     $t4, 0x0($v1)
/* 4700 */ lh     $t5, %lo(bss_C28)($t5)
/* 4704 */ lui    $at, 0x4080
/* 4708 */ mtc1   $at, $f6
/* 470C */ addiu  $t6, $t5, 0x3D
/* 4710 */ mtc1   $t6, $f18
/* 4714 */ lui    $at, 0x49
/* 4718 */ ori    $at, $at, 0x8000
/* 471C */ cvt.s.w $f4, $f18
/* 4720 */ mul.s  $f8, $f4, $f6
/* 4724 */ trunc.w.s $f10, $f8
/* 4728 */ mfc1   $t8, $f10
/* 472C */ nop
/* 4730 */ andi   $t9, $t8, 0xFFF
/* 4734 */ or     $t0, $t9, $at
/* 4738 */ sw     $t0, 0x4($v1)
/* 473C */ lw     $ra, 0x1C($sp)
.L4740:
/* 4740 */ addiu  $sp, $sp, 0x20
/* 4744 */ jr     $ra
/* 4748 */ nop

# Sets the drawing area back to the whole screen.
glabel hudResetScissor
/* 474C */ lui    $gp, 0x0
/* 4750 */ ori    $gp, $gp, 0x0
/* 4754 */ nop
/* 4758 */ addiu  $sp, $sp, -0x20
/* 475C */ sw     $ra, 0x1C($sp)
/* 4760 */ sw     $gp, 0x18($sp)
/* 4764 */ sw     $a0, 0x20($sp)
/* 4768 */ lw     $t9, GOT_viGetSize($gp)
/* 476C */ jalr   $t9
/* 4770 */ nop
/* 4774 */ lui    $at, 0x4080
/* 4778 */ mtc1   $at, $f0
/* 477C */ lw     $gp, 0x18($sp)
/* 4780 */ lw     $a1, 0x20($sp)
/* 4784 */ andi   $t8, $v0, 0xFFFF
/* 4788 */ mtc1   $t8, $f4
/* 478C */ sra    $t3, $v0, 16
/* 4790 */ mtc1   $t3, $f16
/* 4794 */ cvt.s.w $f6, $f4
/* 4798 */ lw     $a0, 0x0($a1)
/* 479C */ lui    $t7, 0xED00
/* 47A0 */ addiu  $t6, $a0, 0x8
/* 47A4 */ cvt.s.w $f18, $f16
/* 47A8 */ mul.s  $f8, $f6, $f0
/* 47AC */ sw     $t6, 0x0($a1)
/* 47B0 */ sw     $t7, 0x0($a0)
/* 47B4 */ mul.s  $f4, $f18, $f0
/* 47B8 */ trunc.w.s $f10, $f8
/* 47BC */ trunc.w.s $f6, $f4
/* 47C0 */ mfc1   $t0, $f10
/* 47C4 */ mfc1   $t5, $f6
/* 47C8 */ andi   $t1, $t0, 0xFFF
/* 47CC */ sll    $t2, $t1, 12
/* 47D0 */ andi   $t6, $t5, 0xFFF
/* 47D4 */ or     $t7, $t2, $t6
/* 47D8 */ sw     $t7, 0x4($a0)
/* 47DC */ lw     $ra, 0x1C($sp)
/* 47E0 */ jr     $ra
/* 47E4 */ addiu  $sp, $sp, 0x20

# Is the info box fully closed?
glabel hudInfoIsClosed
/* 47E8 */ lui    $gp, 0x0
/* 47EC */ ori    $gp, $gp, 0x0
/* 47F0 */ nop
/* 47F4 */ lw     $t6, GOT_data($gp)
/* 47F8 */ lb     $t6, %lo(data_1C)($t6)
/* 47FC */ beqz   $t6, .L480C
/* 4800 */ nop
/* 4804 */ jr     $ra
/* 4808 */ or     $v0, $zero, $zero
.L480C:
/* 480C */ lw     $t7, GOT_bss($gp)
/* 4810 */ addiu  $v0, $zero, 0x1
/* 4814 */ lh     $t7, %lo(bss_C2A)($t7)
/* 4818 */ beqz   $t7, .L4828
/* 481C */ nop
/* 4820 */ jr     $ra
/* 4824 */ or     $v0, $zero, $zero
.L4828:
/* 4828 */ jr     $ra
/* 482C */ nop

# Starts to close the info box.
glabel hudCloseInfo
/* 4830 */ lui    $gp, 0x0
/* 4834 */ ori    $gp, $gp, 0x0
/* 4838 */ nop
/* 483C */ lw     $at, GOT_data($gp)
/* 4840 */ sb     $zero, %lo(data_1C)($at)
/* 4844 */ jr     $ra
/* 4848 */ nop

# Starts to open the info box.
glabel hudOpenInfo
/* 484C */ lui    $gp, 0x0
/* 4850 */ ori    $gp, $gp, 0x0
/* 4854 */ nop
/* 4858 */ lw     $at, GOT_data($gp)
/* 485C */ addiu  $t6, $zero, 0x1
/* 4860 */ sb     $t6, %lo(data_1C)($at)
/* 4864 */ jr     $ra
/* 4868 */ nop

# Height and opacity of the info box.
glabel hudAnimateInfo
/* 486C */ lui    $gp, 0x0
/* 4870 */ ori    $gp, $gp, 0x0
/* 4874 */ nop
/* 4878 */ addiu  $sp, $sp, -0x20
/* 487C */ sw     $ra, 0x1C($sp)
/* 4880 */ sw     $gp, 0x18($sp)
/* 4884 */ lw     $a1, GOT_data($gp)
/* 4888 */ lb     $a1, %lo(data_1C)($a1)
/* 488C */ beqz   $a1, .L48F0
/* 4890 */ nop
/* 4894 */ lw     $t6, GOT_data($gp)
/* 4898 */ lh     $t6, %lo(data_84)($t6)
/* 489C */ bnez   $t6, .L48F0
/* 48A0 */ nop
/* 48A4 */ lw     $v0, GOT_data($gp)
/* 48A8 */ lw     $t8, GOT_D_8008C950($gp)
/* 48AC */ addiu  $t2, $zero, 0xA0
/* 48B0 */ addiu  $v0, $v0, %lo(data_30)
/* 48B4 */ lbu    $t8, 0x0($t8)
/* 48B8 */ lh     $t7, 0x0($v0)
/* 48BC */ sll    $t9, $t8, 5
/* 48C0 */ addu   $t0, $t7, $t9
/* 48C4 */ sh     $t0, 0x0($v0)
/* 48C8 */ lh     $t1, 0x0($v0)
/* 48CC */ slti   $at, $t1, 0xA1
/* 48D0 */ bnez   $at, .L48DC
/* 48D4 */ nop
/* 48D8 */ sh     $t2, 0x0($v0)
.L48DC:
/* 48DC */ lw     $v1, GOT_bss($gp)
/* 48E0 */ lw     $a0, GOT_bss($gp)
/* 48E4 */ lh     $v1, %lo(bss_C2A)($v1)
/* 48E8 */ b      .L4934
/* 48EC */ addiu  $a0, $a0, %lo(bss_C2A)
.L48F0:
/* 48F0 */ lw     $a0, GOT_bss($gp)
/* 48F4 */ addiu  $a0, $a0, %lo(bss_C2A)
/* 48F8 */ lh     $v1, 0x0($a0)
/* 48FC */ bnez   $v1, .L4934
/* 4900 */ nop
/* 4904 */ lw     $v0, GOT_data($gp)
/* 4908 */ lw     $t4, GOT_D_8008C950($gp)
/* 490C */ addiu  $v0, $v0, %lo(data_30)
/* 4910 */ lbu    $t4, 0x0($t4)
/* 4914 */ lh     $t3, 0x0($v0)
/* 4918 */ sll    $t5, $t4, 5
/* 491C */ subu   $t6, $t3, $t5
/* 4920 */ sh     $t6, 0x0($v0)
/* 4924 */ lh     $t8, 0x0($v0)
/* 4928 */ bgez   $t8, .L4934
/* 492C */ nop
/* 4930 */ sh     $zero, 0x0($v0)
.L4934:
/* 4934 */ lw     $a2, GOT_data($gp)
/* 4938 */ lw     $v0, GOT_D_8008C950($gp)
/* 493C */ addiu  $at, $zero, 0xA0
/* 4940 */ lh     $a2, %lo(data_30)($a2)
/* 4944 */ beqz   $a1, .L49B8
/* 4948 */ lbu    $v0, 0x0($v0)
/* 494C */ bne    $a2, $at, .L49B8
/* 4950 */ sll    $t7, $v0, 2
/* 4954 */ lw     $a1, GOT_data($gp)
/* 4958 */ addu   $t9, $v1, $t7
/* 495C */ sh     $t9, 0x0($a0)
/* 4960 */ lh     $t0, 0x0($a0)
/* 4964 */ lh     $a1, %lo(data_24)($a1)
/* 4968 */ slt    $at, $a1, $t0
/* 496C */ beqz   $at, .L498C
/* 4970 */ nop
/* 4974 */ sh     $a1, 0x0($a0)
/* 4978 */ lw     $a0, GOT_data($gp)
/* 497C */ lw     $v1, GOT_data($gp)
/* 4980 */ addiu  $a0, $a0, %lo(data_124)
/* 4984 */ b      .L4A10
/* 4988 */ addiu  $v1, $v1, %lo(data_120)
.L498C:
/* 498C */ lw     $v1, GOT_data($gp)
/* 4990 */ lw     $a0, GOT_data($gp)
/* 4994 */ addiu  $v1, $v1, %lo(data_120)
/* 4998 */ addiu  $a0, $a0, %lo(data_124)
/* 499C */ lb     $t1, 0x0($v1)
/* 49A0 */ lb     $t4, 0x0($a0)
/* 49A4 */ addiu  $t2, $t1, 0x1
/* 49A8 */ addiu  $t3, $t4, -0x1
/* 49AC */ sb     $t2, 0x0($v1)
/* 49B0 */ b      .L4A10
/* 49B4 */ sb     $t3, 0x0($a0)
.L49B8:
/* 49B8 */ sll    $t5, $v0, 2
/* 49BC */ subu   $t6, $v1, $t5
/* 49C0 */ sh     $t6, 0x0($a0)
/* 49C4 */ lh     $t8, 0x0($a0)
/* 49C8 */ bgez   $t8, .L49E8
/* 49CC */ nop
/* 49D0 */ sh     $zero, 0x0($a0)
/* 49D4 */ lw     $a0, GOT_data($gp)
/* 49D8 */ lw     $v1, GOT_data($gp)
/* 49DC */ addiu  $a0, $a0, %lo(data_124)
/* 49E0 */ b      .L4A10
/* 49E4 */ addiu  $v1, $v1, %lo(data_120)
.L49E8:
/* 49E8 */ lw     $v1, GOT_data($gp)
/* 49EC */ lw     $a0, GOT_data($gp)
/* 49F0 */ addiu  $v1, $v1, %lo(data_120)
/* 49F4 */ addiu  $a0, $a0, %lo(data_124)
/* 49F8 */ lb     $t7, 0x0($v1)
/* 49FC */ lb     $t0, 0x0($a0)
/* 4A00 */ addiu  $t9, $t7, -0x1
/* 4A04 */ addiu  $t1, $t0, 0x1
/* 4A08 */ sb     $t9, 0x0($v1)
/* 4A0C */ sb     $t1, 0x0($a0)
.L4A10:
/* 4A10 */ bnel   $a2, $zero, .L4A48
/* 4A14 */ lb     $v0, 0x0($v1)
/* 4A18 */ lw     $a0, GOT_data($gp)
/* 4A1C */ lw     $a0, %lo(data_34)($a0)
/* 4A20 */ beql   $a0, $zero, .L4AC8
/* 4A24 */ lw     $ra, 0x1C($sp)
/* 4A28 */ lw     $t9, GOT_mmFree($gp)
/* 4A2C */ jalr   $t9
/* 4A30 */ nop
/* 4A34 */ lw     $gp, 0x18($sp)
/* 4A38 */ lw     $at, GOT_data($gp)
/* 4A3C */ b      .L4AC4
/* 4A40 */ sw     $zero, %lo(data_34)($at)
/* 4A44 */ lb     $v0, 0x0($v1)
.L4A48:
/* 4A48 */ slti   $at, $v0, 0x3
/* 4A4C */ bnez   $at, .L4A68
/* 4A50 */ addiu  $t2, $v0, -0x3
.L4A54:
/* 4A54 */ sb     $t2, 0x0($v1)
/* 4A58 */ lb     $v0, 0x0($v1)
/* 4A5C */ slti   $at, $v0, 0x3
/* 4A60 */ beql   $at, $zero, .L4A54
/* 4A64 */ addiu  $t2, $v0, -0x3
.L4A68:
/* 4A68 */ bgez   $v0, .L4A80
/* 4A6C */ addiu  $t4, $v0, 0x3
.L4A70:
/* 4A70 */ sb     $t4, 0x0($v1)
/* 4A74 */ lb     $v0, 0x0($v1)
/* 4A78 */ bltzl  $v0, .L4A70
/* 4A7C */ addiu  $t4, $v0, 0x3
.L4A80:
/* 4A80 */ lb     $v0, 0x0($a0)
/* 4A84 */ slti   $at, $v0, 0x3
/* 4A88 */ bnez   $at, .L4AA4
/* 4A8C */ addiu  $t3, $v0, -0x3
.L4A90:
/* 4A90 */ sb     $t3, 0x0($a0)
/* 4A94 */ lb     $v0, 0x0($a0)
/* 4A98 */ slti   $at, $v0, 0x3
/* 4A9C */ beql   $at, $zero, .L4A90
/* 4AA0 */ addiu  $t3, $v0, -0x3
.L4AA4:
/* 4AA4 */ bgez   $v0, .L4ABC
/* 4AA8 */ addiu  $t5, $v0, 0x3
.L4AAC:
/* 4AAC */ sb     $t5, 0x0($a0)
/* 4AB0 */ lb     $v0, 0x0($a0)
/* 4AB4 */ bltzl  $v0, .L4AAC
/* 4AB8 */ addiu  $t5, $v0, 0x3
.L4ABC:
/* 4ABC */ sb     $zero, 0x0($v1)
/* 4AC0 */ sb     $zero, 0x0($a0)
.L4AC4:
/* 4AC4 */ lw     $ra, 0x1C($sp)
.L4AC8:
/* 4AC8 */ addiu  $sp, $sp, 0x20
/* 4ACC */ jr     $ra
/* 4AD0 */ nop

# Draws the info box.
glabel hudDrawInfo
/* 4AD4 */ lui    $gp, 0x0
/* 4AD8 */ ori    $gp, $gp, 0x0
/* 4ADC */ nop
/* 4AE0 */ addiu  $sp, $sp, -0x110
/* 4AE4 */ sw     $ra, 0x2C($sp)
/* 4AE8 */ sw     $gp, 0x28($sp)
/* 4AEC */ sw     $s1, 0x24($sp)
/* 4AF0 */ sw     $s0, 0x20($sp)
/* 4AF4 */ sw     $a0, 0x110($sp)
/* 4AF8 */ sw     $a1, 0x114($sp)
/* 4AFC */ sw     $a2, 0x118($sp)
/* 4B00 */ lw     $t6, GOT_data($gp)
/* 4B04 */ lw     $t7, 0x110($sp)
/* 4B08 */ lh     $t6, %lo(data_30)($t6)
/* 4B0C */ beql   $t6, $zero, .L55F8
/* 4B10 */ lw     $ra, 0x2C($sp)
/* 4B14 */ lw     $t8, 0x0($t7)
/* 4B18 */ lui    $t9, 0xFC11
/* 4B1C */ ori    $t9, $t9, 0x9623
/* 4B20 */ sw     $t8, 0xF4($sp)
/* 4B24 */ lui    $t6, 0xFF2F
/* 4B28 */ ori    $t6, $t6, 0xFFFF
/* 4B2C */ sw     $t6, 0x4($t8)
/* 4B30 */ sw     $t9, 0x0($t8)
/* 4B34 */ lw     $t9, GOT_dlSetCombine($gp)
/* 4B38 */ addiu  $a0, $sp, 0xF4
/* 4B3C */ jalr   $t9
/* 4B40 */ nop
/* 4B44 */ lw     $gp, 0x28($sp)
/* 4B48 */ lw     $t7, 0xF4($sp)
/* 4B4C */ lui    $t9, 0xEF00
/* 4B50 */ lui    $t8, 0x50
/* 4B54 */ ori    $t8, $t8, 0x4240
/* 4B58 */ ori    $t9, $t9, 0xC00
/* 4B5C */ sw     $t9, 0x0($t7)
/* 4B60 */ sw     $t8, 0x4($t7)
/* 4B64 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 4B68 */ addiu  $a0, $sp, 0xF4
/* 4B6C */ jalr   $t9
/* 4B70 */ nop
/* 4B74 */ lw     $gp, 0x28($sp)
/* 4B78 */ lw     $t6, 0xF4($sp)
/* 4B7C */ lui    $t7, 0x20
/* 4B80 */ ori    $t7, $t7, 0x4
/* 4B84 */ lui    $t9, 0xD900
/* 4B88 */ sw     $t9, 0x0($t6)
/* 4B8C */ sw     $t7, 0x4($t6)
/* 4B90 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 4B94 */ addiu  $a0, $sp, 0xF4
/* 4B98 */ jalr   $t9
/* 4B9C */ nop
/* 4BA0 */ lw     $gp, 0x28($sp)
/* 4BA4 */ addiu  $a0, $sp, 0xF4
/* 4BA8 */ addiu  $a1, $zero, 0xFF
/* 4BAC */ lw     $t8, GOT_data($gp)
/* 4BB0 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 4BB4 */ addiu  $a2, $zero, 0xFF
/* 4BB8 */ lh     $t8, %lo(data_30)($t8)
/* 4BBC */ addiu  $a3, $zero, 0xFF
/* 4BC0 */ jalr   $t9
/* 4BC4 */ sw     $t8, 0x10($sp)
/* 4BC8 */ lw     $gp, 0x28($sp)
/* 4BCC */ addiu  $a0, $sp, 0xF4
/* 4BD0 */ or     $a2, $zero, $zero
/* 4BD4 */ lw     $v1, GOT_data($gp)
/* 4BD8 */ lw     $t8, GOT_bss($gp)
/* 4BDC */ lw     $t1, GOT_data($gp)
/* 4BE0 */ lh     $v1, %lo(data_2C)($v1)
/* 4BE4 */ lh     $t8, %lo(bss_C2A)($t8)
/* 4BE8 */ lw     $s1, GOT_data($gp)
/* 4BEC */ sll    $t9, $v1, 2
/* 4BF0 */ or     $v1, $t9, $zero
/* 4BF4 */ sll    $t9, $t8, 2
/* 4BF8 */ lh     $t1, %lo(data_20)($t1)
/* 4BFC */ sw     $t9, 0x100($sp)
/* 4C00 */ lw     $t9, GOT_text($gp)
/* 4C04 */ lh     $s1, %lo(data_28)($s1)
/* 4C08 */ lw     $a1, GOT_bss($gp)
/* 4C0C */ sll    $t6, $t1, 2
/* 4C10 */ addiu  $t1, $t6, -0x40
/* 4C14 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 4C18 */ sll    $t7, $s1, 2
/* 4C1C */ or     $s1, $t7, $zero
/* 4C20 */ sw     $t1, 0x104($sp)
/* 4C24 */ sw     $v1, 0x10C($sp)
/* 4C28 */ jalr   $t9
/* 4C2C */ lw     $a1, %lo(bss_5E0)($a1)
/* 4C30 */ lw     $gp, 0x28($sp)
/* 4C34 */ lw     $v1, 0x10C($sp)
/* 4C38 */ lw     $t1, 0x104($sp)
/* 4C3C */ lw     $v0, 0xF4($sp)
/* 4C40 */ lw     $t9, 0x100($sp)
/* 4C44 */ addu   $t2, $v1, $t1
/* 4C48 */ andi   $t5, $t2, 0xFFF
/* 4C4C */ sll    $t8, $t5, 12
/* 4C50 */ lui    $at, 0xE400
/* 4C54 */ addiu  $t7, $v0, 0x8
/* 4C58 */ addu   $ra, $s1, $t9
/* 4C5C */ andi   $t4, $ra, 0xFFF
/* 4C60 */ sw     $t7, 0xF4($sp)
/* 4C64 */ or     $t6, $t8, $at
/* 4C68 */ or     $t7, $t6, $t4
/* 4C6C */ subu   $t3, $v1, $t1
/* 4C70 */ andi   $s0, $t3, 0xFFF
/* 4C74 */ andi   $t9, $s1, 0xFFF
/* 4C78 */ or     $t5, $t8, $zero
/* 4C7C */ sw     $t7, 0x0($v0)
/* 4C80 */ sll    $t8, $s0, 12
/* 4C84 */ or     $t7, $t8, $t9
/* 4C88 */ sw     $t9, 0x48($sp)
/* 4C8C */ or     $s0, $t8, $zero
/* 4C90 */ sw     $t7, 0x4($v0)
/* 4C94 */ lw     $t8, 0xF4($sp)
/* 4C98 */ lui    $t6, 0xE100
/* 4C9C */ addiu  $a0, $sp, 0xF4
/* 4CA0 */ addiu  $t9, $t8, 0x8
/* 4CA4 */ sw     $t9, 0xF4($sp)
/* 4CA8 */ sw     $zero, 0x4($t8)
/* 4CAC */ sw     $t6, 0x0($t8)
/* 4CB0 */ lw     $t7, 0xF4($sp)
/* 4CB4 */ lui    $t6, 0x400
/* 4CB8 */ ori    $t6, $t6, 0x400
/* 4CBC */ addiu  $t8, $t7, 0x8
/* 4CC0 */ sw     $t8, 0xF4($sp)
/* 4CC4 */ lui    $t9, 0xF100
/* 4CC8 */ sw     $t9, 0x0($t7)
/* 4CCC */ sw     $t6, 0x4($t7)
/* 4CD0 */ lw     $t8, GOT_D_80092A90($gp)
/* 4CD4 */ addiu  $t7, $zero, 0x1
/* 4CD8 */ lw     $t9, GOT_text($gp)
/* 4CDC */ lw     $t8, 0x0($t8)
/* 4CE0 */ lw     $a1, GOT_bss($gp)
/* 4CE4 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 4CE8 */ sb     $t7, 0x28($t8)
/* 4CEC */ sw     $ra, 0x54($sp)
/* 4CF0 */ sw     $t5, 0x5C($sp)
/* 4CF4 */ sw     $t4, 0x58($sp)
/* 4CF8 */ sw     $t3, 0x50($sp)
/* 4CFC */ sw     $t2, 0x60($sp)
/* 4D00 */ or     $a2, $zero, $zero
/* 4D04 */ jalr   $t9
/* 4D08 */ lw     $a1, %lo(bss_5DC)($a1)
/* 4D0C */ lw     $gp, 0x28($sp)
/* 4D10 */ lw     $t2, 0x60($sp)
/* 4D14 */ lw     $t3, 0x50($sp)
/* 4D18 */ lw     $t4, 0x58($sp)
/* 4D1C */ lui    $t5, 0xE100
/* 4D20 */ lui    $ra, 0xF100
/* 4D24 */ lw     $v0, 0xF4($sp)
/* 4D28 */ lui    $at, 0xE400
/* 4D2C */ or     $t7, $s0, $at
/* 4D30 */ addiu  $t6, $v0, 0x8
/* 4D34 */ sw     $t6, 0xF4($sp)
/* 4D38 */ or     $t8, $t7, $t4
/* 4D3C */ sw     $t8, 0x0($v0)
/* 4D40 */ lw     $t7, 0x48($sp)
/* 4D44 */ addiu  $a2, $t3, -0x40
/* 4D48 */ andi   $t9, $a2, 0xFFF
/* 4D4C */ sll    $t6, $t9, 12
/* 4D50 */ or     $t8, $t6, $t7
/* 4D54 */ sw     $t8, 0x4($v0)
/* 4D58 */ lw     $t9, 0xF4($sp)
/* 4D5C */ addiu  $a0, $t2, 0x40
/* 4D60 */ lui    $at, 0xE400
/* 4D64 */ addiu  $t6, $t9, 0x8
/* 4D68 */ sw     $t6, 0xF4($sp)
/* 4D6C */ sw     $zero, 0x4($t9)
/* 4D70 */ sw     $t5, 0x0($t9)
/* 4D74 */ lw     $t7, 0xF4($sp)
/* 4D78 */ lui    $t9, 0x400
/* 4D7C */ ori    $t9, $t9, 0x400
/* 4D80 */ addiu  $t8, $t7, 0x8
/* 4D84 */ sw     $t8, 0xF4($sp)
/* 4D88 */ sw     $t9, 0x4($t7)
/* 4D8C */ sw     $ra, 0x0($t7)
/* 4D90 */ lw     $t7, GOT_D_80092A90($gp)
/* 4D94 */ addiu  $t6, $zero, 0x1
/* 4D98 */ lw     $t7, 0x0($t7)
/* 4D9C */ sb     $t6, 0x28($t7)
/* 4DA0 */ lw     $a1, 0xF4($sp)
/* 4DA4 */ andi   $t6, $a0, 0xFFF
/* 4DA8 */ sll    $t7, $t6, 12
/* 4DAC */ addiu  $t9, $a1, 0x8
/* 4DB0 */ sw     $t9, 0xF4($sp)
/* 4DB4 */ or     $t8, $t7, $at
/* 4DB8 */ or     $t9, $t8, $t4
/* 4DBC */ sw     $a2, 0x44($sp)
/* 4DC0 */ sw     $t9, 0x0($a1)
/* 4DC4 */ lw     $t7, 0x48($sp)
/* 4DC8 */ lw     $t6, 0x5C($sp)
/* 4DCC */ or     $t8, $t6, $t7
/* 4DD0 */ sw     $t8, 0x4($a1)
/* 4DD4 */ lw     $t9, 0xF4($sp)
/* 4DD8 */ addiu  $t6, $t9, 0x8
/* 4DDC */ sw     $t6, 0xF4($sp)
/* 4DE0 */ lui    $t7, 0x1E0
/* 4DE4 */ sw     $t7, 0x4($t9)
/* 4DE8 */ sw     $t5, 0x0($t9)
/* 4DEC */ lw     $t8, 0xF4($sp)
/* 4DF0 */ lui    $t6, 0xFC00
/* 4DF4 */ ori    $t6, $t6, 0x400
/* 4DF8 */ addiu  $t9, $t8, 0x8
/* 4DFC */ sw     $t9, 0xF4($sp)
/* 4E00 */ sw     $t6, 0x4($t8)
/* 4E04 */ sw     $ra, 0x0($t8)
/* 4E08 */ lw     $t8, GOT_D_80092A90($gp)
/* 4E0C */ addiu  $t7, $zero, 0x1
/* 4E10 */ addiu  $a0, $a0, 0x40
/* 4E14 */ lw     $t8, 0x0($t8)
/* 4E18 */ addiu  $t2, $t2, 0x40
/* 4E1C */ addiu  $t3, $t3, -0x40
/* 4E20 */ sb     $t7, 0x28($t8)
/* 4E24 */ lw     $t7, GOT_bss($gp)
/* 4E28 */ lw     $t9, 0x44($sp)
/* 4E2C */ sw     $a0, 0x40($sp)
/* 4E30 */ lh     $t7, %lo(bss_C2A)($t7)
/* 4E34 */ addiu  $t6, $t9, -0x40
/* 4E38 */ sw     $t6, 0x44($sp)
/* 4E3C */ slti   $at, $t7, 0x9
/* 4E40 */ bnez   $at, .L4FD8
/* 4E44 */ nop
/* 4E48 */ lw     $t9, GOT_text($gp)
/* 4E4C */ lw     $a1, GOT_bss($gp)
/* 4E50 */ addiu  $a0, $sp, 0xF4
/* 4E54 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 4E58 */ or     $a2, $zero, $zero
/* 4E5C */ sw     $t2, 0x60($sp)
/* 4E60 */ sw     $t3, 0x50($sp)
/* 4E64 */ jalr   $t9
/* 4E68 */ lw     $a1, %lo(bss_5E4)($a1)
/* 4E6C */ lw     $gp, 0x28($sp)
/* 4E70 */ addiu  $t8, $zero, 0x80
/* 4E74 */ sw     $t8, 0x10($sp)
/* 4E78 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 4E7C */ addiu  $a0, $sp, 0xF4
/* 4E80 */ addiu  $a1, $zero, 0xFF
/* 4E84 */ addiu  $a2, $zero, 0x80
/* 4E88 */ jalr   $t9
/* 4E8C */ addiu  $a3, $zero, 0x80
/* 4E90 */ lw     $gp, 0x28($sp)
/* 4E94 */ lw     $t2, 0x60($sp)
/* 4E98 */ lw     $t3, 0x50($sp)
/* 4E9C */ lui    $t5, 0xE100
/* 4EA0 */ lui    $ra, 0xF100
/* 4EA4 */ lw     $v0, 0xF4($sp)
/* 4EA8 */ andi   $t1, $t2, 0xFFF
/* 4EAC */ sll    $t7, $t1, 12
/* 4EB0 */ addiu  $t6, $v0, 0x8
/* 4EB4 */ sw     $t6, 0xF4($sp)
/* 4EB8 */ lui    $at, 0xE400
/* 4EBC */ addiu  $t9, $s1, 0x20
/* 4EC0 */ andi   $t6, $t9, 0xFFF
/* 4EC4 */ or     $t1, $t7, $at
/* 4EC8 */ or     $t7, $t1, $t6
/* 4ECC */ sw     $t7, 0x0($v0)
/* 4ED0 */ lw     $t9, 0x48($sp)
/* 4ED4 */ andi   $s0, $t3, 0xFFF
/* 4ED8 */ sll    $t8, $s0, 12
/* 4EDC */ or     $t6, $t8, $t9
/* 4EE0 */ or     $s0, $t8, $zero
/* 4EE4 */ sw     $t6, 0x4($v0)
/* 4EE8 */ lw     $t7, 0xF4($sp)
/* 4EEC */ addiu  $t9, $zero, 0xE0
/* 4EF0 */ addiu  $t8, $t7, 0x8
/* 4EF4 */ sw     $t8, 0xF4($sp)
/* 4EF8 */ sw     $t9, 0x4($t7)
/* 4EFC */ sw     $t5, 0x0($t7)
/* 4F00 */ lw     $t6, 0xF4($sp)
/* 4F04 */ lui    $t8, 0x400
/* 4F08 */ ori    $t8, $t8, 0xFC00
/* 4F0C */ addiu  $t7, $t6, 0x8
/* 4F10 */ sw     $t7, 0xF4($sp)
/* 4F14 */ sw     $t8, 0x4($t6)
/* 4F18 */ sw     $ra, 0x0($t6)
/* 4F1C */ lw     $t6, GOT_D_80092A90($gp)
/* 4F20 */ addiu  $t9, $zero, 0x1
/* 4F24 */ lw     $t6, 0x0($t6)
/* 4F28 */ sb     $t9, 0x28($t6)
/* 4F2C */ lw     $t4, 0xF4($sp)
/* 4F30 */ lw     $v0, 0x54($sp)
/* 4F34 */ addiu  $t8, $t4, 0x8
/* 4F38 */ sw     $t8, 0xF4($sp)
/* 4F3C */ addiu  $v0, $v0, -0x18
/* 4F40 */ addiu  $t9, $v0, 0x20
/* 4F44 */ andi   $t6, $t9, 0xFFF
/* 4F48 */ andi   $t8, $v0, 0xFFF
/* 4F4C */ or     $t9, $s0, $t8
/* 4F50 */ or     $t7, $t1, $t6
/* 4F54 */ sw     $t7, 0x0($t4)
/* 4F58 */ sw     $t9, 0x4($t4)
/* 4F5C */ lw     $t6, 0xF4($sp)
/* 4F60 */ addiu  $t7, $t6, 0x8
/* 4F64 */ sw     $t7, 0xF4($sp)
/* 4F68 */ sw     $zero, 0x4($t6)
/* 4F6C */ sw     $t5, 0x0($t6)
/* 4F70 */ lw     $t8, 0xF4($sp)
/* 4F74 */ lui    $t6, 0x400
/* 4F78 */ ori    $t6, $t6, 0x400
/* 4F7C */ addiu  $t9, $t8, 0x8
/* 4F80 */ sw     $t9, 0xF4($sp)
/* 4F84 */ sw     $t6, 0x4($t8)
/* 4F88 */ sw     $ra, 0x0($t8)
/* 4F8C */ lw     $t8, GOT_D_80092A90($gp)
/* 4F90 */ lw     $t9, GOT_data($gp)
/* 4F94 */ addiu  $t7, $zero, 0x1
/* 4F98 */ lw     $t8, 0x0($t8)
/* 4F9C */ addiu  $a0, $sp, 0xF4
/* 4FA0 */ addiu  $a1, $zero, 0xFF
/* 4FA4 */ sb     $t7, 0x28($t8)
/* 4FA8 */ lh     $t9, %lo(data_30)($t9)
/* 4FAC */ sw     $t3, 0x50($sp)
/* 4FB0 */ sw     $t2, 0x60($sp)
/* 4FB4 */ sw     $t9, 0x10($sp)
/* 4FB8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 4FBC */ addiu  $a2, $zero, 0xFF
/* 4FC0 */ addiu  $a3, $zero, 0xFF
/* 4FC4 */ jalr   $t9
/* 4FC8 */ nop
/* 4FCC */ lw     $gp, 0x28($sp)
/* 4FD0 */ lw     $t2, 0x60($sp)
/* 4FD4 */ lw     $t3, 0x50($sp)
.L4FD8:
/* 4FD8 */ lw     $t9, GOT_text($gp)
/* 4FDC */ andi   $v0, $t2, 0xFFF
/* 4FE0 */ lw     $a1, GOT_bss($gp)
/* 4FE4 */ lw     $a2, GOT_data($gp)
/* 4FE8 */ sll    $t6, $v0, 12
/* 4FEC */ lui    $at, 0xE400
/* 4FF0 */ andi   $s0, $t3, 0xFFF
/* 4FF4 */ sll    $t7, $s0, 12
/* 4FF8 */ or     $t1, $t6, $at
/* 4FFC */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 5000 */ sw     $t1, 0x58($sp)
/* 5004 */ or     $s0, $t7, $zero
/* 5008 */ or     $v0, $t6, $zero
/* 500C */ sw     $t6, 0x5C($sp)
/* 5010 */ addiu  $a0, $sp, 0xF4
/* 5014 */ lw     $a1, %lo(bss_5D8)($a1)
/* 5018 */ jalr   $t9
/* 501C */ lb     $a2, %lo(data_120)($a2)
/* 5020 */ lw     $gp, 0x28($sp)
/* 5024 */ lw     $t1, 0x58($sp)
/* 5028 */ lui    $t5, 0xE100
/* 502C */ lui    $ra, 0xF100
/* 5030 */ lw     $v1, 0xF4($sp)
/* 5034 */ addiu  $v0, $s1, -0x2C
/* 5038 */ addiu  $t6, $v0, 0x40
/* 503C */ addiu  $t9, $v1, 0x8
/* 5040 */ sw     $t9, 0xF4($sp)
/* 5044 */ andi   $t7, $t6, 0xFFF
/* 5048 */ andi   $t2, $v0, 0xFFF
/* 504C */ or     $t9, $s0, $t2
/* 5050 */ or     $t8, $t1, $t7
/* 5054 */ sw     $t8, 0x0($v1)
/* 5058 */ sw     $t9, 0x4($v1)
/* 505C */ lw     $t6, 0xF4($sp)
/* 5060 */ addiu  $t8, $zero, 0x1FF
/* 5064 */ addiu  $t7, $t6, 0x8
/* 5068 */ sw     $t7, 0xF4($sp)
/* 506C */ sw     $t8, 0x4($t6)
/* 5070 */ sw     $t5, 0x0($t6)
/* 5074 */ lw     $t9, 0xF4($sp)
/* 5078 */ lui    $t7, 0x400
/* 507C */ ori    $t7, $t7, 0xFC00
/* 5080 */ addiu  $t6, $t9, 0x8
/* 5084 */ sw     $t6, 0xF4($sp)
/* 5088 */ sw     $t7, 0x4($t9)
/* 508C */ sw     $ra, 0x0($t9)
/* 5090 */ lw     $t9, GOT_D_80092A90($gp)
/* 5094 */ addiu  $t8, $zero, 0x1
/* 5098 */ lw     $a1, GOT_bss($gp)
/* 509C */ lw     $t9, 0x0($t9)
/* 50A0 */ lw     $a2, GOT_data($gp)
/* 50A4 */ addiu  $a0, $sp, 0xF4
/* 50A8 */ sb     $t8, 0x28($t9)
/* 50AC */ lw     $t9, GOT_text($gp)
/* 50B0 */ sw     $t2, 0x3C($sp)
/* 50B4 */ sw     $t1, 0x58($sp)
/* 50B8 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 50BC */ lw     $a1, %lo(bss_5D8)($a1)
/* 50C0 */ jalr   $t9
/* 50C4 */ lb     $a2, %lo(data_124)($a2)
/* 50C8 */ lw     $gp, 0x28($sp)
/* 50CC */ lw     $t1, 0x58($sp)
/* 50D0 */ lui    $t5, 0xE100
/* 50D4 */ lui    $ra, 0xF100
/* 50D8 */ lw     $t0, 0x54($sp)
/* 50DC */ lw     $v0, 0xF4($sp)
/* 50E0 */ addiu  $t0, $t0, -0x10
/* 50E4 */ addiu  $t4, $t0, 0x40
/* 50E8 */ addiu  $t7, $v0, 0x8
/* 50EC */ sw     $t7, 0xF4($sp)
/* 50F0 */ andi   $t8, $t4, 0xFFF
/* 50F4 */ andi   $t3, $t0, 0xFFF
/* 50F8 */ or     $t6, $s0, $t3
/* 50FC */ or     $t9, $t1, $t8
/* 5100 */ sw     $t9, 0x0($v0)
/* 5104 */ sw     $t6, 0x4($v0)
/* 5108 */ lw     $t7, 0xF4($sp)
/* 510C */ or     $t4, $t8, $zero
/* 5110 */ addiu  $t8, $t7, 0x8
/* 5114 */ sw     $t8, 0xF4($sp)
/* 5118 */ addiu  $t9, $zero, 0x1FF
/* 511C */ sw     $t9, 0x4($t7)
/* 5120 */ sw     $t5, 0x0($t7)
/* 5124 */ lw     $t6, 0xF4($sp)
/* 5128 */ lui    $t8, 0x400
/* 512C */ ori    $t8, $t8, 0xFC00
/* 5130 */ addiu  $t7, $t6, 0x8
/* 5134 */ sw     $t7, 0xF4($sp)
/* 5138 */ sw     $t8, 0x4($t6)
/* 513C */ sw     $ra, 0x0($t6)
/* 5140 */ lw     $t6, GOT_D_80092A90($gp)
/* 5144 */ addiu  $t9, $zero, 0x1
/* 5148 */ lw     $a1, GOT_bss($gp)
/* 514C */ lw     $t6, 0x0($t6)
/* 5150 */ addiu  $a0, $sp, 0xF4
/* 5154 */ or     $a2, $zero, $zero
/* 5158 */ sb     $t9, 0x28($t6)
/* 515C */ lw     $t9, GOT_text($gp)
/* 5160 */ sw     $t4, 0x38($sp)
/* 5164 */ sw     $t3, 0x34($sp)
/* 5168 */ addiu  $t9, $t9, %lo(hudLoadTextureFrame)
/* 516C */ sw     $t0, 0x48($sp)
/* 5170 */ jalr   $t9
/* 5174 */ lw     $a1, %lo(bss_5D4)($a1)
/* 5178 */ lw     $gp, 0x28($sp)
/* 517C */ lw     $t0, 0x48($sp)
/* 5180 */ lw     $t2, 0x3C($sp)
/* 5184 */ lw     $t4, 0x38($sp)
/* 5188 */ lui    $t5, 0xE100
/* 518C */ lui    $ra, 0xF100
/* 5190 */ lw     $v0, 0xF4($sp)
/* 5194 */ lui    $at, 0xE400
/* 5198 */ addiu  $v1, $s1, 0x14
/* 519C */ andi   $t9, $v1, 0xFFF
/* 51A0 */ or     $a2, $s0, $at
/* 51A4 */ addiu  $t8, $v0, 0x8
/* 51A8 */ sw     $t8, 0xF4($sp)
/* 51AC */ or     $t6, $a2, $t9
/* 51B0 */ sw     $t6, 0x0($v0)
/* 51B4 */ lw     $a3, 0x44($sp)
/* 51B8 */ or     $v1, $t9, $zero
/* 51BC */ addiu  $t8, $zero, 0x1FF
/* 51C0 */ andi   $t7, $a3, 0xFFF
/* 51C4 */ sll    $a3, $t7, 12
/* 51C8 */ or     $t9, $a3, $t2
/* 51CC */ sw     $t9, 0x4($v0)
/* 51D0 */ lw     $t6, 0xF4($sp)
/* 51D4 */ addiu  $t7, $t6, 0x8
/* 51D8 */ sw     $t7, 0xF4($sp)
/* 51DC */ sw     $t8, 0x4($t6)
/* 51E0 */ sw     $t5, 0x0($t6)
/* 51E4 */ lw     $t9, 0xF4($sp)
/* 51E8 */ lui    $t7, 0x400
/* 51EC */ ori    $t7, $t7, 0xFC00
/* 51F0 */ addiu  $t6, $t9, 0x8
/* 51F4 */ sw     $t6, 0xF4($sp)
/* 51F8 */ sw     $t7, 0x4($t9)
/* 51FC */ sw     $ra, 0x0($t9)
/* 5200 */ lw     $t9, GOT_D_80092A90($gp)
/* 5204 */ addiu  $t8, $zero, 0x1
/* 5208 */ lui    $at, 0xE400
/* 520C */ lw     $t9, 0x0($t9)
/* 5210 */ lui    $s0, 0x1E0
/* 5214 */ sb     $t8, 0x28($t9)
/* 5218 */ lw     $t1, 0x40($sp)
/* 521C */ lw     $t3, 0xF4($sp)
/* 5220 */ lui    $s1, 0xFC00
/* 5224 */ andi   $t8, $t1, 0xFFF
/* 5228 */ sll    $t9, $t8, 12
/* 522C */ addiu  $t7, $t3, 0x8
/* 5230 */ sw     $t7, 0xF4($sp)
/* 5234 */ or     $t1, $t9, $at
/* 5238 */ or     $t7, $t1, $v1
/* 523C */ sw     $t7, 0x0($t3)
/* 5240 */ lw     $t8, 0x5C($sp)
/* 5244 */ ori    $s1, $s1, 0xFC00
/* 5248 */ ori    $s0, $s0, 0x1FF
/* 524C */ or     $t9, $t8, $t2
/* 5250 */ sw     $t9, 0x4($t3)
/* 5254 */ lw     $t6, 0xF4($sp)
/* 5258 */ addiu  $t7, $t6, 0x8
/* 525C */ sw     $t7, 0xF4($sp)
/* 5260 */ sw     $s0, 0x4($t6)
/* 5264 */ sw     $t5, 0x0($t6)
/* 5268 */ lw     $t8, 0xF4($sp)
/* 526C */ addiu  $t9, $t8, 0x8
/* 5270 */ sw     $t9, 0xF4($sp)
/* 5274 */ sw     $s1, 0x4($t8)
/* 5278 */ sw     $ra, 0x0($t8)
/* 527C */ lw     $t7, GOT_D_80092A90($gp)
/* 5280 */ addiu  $t6, $zero, 0x1
/* 5284 */ lw     $t7, 0x0($t7)
/* 5288 */ sb     $t6, 0x28($t7)
/* 528C */ lw     $a0, 0xF4($sp)
/* 5290 */ lw     $t6, 0x54($sp)
/* 5294 */ addiu  $t9, $a0, 0x8
/* 5298 */ sw     $t9, 0xF4($sp)
/* 529C */ addiu  $t7, $t6, 0x30
/* 52A0 */ andi   $t8, $t7, 0xFFF
/* 52A4 */ andi   $t6, $t0, 0xFFF
/* 52A8 */ or     $t7, $a3, $t6
/* 52AC */ or     $t9, $a2, $t8
/* 52B0 */ sw     $t9, 0x0($a0)
/* 52B4 */ sw     $t7, 0x4($a0)
/* 52B8 */ lw     $t8, 0xF4($sp)
/* 52BC */ addiu  $t6, $zero, 0x1FF
/* 52C0 */ addiu  $t9, $t8, 0x8
/* 52C4 */ sw     $t9, 0xF4($sp)
/* 52C8 */ sw     $t6, 0x4($t8)
/* 52CC */ sw     $t5, 0x0($t8)
/* 52D0 */ lw     $t7, 0xF4($sp)
/* 52D4 */ lui    $t9, 0x400
/* 52D8 */ ori    $t9, $t9, 0xFC00
/* 52DC */ addiu  $t8, $t7, 0x8
/* 52E0 */ sw     $t8, 0xF4($sp)
/* 52E4 */ sw     $t9, 0x4($t7)
/* 52E8 */ sw     $ra, 0x0($t7)
/* 52EC */ lw     $t7, GOT_D_80092A90($gp)
/* 52F0 */ addiu  $t6, $zero, 0x1
/* 52F4 */ lw     $t7, 0x0($t7)
/* 52F8 */ sb     $t6, 0x28($t7)
/* 52FC */ lw     $a0, 0xF4($sp)
/* 5300 */ addiu  $t9, $a0, 0x8
/* 5304 */ sw     $t9, 0xF4($sp)
/* 5308 */ or     $t6, $t1, $t4
/* 530C */ sw     $t6, 0x0($a0)
/* 5310 */ lw     $t8, 0x34($sp)
/* 5314 */ lw     $t7, 0x5C($sp)
/* 5318 */ or     $t9, $t7, $t8
/* 531C */ sw     $t9, 0x4($a0)
/* 5320 */ lw     $t6, 0xF4($sp)
/* 5324 */ addiu  $t7, $t6, 0x8
/* 5328 */ sw     $t7, 0xF4($sp)
/* 532C */ sw     $s0, 0x4($t6)
/* 5330 */ sw     $t5, 0x0($t6)
/* 5334 */ lw     $t8, 0xF4($sp)
/* 5338 */ addiu  $t9, $t8, 0x8
/* 533C */ sw     $t9, 0xF4($sp)
/* 5340 */ sw     $s1, 0x4($t8)
/* 5344 */ sw     $ra, 0x0($t8)
/* 5348 */ lw     $t7, GOT_D_80092A90($gp)
/* 534C */ addiu  $t6, $zero, 0x1
/* 5350 */ addiu  $t8, $zero, 0xFF
/* 5354 */ lw     $t7, 0x0($t7)
/* 5358 */ addiu  $a0, $sp, 0xF4
/* 535C */ addiu  $a1, $zero, 0xFF
/* 5360 */ sb     $t6, 0x28($t7)
/* 5364 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 5368 */ sw     $t8, 0x10($sp)
/* 536C */ addiu  $a2, $zero, 0xFF
/* 5370 */ jalr   $t9
/* 5374 */ addiu  $a3, $zero, 0xFF
/* 5378 */ lw     $gp, 0x28($sp)
/* 537C */ lw     $v0, GOT_data($gp)
/* 5380 */ lh     $v0, %lo(data_44)($v0)
/* 5384 */ bltzl  $v0, .L55F8
/* 5388 */ lw     $ra, 0x2C($sp)
/* 538C */ lw     $s0, GOT_data($gp)
/* 5390 */ slti   $at, $v0, 0x100
/* 5394 */ addiu  $s0, $s0, %lo(data_34)
/* 5398 */ lw     $t9, 0x0($s0)
/* 539C */ bnez   $t9, .L5474
/* 53A0 */ nop
/* 53A4 */ bnez   $at, .L53E0
/* 53A8 */ nop
/* 53AC */ lw     $t7, GOT_gDLL_gametext($gp)
/* 53B0 */ addiu  $a1, $v0, -0x100
/* 53B4 */ andi   $t6, $a1, 0xFFFF
/* 53B8 */ lw     $t7, 0x0($t7)
/* 53BC */ or     $a1, $t6, $zero
/* 53C0 */ addiu  $a0, $zero, 0x238
/* 53C4 */ lw     $t8, 0x0($t7)
/* 53C8 */ lw     $t9, 0x18($t8)  # gDLL_gametext[5]
/* 53CC */ jalr   $t9
/* 53D0 */ nop
/* 53D4 */ lw     $gp, 0x28($sp)
/* 53D8 */ b      .L5408
/* 53DC */ sw     $v0, 0x0($s0)
.L53E0:
/* 53E0 */ lw     $t6, GOT_gDLL_gametext($gp)
/* 53E4 */ addiu  $a0, $zero, 0x3
/* 53E8 */ andi   $a1, $v0, 0xFFFF
/* 53EC */ lw     $t6, 0x0($t6)
/* 53F0 */ lw     $t7, 0x0($t6)
/* 53F4 */ lw     $t9, 0x18($t7)  # gDLL_gametext[5]
/* 53F8 */ jalr   $t9
/* 53FC */ nop
/* 5400 */ lw     $gp, 0x28($sp)
/* 5404 */ sw     $v0, 0x0($s0)
.L5408:
/* 5408 */ lw     $a2, 0x0($s0)
/* 540C */ sw     $zero, 0x4($s0)
/* 5410 */ sw     $zero, 0x8($s0)
/* 5414 */ sw     $zero, 0xC($s0)
/* 5418 */ lbu    $t8, 0x0($a2)
/* 541C */ or     $v1, $zero, $zero
/* 5420 */ addiu  $a1, $zero, 0x1
/* 5424 */ beqz   $t8, .L5474
/* 5428 */ or     $v0, $a2, $zero
/* 542C */ lbu    $a0, 0x0($a2)
/* 5430 */ addiu  $a2, $zero, 0x7C
.L5434:
/* 5434 */ bne    $a2, $a0, .L5460
/* 5438 */ sll    $t9, $a1, 2
/* 543C */ sb     $zero, 0x0($v0)
/* 5440 */ lw     $t6, 0x0($s0)
/* 5444 */ addiu  $v1, $v1, 0x2
/* 5448 */ addu   $t8, $s0, $t9
/* 544C */ addu   $t7, $t6, $v1
/* 5450 */ sw     $t7, 0x0($t8)
/* 5454 */ lw     $t6, 0x0($s0)
/* 5458 */ addiu  $a1, $a1, 0x1
/* 545C */ addu   $v0, $t6, $v1
.L5460:
/* 5460 */ lbu    $a0, 0x1($v0)
/* 5464 */ addiu  $v1, $v1, 0x1
/* 5468 */ addiu  $v0, $v0, 0x1
/* 546C */ bnez   $a0, .L5434
/* 5470 */ nop
.L5474:
/* 5474 */ lw     $t0, GOT_bss($gp)
/* 5478 */ lh     $t0, %lo(bss_C2A)($t0)
/* 547C */ blezl  $t0, .L55EC
/* 5480 */ lw     $t9, 0xF4($sp)
/* 5484 */ lw     $a2, GOT_data($gp)
/* 5488 */ lw     $v0, GOT_data($gp)
/* 548C */ lw     $v1, GOT_data($gp)
/* 5490 */ lh     $a2, %lo(data_28)($a2)
/* 5494 */ lh     $v0, %lo(data_2C)($v0)
/* 5498 */ lh     $v1, %lo(data_20)($v1)
/* 549C */ addu   $t9, $a2, $t0
/* 54A0 */ sw     $t9, 0x10($sp)
/* 54A4 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 54A8 */ addiu  $a0, $zero, 0x3
/* 54AC */ subu   $a1, $v0, $v1
/* 54B0 */ jalr   $t9
/* 54B4 */ addu   $a3, $v0, $v1
/* 54B8 */ lw     $gp, 0x28($sp)
/* 54BC */ addiu  $a0, $zero, 0x3
/* 54C0 */ addiu  $a1, $zero, 0x1
/* 54C4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 54C8 */ jalr   $t9
/* 54CC */ nop
/* 54D0 */ lw     $gp, 0x28($sp)
/* 54D4 */ addiu  $a0, $zero, 0x3
/* 54D8 */ or     $a1, $zero, $zero
/* 54DC */ lw     $t9, GOT_fontSetWindowBoxColour($gp)
/* 54E0 */ or     $a2, $zero, $zero
/* 54E4 */ or     $a3, $zero, $zero
/* 54E8 */ jalr   $t9
/* 54EC */ sw     $zero, 0x10($sp)
/* 54F0 */ lw     $gp, 0x28($sp)
/* 54F4 */ addiu  $a0, $zero, 0x3
/* 54F8 */ lw     $t9, GOT_fontClearWindow($gp)
/* 54FC */ jalr   $t9
/* 5500 */ nop
/* 5504 */ lw     $gp, 0x28($sp)
/* 5508 */ addiu  $t7, $zero, 0xFF
/* 550C */ addiu  $t8, $zero, 0xFF
/* 5510 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 5514 */ sw     $t8, 0x14($sp)
/* 5518 */ sw     $t7, 0x10($sp)
/* 551C */ addiu  $a0, $zero, 0x3
/* 5520 */ or     $a1, $zero, $zero
/* 5524 */ or     $a2, $zero, $zero
/* 5528 */ jalr   $t9
/* 552C */ addiu  $a3, $zero, 0xFF
/* 5530 */ lw     $gp, 0x28($sp)
/* 5534 */ addiu  $s1, $zero, 0x3
/* 5538 */ lw     $s0, GOT_data($gp)
/* 553C */ addiu  $s0, $s0, %lo(data_34)
/* 5540 */ lw     $a3, 0x0($s0)
.L5544:
/* 5544 */ addiu  $a0, $zero, 0x3
/* 5548 */ addiu  $a1, $zero, -0x8000
/* 554C */ beqz   $a3, .L55CC
/* 5550 */ addiu  $t9, $zero, 0x4
/* 5554 */ sw     $t9, 0x14($sp)
/* 5558 */ lw     $t9, GOT_fontAddText($gp)
/* 555C */ addiu  $t6, $zero, 0x1
/* 5560 */ sw     $t6, 0x10($sp)
/* 5564 */ jalr   $t9
/* 5568 */ or     $a2, $s1, $zero
/* 556C */ lw     $gp, 0x28($sp)
/* 5570 */ addiu  $t7, $zero, 0xFF
/* 5574 */ addiu  $t8, $zero, 0xFF
/* 5578 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 557C */ sw     $t8, 0x14($sp)
/* 5580 */ sw     $t7, 0x10($sp)
/* 5584 */ addiu  $a0, $zero, 0x3
/* 5588 */ addiu  $a1, $zero, 0x14
/* 558C */ addiu  $a2, $zero, 0x14
/* 5590 */ jalr   $t9
/* 5594 */ addiu  $a3, $zero, 0x14
/* 5598 */ lw     $gp, 0x28($sp)
/* 559C */ addiu  $a0, $zero, 0x3
/* 55A0 */ addiu  $a1, $zero, 0x1
/* 55A4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 55A8 */ jalr   $t9
/* 55AC */ nop
/* 55B0 */ lw     $gp, 0x28($sp)
/* 55B4 */ addiu  $s0, $s0, 0x4
/* 55B8 */ addiu  $s1, $s1, 0x10
/* 55BC */ lw     $t6, GOT_data($gp)
/* 55C0 */ addiu  $t6, $t6, %lo(data_44)
/* 55C4 */ bnel   $s0, $t6, .L5544
/* 55C8 */ lw     $a3, 0x0($s0)
.L55CC:
/* 55CC */ lw     $t9, GOT_fontDrawWindow($gp)
/* 55D0 */ addiu  $a0, $sp, 0xF4
/* 55D4 */ lw     $a1, 0x114($sp)
/* 55D8 */ lw     $a2, 0x118($sp)
/* 55DC */ jalr   $t9
/* 55E0 */ addiu  $a3, $zero, 0x3
/* 55E4 */ lw     $gp, 0x28($sp)
/* 55E8 */ lw     $t9, 0xF4($sp)
.L55EC:
/* 55EC */ lw     $t7, 0x110($sp)
/* 55F0 */ sw     $t9, 0x0($t7)
/* 55F4 */ lw     $ra, 0x2C($sp)
.L55F8:
/* 55F8 */ lw     $s0, 0x20($sp)
/* 55FC */ lw     $s1, 0x24($sp)
/* 5600 */ jr     $ra
/* 5604 */ addiu  $sp, $sp, 0x110

# Reads 10 values from player and sidekick, shows a changed one for 90 frames, plays sounds.
glabel hudUpdateStatus
/* 5608 */ lui    $gp, 0x0
/* 560C */ ori    $gp, $gp, 0x0
/* 5610 */ nop
/* 5614 */ addiu  $sp, $sp, -0xB0
/* 5618 */ sw     $ra, 0x5C($sp)
/* 561C */ sw     $fp, 0x58($sp)
/* 5620 */ sw     $gp, 0x54($sp)
/* 5624 */ sw     $s7, 0x50($sp)
/* 5628 */ sw     $s6, 0x4C($sp)
/* 562C */ sw     $s5, 0x48($sp)
/* 5630 */ sw     $s4, 0x44($sp)
/* 5634 */ sw     $s3, 0x40($sp)
/* 5638 */ sw     $s2, 0x3C($sp)
/* 563C */ sw     $s1, 0x38($sp)
/* 5640 */ sw     $s0, 0x34($sp)
/* 5644 */ sdc1   $f22, 0x28($sp)
/* 5648 */ sdc1   $f20, 0x20($sp)
/* 564C */ lw     $t9, GOT_objGetPlayer($gp)
/* 5650 */ jalr   $t9
/* 5654 */ nop
/* 5658 */ lw     $gp, 0x54($sp)
/* 565C */ or     $s0, $v0, $zero
/* 5660 */ lw     $t9, GOT_objGetSidekick($gp)
/* 5664 */ jalr   $t9
/* 5668 */ nop
/* 566C */ lw     $t6, 0x68($s0)
/* 5670 */ lw     $gp, 0x54($sp)
/* 5674 */ or     $s1, $v0, $zero
/* 5678 */ lw     $t7, 0x0($t6)
/* 567C */ or     $s2, $zero, $zero
/* 5680 */ or     $a0, $s0, $zero
/* 5684 */ lw     $t9, 0x6C($t7)
/* 5688 */ jalr   $t9
/* 568C */ nop
/* 5690 */ sw     $v0, 0x80($sp)
/* 5694 */ lw     $t8, 0x68($s0)
/* 5698 */ lw     $gp, 0x54($sp)
/* 569C */ or     $a0, $s0, $zero
/* 56A0 */ lw     $t0, 0x0($t8)
/* 56A4 */ lw     $t9, 0x70($t0)
/* 56A8 */ jalr   $t9
/* 56AC */ nop
/* 56B0 */ lw     $gp, 0x54($sp)
/* 56B4 */ beqz   $s1, .L5708
/* 56B8 */ sw     $v0, 0x9C($sp)
/* 56BC */ lw     $t1, 0x68($s1)
/* 56C0 */ or     $a0, $s1, $zero
/* 56C4 */ lw     $t2, 0x0($t1)
/* 56C8 */ lw     $t9, 0x40($t2)
/* 56CC */ jalr   $t9
/* 56D0 */ nop
/* 56D4 */ sw     $v0, 0x84($sp)
/* 56D8 */ lw     $t3, 0x68($s1)
/* 56DC */ lw     $gp, 0x54($sp)
/* 56E0 */ or     $a0, $s1, $zero
/* 56E4 */ lw     $t4, 0x0($t3)
/* 56E8 */ lw     $t9, 0x44($t4)
/* 56EC */ jalr   $t9
/* 56F0 */ nop
/* 56F4 */ addiu  $t5, $zero, 0x8
/* 56F8 */ lw     $gp, 0x54($sp)
/* 56FC */ sw     $v0, 0x90($sp)
/* 5700 */ b      .L5714
/* 5704 */ sw     $t5, 0xA4($sp)
.L5708:
/* 5708 */ sw     $zero, 0x84($sp)
/* 570C */ sw     $zero, 0x90($sp)
/* 5710 */ sw     $zero, 0xA4($sp)
.L5714:
/* 5714 */ lw     $t6, 0x68($s0)
/* 5718 */ or     $a0, $s0, $zero
/* 571C */ lw     $t7, 0x0($t6)
/* 5720 */ lw     $t9, 0x44($t7)
/* 5724 */ jalr   $t9
/* 5728 */ nop
/* 572C */ sw     $v0, 0x88($sp)
/* 5730 */ lw     $t8, 0x68($s0)
/* 5734 */ lw     $gp, 0x54($sp)
/* 5738 */ or     $a0, $s0, $zero
/* 573C */ lw     $t0, 0x0($t8)
/* 5740 */ lw     $t9, 0x48($t0)
/* 5744 */ jalr   $t9
/* 5748 */ nop
/* 574C */ sw     $v0, 0xA0($sp)
/* 5750 */ lw     $t1, 0x68($s0)
/* 5754 */ lw     $gp, 0x54($sp)
/* 5758 */ or     $a0, $s0, $zero
/* 575C */ lw     $t2, 0x0($t1)
/* 5760 */ lw     $t9, 0x54($t2)
/* 5764 */ jalr   $t9
/* 5768 */ nop
/* 576C */ sw     $v0, 0x8C($sp)
/* 5770 */ lw     $t3, 0x68($s0)
/* 5774 */ lw     $gp, 0x54($sp)
/* 5778 */ or     $a0, $s0, $zero
/* 577C */ lw     $t4, 0x0($t3)
/* 5780 */ lw     $t9, 0x58($t4)
/* 5784 */ jalr   $t9
/* 5788 */ nop
/* 578C */ beqz   $v0, .L5798
/* 5790 */ lw     $gp, 0x54($sp)
/* 5794 */ addiu  $s2, $zero, 0x7
.L5798:
/* 5798 */ lw     $v0, GOT_bss($gp)
/* 579C */ addiu  $v0, $v0, %lo(bss_8B)
/* 57A0 */ lbu    $t5, 0x0($v0)
/* 57A4 */ slt    $at, $t5, $s2
/* 57A8 */ beqz   $at, .L57B4
/* 57AC */ nop
/* 57B0 */ sb     $s2, 0x0($v0)
.L57B4:
/* 57B4 */ lw     $t6, GOT_bss($gp)
/* 57B8 */ lw     $t6, %lo(bss_C50)($t6)
/* 57BC */ andi   $t7, $t6, 0x10
/* 57C0 */ beqz   $t7, .L5800
/* 57C4 */ nop
/* 57C8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 57CC */ sw     $zero, 0x10($sp)
/* 57D0 */ sw     $zero, 0x14($sp)
/* 57D4 */ lw     $t8, 0x0($t8)
/* 57D8 */ sw     $zero, 0x18($sp)
/* 57DC */ or     $a0, $zero, $zero
/* 57E0 */ lw     $t0, 0x0($t8)
/* 57E4 */ addiu  $a1, $zero, 0x5EA
/* 57E8 */ addiu  $a2, $zero, 0x7F
/* 57EC */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 57F0 */ or     $a3, $zero, $zero
/* 57F4 */ jalr   $t9
/* 57F8 */ nop
/* 57FC */ lw     $gp, 0x54($sp)
.L5800:
/* 5800 */ lw     $t1, GOT_bss($gp)
/* 5804 */ lw     $t1, %lo(bss_C58)($t1)
/* 5808 */ andi   $t2, $t1, 0x10
/* 580C */ bnez   $t2, .L5858
/* 5810 */ nop
/* 5814 */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 5818 */ lw     $t3, 0x0($t3)
/* 581C */ lw     $t4, 0x0($t3)
/* 5820 */ lw     $t9, 0x3C($t4)  # gDLL_camcontrol[14]
/* 5824 */ jalr   $t9
/* 5828 */ nop
/* 582C */ bnez   $v0, .L5858
/* 5830 */ lw     $gp, 0x54($sp)
/* 5834 */ lw     $t5, GOT_data($gp)
/* 5838 */ lbu    $t5, %lo(data_80)($t5)
/* 583C */ beqz   $t5, .L587C
/* 5840 */ nop
/* 5844 */ lw     $t9, GOT_camGetBarHeight($gp)
/* 5848 */ jalr   $t9
/* 584C */ nop
/* 5850 */ bnez   $v0, .L587C
/* 5854 */ lw     $gp, 0x54($sp)
.L5858:
/* 5858 */ lw     $t6, GOT_bss($gp)
/* 585C */ lw     $v0, GOT_bss($gp)
/* 5860 */ lw     $t6, %lo(bss_4C)($t6)
/* 5864 */ lw     $v0, %lo(bss_C58)($v0)
/* 5868 */ addiu  $t7, $t6, 0x1
/* 586C */ andi   $t8, $v0, 0x10
/* 5870 */ or     $v0, $t8, $zero
/* 5874 */ b      .L5898
/* 5878 */ sw     $t7, 0x94($sp)
.L587C:
/* 587C */ lw     $v0, GOT_bss($gp)
/* 5880 */ lw     $t0, GOT_bss($gp)
/* 5884 */ lw     $v0, %lo(bss_C58)($v0)
/* 5888 */ lw     $t0, %lo(bss_4C)($t0)
/* 588C */ andi   $t1, $v0, 0x10
/* 5890 */ or     $v0, $t1, $zero
/* 5894 */ sw     $t0, 0x94($sp)
.L5898:
/* 5898 */ beqz   $v0, .L58F8
/* 589C */ lui    $at, 0x4108
/* 58A0 */ lui    $at, 0x437F
/* 58A4 */ mtc1   $at, $f2
/* 58A8 */ lui    $at, 0x4108
/* 58AC */ mtc1   $at, $f4
/* 58B0 */ lw     $at, GOT_D_8008C958($gp)
/* 58B4 */ lw     $v0, GOT_bss($gp)
/* 58B8 */ mtc1   $zero, $f12
/* 58BC */ lwc1   $f6, 0x0($at)
/* 58C0 */ addiu  $v0, $v0, %lo(bss_8C)
/* 58C4 */ lwc1   $f10, 0x0($v0)
/* 58C8 */ mul.s  $f8, $f4, $f6
/* 58CC */ add.s  $f16, $f10, $f8
/* 58D0 */ swc1   $f16, 0x0($v0)
/* 58D4 */ lwc1   $f0, 0x0($v0)
/* 58D8 */ c.lt.s $f2, $f0
/* 58DC */ nop
/* 58E0 */ bc1f   .L58F0
/* 58E4 */ nop
/* 58E8 */ swc1   $f2, 0x0($v0)
/* 58EC */ lwc1   $f0, 0x0($v0)
.L58F0:
/* 58F0 */ b      .L593C
/* 58F4 */ nop
.L58F8:
/* 58F8 */ mtc1   $at, $f18
/* 58FC */ lw     $at, GOT_D_8008C958($gp)
/* 5900 */ lw     $v0, GOT_bss($gp)
/* 5904 */ mtc1   $zero, $f12
/* 5908 */ lwc1   $f4, 0x0($at)
/* 590C */ addiu  $v0, $v0, %lo(bss_8C)
/* 5910 */ lwc1   $f10, 0x0($v0)
/* 5914 */ mul.s  $f6, $f18, $f4
/* 5918 */ sub.s  $f8, $f10, $f6
/* 591C */ swc1   $f8, 0x0($v0)
/* 5920 */ lwc1   $f0, 0x0($v0)
/* 5924 */ c.lt.s $f0, $f12
/* 5928 */ nop
/* 592C */ bc1f   .L593C
/* 5930 */ nop
/* 5934 */ swc1   $f12, 0x0($v0)
/* 5938 */ lwc1   $f0, 0x0($v0)
.L593C:
/* 593C */ lw     $a0, GOT_bss($gp)
/* 5940 */ or     $s2, $zero, $zero
/* 5944 */ lui    $at, 0xC1F0
/* 5948 */ addiu  $a0, $a0, %lo(bss_0)
/* 594C */ lwc1   $f2, 0x0($a0)
/* 5950 */ addiu  $s5, $sp, 0x80
/* 5954 */ c.lt.s $f0, $f2
/* 5958 */ nop
/* 595C */ bc1fl  .L5970
/* 5960 */ swc1   $f2, 0x0($v0)
/* 5964 */ b      .L5970
/* 5968 */ swc1   $f0, 0x0($v0)
/* 596C */ swc1   $f2, 0x0($v0)
.L5970:
/* 5970 */ lw     $v1, GOT_bss($gp)
/* 5974 */ sw     $zero, 0x98($sp)
/* 5978 */ addiu  $v1, $v1, %lo(bss_88)
/* 597C */ lbu    $v0, 0x0($v1)
/* 5980 */ andi   $t2, $v0, 0x1
/* 5984 */ beqz   $t2, .L59EC
/* 5988 */ andi   $t3, $v0, 0xFFFE
/* 598C */ lw     $fp, GOT_bss($gp)
/* 5990 */ lw     $v0, GOT_bss($gp)
/* 5994 */ mtc1   $at, $f22
/* 5998 */ sb     $t3, 0x0($v1)
/* 599C */ addiu  $fp, $fp, %lo(bss_10)
/* 59A0 */ addiu  $v0, $v0, %lo(bss_60)
.L59A4:
/* 59A4 */ sll    $s0, $s2, 2
/* 59A8 */ lw     $t5, GOT_bss($gp)
/* 59AC */ addu   $t4, $s5, $s0
/* 59B0 */ lw     $v1, 0x0($t4)
/* 59B4 */ addiu  $s2, $s2, 0x1
/* 59B8 */ addu   $t9, $fp, $s0
/* 59BC */ addiu  $t5, $t5, %lo(bss_38)
/* 59C0 */ andi   $t8, $s2, 0xFF
/* 59C4 */ addu   $t6, $s0, $t5
/* 59C8 */ sw     $v1, 0x0($t9)
/* 59CC */ slti   $at, $t8, 0xA
/* 59D0 */ addu   $t7, $v0, $s0
/* 59D4 */ sw     $v1, 0x0($t6)
/* 59D8 */ or     $s2, $t8, $zero
/* 59DC */ bnez   $at, .L59A4
/* 59E0 */ swc1   $f22, 0x0($t7)
/* 59E4 */ b      .L5B84
/* 59E8 */ swc1   $f12, 0x0($a0)
.L59EC:
/* 59EC */ lui    $at, 0xC1F0
/* 59F0 */ lw     $fp, GOT_bss($gp)
/* 59F4 */ lw     $s7, GOT_data($gp)
/* 59F8 */ mtc1   $at, $f22
/* 59FC */ lui    $at, 0x4270
/* 5A00 */ mtc1   $at, $f20
/* 5A04 */ or     $s2, $zero, $zero
/* 5A08 */ addiu  $s6, $zero, -0x1
/* 5A0C */ addiu  $s5, $sp, 0x80
/* 5A10 */ addiu  $fp, $fp, %lo(bss_10)
/* 5A14 */ addiu  $s7, $s7, %lo(data_B8)
.L5A18:
/* 5A18 */ lw     $t0, GOT_bss($gp)
/* 5A1C */ lw     $at, GOT_D_8008C958($gp)
/* 5A20 */ sll    $s0, $s2, 2
/* 5A24 */ addiu  $t0, $t0, %lo(bss_60)
/* 5A28 */ addu   $s1, $s0, $t0
/* 5A2C */ lwc1   $f0, 0x0($s1)
/* 5A30 */ lwc1   $f16, 0x0($at)
/* 5A34 */ c.lt.s $f20, $f0
/* 5A38 */ sub.s  $f18, $f0, $f16
/* 5A3C */ bc1f   .L5B14
/* 5A40 */ swc1   $f18, 0x0($s1)
/* 5A44 */ lwc1   $f4, 0x0($s1)
/* 5A48 */ addu   $s4, $fp, $s0
/* 5A4C */ addu   $s3, $s5, $s0
/* 5A50 */ c.le.s $f4, $f20
/* 5A54 */ nop
/* 5A58 */ bc1f   .L5B14
/* 5A5C */ nop
/* 5A60 */ lw     $v1, 0x0($s3)
/* 5A64 */ lw     $t1, 0x0($s4)
/* 5A68 */ addu   $t2, $s7, $s0
/* 5A6C */ addu   $t5, $s7, $s0
/* 5A70 */ slt    $at, $t1, $v1
/* 5A74 */ beql   $at, $zero, .L5ACC
/* 5A78 */ lh     $v0, 0x2($t5)
/* 5A7C */ lh     $v0, 0x0($t2)
/* 5A80 */ beql   $s6, $v0, .L5B14
/* 5A84 */ sw     $v1, 0x0($s4)
/* 5A88 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 5A8C */ sw     $zero, 0x10($sp)
/* 5A90 */ sw     $zero, 0x14($sp)
/* 5A94 */ lw     $t3, 0x0($t3)
/* 5A98 */ sw     $zero, 0x18($sp)
/* 5A9C */ or     $a0, $zero, $zero
/* 5AA0 */ lw     $t4, 0x0($t3)
/* 5AA4 */ andi   $a1, $v0, 0xFFFF
/* 5AA8 */ addiu  $a2, $zero, 0x7F
/* 5AAC */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 5AB0 */ or     $a3, $zero, $zero
/* 5AB4 */ jalr   $t9
/* 5AB8 */ nop
/* 5ABC */ lw     $gp, 0x54($sp)
/* 5AC0 */ b      .L5B10
/* 5AC4 */ lw     $v1, 0x0($s3)
/* 5AC8 */ lh     $v0, 0x2($t5)
.L5ACC:
/* 5ACC */ beql   $s6, $v0, .L5B14
/* 5AD0 */ sw     $v1, 0x0($s4)
/* 5AD4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 5AD8 */ sw     $zero, 0x10($sp)
/* 5ADC */ sw     $zero, 0x14($sp)
/* 5AE0 */ lw     $t6, 0x0($t6)
/* 5AE4 */ sw     $zero, 0x18($sp)
/* 5AE8 */ or     $a0, $zero, $zero
/* 5AEC */ lw     $t7, 0x0($t6)
/* 5AF0 */ andi   $a1, $v0, 0xFFFF
/* 5AF4 */ addiu  $a2, $zero, 0x7F
/* 5AF8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 5AFC */ or     $a3, $zero, $zero
/* 5B00 */ jalr   $t9
/* 5B04 */ nop
/* 5B08 */ lw     $gp, 0x54($sp)
/* 5B0C */ lw     $v1, 0x0($s3)
.L5B10:
/* 5B10 */ sw     $v1, 0x0($s4)
.L5B14:
/* 5B14 */ lw     $t0, GOT_bss($gp)
/* 5B18 */ addu   $t8, $s5, $s0
/* 5B1C */ lw     $v1, 0x0($t8)
/* 5B20 */ addiu  $t0, $t0, %lo(bss_38)
/* 5B24 */ addu   $v0, $s0, $t0
/* 5B28 */ lw     $t1, 0x0($v0)
/* 5B2C */ addiu  $s2, $s2, 0x1
/* 5B30 */ andi   $t2, $s2, 0xFF
/* 5B34 */ beq    $v1, $t1, .L5B68
/* 5B38 */ lwc1   $f0, 0x0($s1)
/* 5B3C */ c.le.s $f0, $f20
/* 5B40 */ sw     $v1, 0x0($v0)
/* 5B44 */ lui    $at, 0x42B4
/* 5B48 */ bc1fl  .L5B6C
/* 5B4C */ c.lt.s $f0, $f22
/* 5B50 */ mtc1   $at, $f10
/* 5B54 */ lw     $at, GOT_D_8008C958($gp)
/* 5B58 */ lwc1   $f6, 0x0($at)
/* 5B5C */ sub.s  $f8, $f10, $f6
/* 5B60 */ swc1   $f8, 0x0($s1)
/* 5B64 */ lwc1   $f0, 0x0($s1)
.L5B68:
/* 5B68 */ c.lt.s $f0, $f22
.L5B6C:
/* 5B6C */ slti   $at, $t2, 0xA
/* 5B70 */ bc1f   .L5B7C
/* 5B74 */ nop
/* 5B78 */ swc1   $f22, 0x0($s1)
.L5B7C:
/* 5B7C */ bnez   $at, .L5A18
/* 5B80 */ or     $s2, $t2, $zero
.L5B84:
/* 5B84 */ lw     $ra, 0x5C($sp)
/* 5B88 */ ldc1   $f20, 0x20($sp)
/* 5B8C */ ldc1   $f22, 0x28($sp)
/* 5B90 */ lw     $s0, 0x34($sp)
/* 5B94 */ lw     $s1, 0x38($sp)
/* 5B98 */ lw     $s2, 0x3C($sp)
/* 5B9C */ lw     $s3, 0x40($sp)
/* 5BA0 */ lw     $s4, 0x44($sp)
/* 5BA4 */ lw     $s5, 0x48($sp)
/* 5BA8 */ lw     $s6, 0x4C($sp)
/* 5BAC */ lw     $s7, 0x50($sp)
/* 5BB0 */ lw     $fp, 0x58($sp)
/* 5BB4 */ jr     $ra
/* 5BB8 */ addiu  $sp, $sp, 0xB0

# Draws health, magic and counters.
glabel hudDrawStatus
/* 5BBC */ lui    $gp, 0x0
/* 5BC0 */ ori    $gp, $gp, 0x0
/* 5BC4 */ nop
/* 5BC8 */ addiu  $sp, $sp, -0x88
/* 5BCC */ sw     $ra, 0x4C($sp)
/* 5BD0 */ sw     $gp, 0x48($sp)
/* 5BD4 */ sw     $s2, 0x44($sp)
/* 5BD8 */ sw     $s1, 0x40($sp)
/* 5BDC */ sw     $s0, 0x3C($sp)
/* 5BE0 */ sdc1   $f20, 0x30($sp)
/* 5BE4 */ sw     $a0, 0x88($sp)
/* 5BE8 */ sw     $a1, 0x8C($sp)
/* 5BEC */ sw     $a2, 0x90($sp)
/* 5BF0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 5BF4 */ jalr   $t9
/* 5BF8 */ nop
/* 5BFC */ lw     $gp, 0x48($sp)
/* 5C00 */ lw     $t7, 0x88($sp)
/* 5C04 */ sw     $v0, 0x70($sp)
/* 5C08 */ lw     $t6, GOT_ro($gp)
/* 5C0C */ lw     $t9, GOT_viGetSize($gp)
/* 5C10 */ lw     $t6, %lo(ro_0)($t6)
/* 5C14 */ sw     $t6, 0x68($sp)
/* 5C18 */ lw     $t8, 0x0($t7)
/* 5C1C */ jalr   $t9
/* 5C20 */ sw     $t8, 0x74($sp)
/* 5C24 */ lw     $gp, 0x48($sp)
/* 5C28 */ andi   $t7, $v0, 0xFFFF
/* 5C2C */ addiu  $t8, $t7, -0x1
/* 5C30 */ lw     $a2, GOT_bss($gp)
/* 5C34 */ mtc1   $zero, $f12
/* 5C38 */ mtc1   $t8, $f4
/* 5C3C */ addiu  $a2, $a2, %lo(bss_60)
/* 5C40 */ cvt.s.w $f6, $f4
/* 5C44 */ lui    $at, 0x4080
/* 5C48 */ mtc1   $at, $f8
/* 5C4C */ lw     $v1, 0x74($sp)
/* 5C50 */ lui    $t5, 0xED00
/* 5C54 */ addiu  $t3, $zero, 0x1
/* 5C58 */ mul.s  $f10, $f6, $f8
/* 5C5C */ addiu  $t4, $v1, 0x8
/* 5C60 */ sw     $t4, 0x74($sp)
/* 5C64 */ sw     $t5, 0x0($v1)
/* 5C68 */ trunc.w.s $f16, $f10
/* 5C6C */ mfc1   $t4, $f16
/* 5C70 */ nop
/* 5C74 */ andi   $t5, $t4, 0xFFF
/* 5C78 */ sll    $t6, $t5, 12
/* 5C7C */ ori    $t7, $t6, 0x3BC
/* 5C80 */ sw     $t7, 0x4($v1)
/* 5C84 */ lwc1   $f18, 0x0($a2)
/* 5C88 */ c.le.s $f12, $f18
/* 5C8C */ nop
/* 5C90 */ bc1tl  .L5CC8
/* 5C94 */ lui    $at, 0x437F
/* 5C98 */ lwc1   $f4, 0x1C($a2)
/* 5C9C */ c.le.s $f12, $f4
/* 5CA0 */ nop
/* 5CA4 */ bc1tl  .L5CC8
/* 5CA8 */ lui    $at, 0x437F
/* 5CAC */ lwc1   $f6, 0x14($a2)
/* 5CB0 */ lui    $at, 0x437F
/* 5CB4 */ c.le.s $f12, $f6
/* 5CB8 */ nop
/* 5CBC */ bc1fl  .L5CD8
/* 5CC0 */ mtc1   $at, $f14
/* 5CC4 */ lui    $at, 0x437F
.L5CC8:
/* 5CC8 */ mtc1   $at, $f14
/* 5CCC */ b      .L5CDC
/* 5CD0 */ mov.s  $f2, $f14
/* 5CD4 */ mtc1   $at, $f14
.L5CD8:
/* 5CD8 */ mov.s  $f2, $f12
.L5CDC:
/* 5CDC */ lw     $a1, GOT_bss($gp)
/* 5CE0 */ addiu  $a1, $a1, %lo(bss_0)
/* 5CE4 */ lwc1   $f0, 0x0($a1)
/* 5CE8 */ c.lt.s $f0, $f2
/* 5CEC */ nop
/* 5CF0 */ bc1f   .L5D30
/* 5CF4 */ lui    $at, 0x4108
/* 5CF8 */ mtc1   $at, $f8
/* 5CFC */ lw     $at, GOT_D_8008C958($gp)
/* 5D00 */ lwc1   $f10, 0x0($at)
/* 5D04 */ mul.s  $f16, $f8, $f10
/* 5D08 */ add.s  $f18, $f0, $f16
/* 5D0C */ swc1   $f18, 0x0($a1)
/* 5D10 */ lwc1   $f0, 0x0($a1)
/* 5D14 */ c.lt.s $f14, $f0
/* 5D18 */ nop
/* 5D1C */ bc1fl  .L5D78
/* 5D20 */ cfc1   $t8, $31
/* 5D24 */ swc1   $f14, 0x0($a1)
/* 5D28 */ b      .L5D74
/* 5D2C */ lwc1   $f0, 0x0($a1)
.L5D30:
/* 5D30 */ c.lt.s $f2, $f0
/* 5D34 */ lui    $at, 0x4108
/* 5D38 */ bc1fl  .L5D78
/* 5D3C */ cfc1   $t8, $31
/* 5D40 */ mtc1   $at, $f4
/* 5D44 */ lw     $at, GOT_D_8008C958($gp)
/* 5D48 */ lwc1   $f6, 0x0($at)
/* 5D4C */ mul.s  $f8, $f4, $f6
/* 5D50 */ sub.s  $f10, $f0, $f8
/* 5D54 */ swc1   $f10, 0x0($a1)
/* 5D58 */ lwc1   $f0, 0x0($a1)
/* 5D5C */ c.lt.s $f0, $f12
/* 5D60 */ nop
/* 5D64 */ bc1fl  .L5D78
/* 5D68 */ cfc1   $t8, $31
/* 5D6C */ swc1   $f12, 0x0($a1)
/* 5D70 */ lwc1   $f0, 0x0($a1)
.L5D74:
/* 5D74 */ cfc1   $t8, $31
.L5D78:
/* 5D78 */ ctc1   $t3, $31
/* 5D7C */ nop
/* 5D80 */ cvt.w.s $f16, $f0
/* 5D84 */ cfc1   $t3, $31
/* 5D88 */ nop
/* 5D8C */ andi   $t3, $t3, 0x78
/* 5D90 */ beqz   $t3, .L5DDC
/* 5D94 */ lui    $at, 0x4F00
/* 5D98 */ mtc1   $at, $f16
/* 5D9C */ addiu  $t3, $zero, 0x1
/* 5DA0 */ sub.s  $f16, $f0, $f16
/* 5DA4 */ ctc1   $t3, $31
/* 5DA8 */ nop
/* 5DAC */ cvt.w.s $f16, $f16
/* 5DB0 */ cfc1   $t3, $31
/* 5DB4 */ nop
/* 5DB8 */ andi   $t3, $t3, 0x78
/* 5DBC */ bnez   $t3, .L5DD4
/* 5DC0 */ nop
/* 5DC4 */ mfc1   $t3, $f16
/* 5DC8 */ lui    $at, 0x8000
/* 5DCC */ b      .L5DEC
/* 5DD0 */ or     $t3, $t3, $at
.L5DD4:
/* 5DD4 */ b      .L5DEC
/* 5DD8 */ addiu  $t3, $zero, -0x1
.L5DDC:
/* 5DDC */ mfc1   $t3, $f16
/* 5DE0 */ nop
/* 5DE4 */ bltz   $t3, .L5DD4
/* 5DE8 */ nop
.L5DEC:
/* 5DEC */ ctc1   $t8, $31
/* 5DF0 */ andi   $t9, $t3, 0xFF
/* 5DF4 */ beqz   $t9, .L5F5C
/* 5DF8 */ or     $t3, $t9, $zero
/* 5DFC */ lw     $s1, GOT_bss($gp)
/* 5E00 */ or     $s0, $zero, $zero
/* 5E04 */ addiu  $s2, $sp, 0x74
/* 5E08 */ addiu  $s1, $s1, %lo(bss_10)
/* 5E0C */ lw     $t4, 0x1C($s1)
/* 5E10 */ sra    $t5, $t4, 2
/* 5E14 */ blezl  $t5, .L5F60
/* 5E18 */ lwc1   $f18, 0x8($a2)
/* 5E1C */ or     $v1, $zero, $zero
/* 5E20 */ sb     $t3, 0x7E($sp)
/* 5E24 */ addiu  $t2, $zero, 0xA
.L5E28:
/* 5E28 */ lbu    $t3, 0x7E($sp)
/* 5E2C */ slti   $at, $v1, 0xD
/* 5E30 */ bnel   $at, $zero, .L5E58
/* 5E34 */ slti   $at, $v1, 0x7
/* 5E38 */ multu  $v1, $t2
/* 5E3C */ addiu  $t1, $zero, 0x14
/* 5E40 */ mflo   $t0
/* 5E44 */ addiu  $t0, $t0, -0x82
/* 5E48 */ sll    $t6, $t0, 24
/* 5E4C */ b      .L5E98
/* 5E50 */ sra    $t0, $t6, 24
/* 5E54 */ slti   $at, $v1, 0x7
.L5E58:
/* 5E58 */ bnez   $at, .L5E84
/* 5E5C */ nop
/* 5E60 */ multu  $v1, $t2
/* 5E64 */ sll    $t1, $t2, 24
/* 5E68 */ sra    $t4, $t1, 24
/* 5E6C */ or     $t1, $t4, $zero
/* 5E70 */ mflo   $t0
/* 5E74 */ addiu  $t0, $t0, -0x41
/* 5E78 */ sll    $t8, $t0, 24
/* 5E7C */ b      .L5E98
/* 5E80 */ sra    $t0, $t8, 24
.L5E84:
/* 5E84 */ multu  $v1, $t2
/* 5E88 */ or     $t1, $zero, $zero
/* 5E8C */ mflo   $t0
/* 5E90 */ sll    $t5, $t0, 24
/* 5E94 */ sra    $t0, $t5, 24
.L5E98:
/* 5E98 */ lw     $a0, 0x0($s1)
/* 5E9C */ addiu  $a2, $t0, 0x3C
/* 5EA0 */ addiu  $a3, $t1, 0x14
/* 5EA4 */ sra    $v0, $a0, 2
/* 5EA8 */ slt    $at, $v1, $v0
/* 5EAC */ beqz   $at, .L5EBC
/* 5EB0 */ addiu  $t4, $zero, 0xFF
/* 5EB4 */ b      .L5EDC
/* 5EB8 */ addiu  $v0, $zero, 0x11
.L5EBC:
/* 5EBC */ slt    $at, $v0, $v1
/* 5EC0 */ beqz   $at, .L5ED0
/* 5EC4 */ andi   $v0, $a0, 0x3
/* 5EC8 */ b      .L5EDC
/* 5ECC */ addiu  $v0, $zero, 0x8
.L5ED0:
/* 5ED0 */ addiu  $v0, $v0, 0x8
/* 5ED4 */ andi   $t7, $v0, 0xFF
/* 5ED8 */ or     $v0, $t7, $zero
.L5EDC:
/* 5EDC */ lw     $t9, GOT_bss($gp)
/* 5EE0 */ sll    $t8, $v0, 2
/* 5EE4 */ subu   $t8, $t8, $v0
/* 5EE8 */ sll    $t8, $t8, 3
/* 5EEC */ addiu  $t9, $t9, %lo(bss_6B8)
/* 5EF0 */ addu   $a1, $t8, $t9
/* 5EF4 */ lw     $t9, GOT_texDrawRects($gp)
/* 5EF8 */ addiu  $t5, $zero, 0xFF
/* 5EFC */ addiu  $t6, $zero, 0xFF
/* 5F00 */ sw     $t6, 0x18($sp)
/* 5F04 */ sw     $t5, 0x14($sp)
/* 5F08 */ or     $a0, $s2, $zero
/* 5F0C */ sw     $t4, 0x10($sp)
/* 5F10 */ sw     $t3, 0x1C($sp)
/* 5F14 */ jalr   $t9
/* 5F18 */ sb     $t3, 0x7E($sp)
/* 5F1C */ lw     $gp, 0x48($sp)
/* 5F20 */ addiu  $t2, $zero, 0xA
/* 5F24 */ lw     $t8, 0x1C($s1)
/* 5F28 */ addiu  $s0, $s0, 0x1
/* 5F2C */ andi   $v1, $s0, 0xFF
/* 5F30 */ sra    $t9, $t8, 2
/* 5F34 */ slt    $at, $v1, $t9
/* 5F38 */ bnez   $at, .L5E28
/* 5F3C */ or     $s0, $v1, $zero
/* 5F40 */ lw     $a2, GOT_bss($gp)
/* 5F44 */ lw     $a1, GOT_bss($gp)
/* 5F48 */ lui    $at, 0x437F
/* 5F4C */ mtc1   $at, $f14
/* 5F50 */ mtc1   $zero, $f12
/* 5F54 */ addiu  $a2, $a2, %lo(bss_60)
/* 5F58 */ addiu  $a1, $a1, %lo(bss_0)
.L5F5C:
/* 5F5C */ lwc1   $f18, 0x8($a2)
.L5F60:
/* 5F60 */ lw     $s1, GOT_bss($gp)
/* 5F64 */ addiu  $s2, $sp, 0x74
/* 5F68 */ c.le.s $f12, $f18
/* 5F6C */ addiu  $s1, $s1, %lo(bss_10)
/* 5F70 */ bc1t   .L5FCC
/* 5F74 */ nop
/* 5F78 */ lwc1   $f4, 0x14($a2)
/* 5F7C */ c.le.s $f12, $f4
/* 5F80 */ nop
/* 5F84 */ bc1t   .L5FCC
/* 5F88 */ nop
/* 5F8C */ lw     $a0, 0x70($sp)
/* 5F90 */ lw     $t4, 0x68($a0)
/* 5F94 */ lw     $t5, 0x0($t4)
/* 5F98 */ lw     $t9, 0xCC($t5)
/* 5F9C */ jalr   $t9
/* 5FA0 */ nop
/* 5FA4 */ addiu  $at, $zero, -0x1
/* 5FA8 */ beq    $v0, $at, .L5FD4
/* 5FAC */ lw     $gp, 0x48($sp)
/* 5FB0 */ lw     $a2, GOT_bss($gp)
/* 5FB4 */ lw     $a1, GOT_bss($gp)
/* 5FB8 */ lui    $at, 0x437F
/* 5FBC */ mtc1   $at, $f14
/* 5FC0 */ mtc1   $zero, $f12
/* 5FC4 */ addiu  $a2, $a2, %lo(bss_60)
/* 5FC8 */ addiu  $a1, $a1, %lo(bss_0)
.L5FCC:
/* 5FCC */ b      .L5FF4
/* 5FD0 */ mov.s  $f2, $f14
.L5FD4:
/* 5FD4 */ lw     $a2, GOT_bss($gp)
/* 5FD8 */ lw     $a1, GOT_bss($gp)
/* 5FDC */ lui    $at, 0x437F
/* 5FE0 */ mtc1   $at, $f14
/* 5FE4 */ mtc1   $zero, $f2
/* 5FE8 */ mtc1   $zero, $f12
/* 5FEC */ addiu  $a2, $a2, %lo(bss_60)
/* 5FF0 */ addiu  $a1, $a1, %lo(bss_0)
.L5FF4:
/* 5FF4 */ lw     $v0, GOT_bss($gp)
/* 5FF8 */ addiu  $v0, $v0, %lo(bss_8)
/* 5FFC */ lwc1   $f0, 0x0($v0)
/* 6000 */ c.lt.s $f0, $f2
/* 6004 */ nop
/* 6008 */ bc1f   .L6048
/* 600C */ lui    $at, 0x4108
/* 6010 */ mtc1   $at, $f6
/* 6014 */ lw     $at, GOT_D_8008C958($gp)
/* 6018 */ lwc1   $f8, 0x0($at)
/* 601C */ mul.s  $f10, $f6, $f8
/* 6020 */ add.s  $f16, $f0, $f10
/* 6024 */ swc1   $f16, 0x0($v0)
/* 6028 */ lwc1   $f0, 0x0($v0)
/* 602C */ c.lt.s $f14, $f0
/* 6030 */ nop
/* 6034 */ bc1fl  .L6090
/* 6038 */ cfc1   $t6, $31
/* 603C */ swc1   $f14, 0x0($v0)
/* 6040 */ b      .L608C
/* 6044 */ lwc1   $f0, 0x0($v0)
.L6048:
/* 6048 */ c.lt.s $f2, $f0
/* 604C */ lui    $at, 0x4108
/* 6050 */ bc1fl  .L6090
/* 6054 */ cfc1   $t6, $31
/* 6058 */ mtc1   $at, $f18
/* 605C */ lw     $at, GOT_D_8008C958($gp)
/* 6060 */ lwc1   $f4, 0x0($at)
/* 6064 */ mul.s  $f6, $f18, $f4
/* 6068 */ sub.s  $f8, $f0, $f6
/* 606C */ swc1   $f8, 0x0($v0)
/* 6070 */ lwc1   $f0, 0x0($v0)
/* 6074 */ c.lt.s $f0, $f12
/* 6078 */ nop
/* 607C */ bc1fl  .L6090
/* 6080 */ cfc1   $t6, $31
/* 6084 */ swc1   $f12, 0x0($v0)
/* 6088 */ lwc1   $f0, 0x0($v0)
.L608C:
/* 608C */ cfc1   $t6, $31
.L6090:
/* 6090 */ addiu  $v0, $zero, 0x1
/* 6094 */ ctc1   $v0, $31
/* 6098 */ nop
/* 609C */ cvt.w.s $f10, $f0
/* 60A0 */ cfc1   $v0, $31
/* 60A4 */ nop
/* 60A8 */ andi   $at, $v0, 0x4
/* 60AC */ andi   $v0, $v0, 0x78
/* 60B0 */ beql   $v0, $zero, .L6108
/* 60B4 */ mfc1   $v0, $f10
/* 60B8 */ lui    $at, 0x4F00
/* 60BC */ mtc1   $at, $f10
/* 60C0 */ addiu  $v0, $zero, 0x1
/* 60C4 */ sub.s  $f10, $f0, $f10
/* 60C8 */ ctc1   $v0, $31
/* 60CC */ nop
/* 60D0 */ cvt.w.s $f10, $f10
/* 60D4 */ cfc1   $v0, $31
/* 60D8 */ nop
/* 60DC */ andi   $at, $v0, 0x4
/* 60E0 */ andi   $v0, $v0, 0x78
/* 60E4 */ bnez   $v0, .L60FC
/* 60E8 */ nop
/* 60EC */ mfc1   $v0, $f10
/* 60F0 */ lui    $at, 0x8000
/* 60F4 */ b      .L6114
/* 60F8 */ or     $v0, $v0, $at
.L60FC:
/* 60FC */ b      .L6114
/* 6100 */ addiu  $v0, $zero, -0x1
/* 6104 */ mfc1   $v0, $f10
.L6108:
/* 6108 */ nop
/* 610C */ bltz   $v0, .L60FC
/* 6110 */ nop
.L6114:
/* 6114 */ ctc1   $t6, $31
/* 6118 */ andi   $t7, $v0, 0xFF
/* 611C */ beqz   $t7, .L6404
/* 6120 */ sb     $v0, 0x7E($sp)
/* 6124 */ lw     $t8, 0x20($s1)
/* 6128 */ addiu  $t0, $zero, 0x19
/* 612C */ or     $s0, $zero, $zero
/* 6130 */ div    $zero, $t8, $t0
/* 6134 */ bnez   $t0, .L6140
/* 6138 */ nop
/* 613C */ break  7
.L6140:
/* 6140 */ addiu  $at, $zero, -0x1
/* 6144 */ bne    $t0, $at, .L6158
/* 6148 */ lui    $at, 0x8000
/* 614C */ bne    $t8, $at, .L6158
/* 6150 */ nop
/* 6154 */ break  6
.L6158:
/* 6158 */ mflo   $t4
/* 615C */ addiu  $at, $zero, -0x100
/* 6160 */ blez   $t4, .L6404
/* 6164 */ or     $v1, $zero, $zero
/* 6168 */ or     $t5, $t7, $at
/* 616C */ lui    $at, 0x3F80
/* 6170 */ mtc1   $at, $f20
/* 6174 */ sw     $t5, 0x50($sp)
/* 6178 */ lw     $a0, 0x8($s1)
.L617C:
/* 617C */ lui    $at, 0x437F
/* 6180 */ mtc1   $at, $f14
/* 6184 */ div    $zero, $a0, $t0
/* 6188 */ lw     $a1, GOT_bss($gp)
/* 618C */ lw     $a2, GOT_bss($gp)
/* 6190 */ mflo   $v0
/* 6194 */ mtc1   $zero, $f12
/* 6198 */ addiu  $a1, $a1, %lo(bss_0)
/* 619C */ addiu  $a2, $a2, %lo(bss_60)
/* 61A0 */ bnez   $t0, .L61AC
/* 61A4 */ nop
/* 61A8 */ break  7
.L61AC:
/* 61AC */ addiu  $at, $zero, -0x1
/* 61B0 */ bne    $t0, $at, .L61C4
/* 61B4 */ lui    $at, 0x8000
/* 61B8 */ bne    $a0, $at, .L61C4
/* 61BC */ nop
/* 61C0 */ break  6
.L61C4:
/* 61C4 */ slt    $at, $v1, $v0
/* 61C8 */ beql   $at, $zero, .L61DC
/* 61CC */ slt    $at, $v0, $v1
/* 61D0 */ b      .L6220
/* 61D4 */ addiu  $v0, $zero, 0x42
/* 61D8 */ slt    $at, $v0, $v1
.L61DC:
/* 61DC */ beqz   $at, .L61EC
/* 61E0 */ nop
/* 61E4 */ b      .L6220
/* 61E8 */ or     $v0, $zero, $zero
.L61EC:
/* 61EC */ div    $zero, $a0, $t0
/* 61F0 */ mfhi   $v0
/* 61F4 */ sll    $t9, $v0, 1
/* 61F8 */ addiu  $v0, $t9, 0xD
/* 61FC */ bnez   $t0, .L6208
/* 6200 */ nop
/* 6204 */ break  7
.L6208:
/* 6208 */ addiu  $at, $zero, -0x1
/* 620C */ bne    $t0, $at, .L6220
/* 6210 */ lui    $at, 0x8000
/* 6214 */ bne    $a0, $at, .L6220
/* 6218 */ nop
/* 621C */ break  6
.L6220:
/* 6220 */ sll    $t6, $v1, 2
/* 6224 */ subu   $t6, $t6, $v1
/* 6228 */ sll    $t6, $t6, 2
/* 622C */ addiu  $t8, $t6, 0x3C
/* 6230 */ mtc1   $t8, $f16
/* 6234 */ mtc1   $v0, $f18
/* 6238 */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 623C */ cvt.s.w $f0, $f16
/* 6240 */ lui    $at, 0x4160
/* 6244 */ mtc1   $at, $f6
/* 6248 */ lw     $a1, GOT_bss($gp)
/* 624C */ lw     $t4, 0x50($sp)
/* 6250 */ cvt.s.w $f4, $f18
/* 6254 */ mfc1   $a3, $f0
/* 6258 */ addiu  $t7, $zero, 0x4002
/* 625C */ sw     $t7, 0x2C($sp)
/* 6260 */ swc1   $f0, 0x58($sp)
/* 6264 */ or     $a0, $s2, $zero
/* 6268 */ swc1   $f4, 0x10($sp)
/* 626C */ lui    $a2, 0x41B8
/* 6270 */ sw     $zero, 0x18($sp)
/* 6274 */ sw     $zero, 0x1C($sp)
/* 6278 */ swc1   $f20, 0x20($sp)
/* 627C */ swc1   $f20, 0x24($sp)
/* 6280 */ sw     $v0, 0x78($sp)
/* 6284 */ addiu  $a1, $a1, %lo(bss_A18)
/* 6288 */ swc1   $f6, 0x14($sp)
/* 628C */ jalr   $t9
/* 6290 */ sw     $t4, 0x28($sp)
/* 6294 */ lw     $v0, 0x78($sp)
/* 6298 */ addiu  $t9, $zero, 0x42
/* 629C */ lw     $gp, 0x48($sp)
/* 62A0 */ addiu  $t5, $v0, 0x17
/* 62A4 */ mtc1   $t5, $f8
/* 62A8 */ subu   $t6, $t9, $v0
/* 62AC */ mtc1   $t6, $f10
/* 62B0 */ cvt.s.w $f8, $f8
/* 62B4 */ lwc1   $f0, 0x58($sp)
/* 62B8 */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 62BC */ lui    $at, 0x4160
/* 62C0 */ mtc1   $at, $f18
/* 62C4 */ cvt.s.w $f16, $f10
/* 62C8 */ lw     $t4, 0x50($sp)
/* 62CC */ lw     $a1, GOT_bss($gp)
/* 62D0 */ mfc1   $a2, $f8
/* 62D4 */ addiu  $t7, $zero, 0x4002
/* 62D8 */ sll    $t8, $v0, 5
/* 62DC */ mfc1   $a3, $f0
/* 62E0 */ sw     $t8, 0x18($sp)
/* 62E4 */ sw     $t7, 0x2C($sp)
/* 62E8 */ swc1   $f16, 0x10($sp)
/* 62EC */ or     $a0, $s2, $zero
/* 62F0 */ sw     $zero, 0x1C($sp)
/* 62F4 */ swc1   $f20, 0x20($sp)
/* 62F8 */ swc1   $f20, 0x24($sp)
/* 62FC */ swc1   $f18, 0x14($sp)
/* 6300 */ sw     $t4, 0x28($sp)
/* 6304 */ jalr   $t9
/* 6308 */ addiu  $a1, $a1, %lo(bss_A00)
/* 630C */ lw     $t9, 0x20($s1)
/* 6310 */ addiu  $t0, $zero, 0x19
/* 6314 */ addiu  $s0, $s0, 0x1
/* 6318 */ div    $zero, $t9, $t0
/* 631C */ andi   $t5, $s0, 0xFF
/* 6320 */ or     $v1, $t5, $zero
/* 6324 */ mflo   $t6
/* 6328 */ or     $s0, $t5, $zero
/* 632C */ lw     $gp, 0x48($sp)
/* 6330 */ bnez   $t0, .L633C
/* 6334 */ nop
/* 6338 */ break  7
.L633C:
/* 633C */ addiu  $at, $zero, -0x1
/* 6340 */ bne    $t0, $at, .L6354
/* 6344 */ lui    $at, 0x8000
/* 6348 */ bne    $t9, $at, .L6354
/* 634C */ nop
/* 6350 */ break  6
.L6354:
/* 6354 */ slt    $at, $v1, $t6
/* 6358 */ bnel   $at, $zero, .L617C
/* 635C */ lw     $a0, 0x8($s1)
/* 6360 */ lw     $at, GOT_bss($gp)
/* 6364 */ cfc1   $t8, $31
/* 6368 */ addiu  $v0, $zero, 0x1
/* 636C */ ctc1   $v0, $31
/* 6370 */ lwc1   $f4, %lo(bss_8)($at)
/* 6374 */ lui    $at, 0x4F00
/* 6378 */ cvt.w.s $f6, $f4
/* 637C */ cfc1   $v0, $31
/* 6380 */ nop
/* 6384 */ andi   $v0, $v0, 0x78
/* 6388 */ beql   $v0, $zero, .L63D8
/* 638C */ mfc1   $v0, $f6
/* 6390 */ mtc1   $at, $f6
/* 6394 */ addiu  $v0, $zero, 0x1
/* 6398 */ sub.s  $f6, $f4, $f6
/* 639C */ ctc1   $v0, $31
/* 63A0 */ nop
/* 63A4 */ cvt.w.s $f6, $f6
/* 63A8 */ cfc1   $v0, $31
/* 63AC */ nop
/* 63B0 */ andi   $v0, $v0, 0x78
/* 63B4 */ bnez   $v0, .L63CC
/* 63B8 */ nop
/* 63BC */ mfc1   $v0, $f6
/* 63C0 */ lui    $at, 0x8000
/* 63C4 */ b      .L63E4
/* 63C8 */ or     $v0, $v0, $at
.L63CC:
/* 63CC */ b      .L63E4
/* 63D0 */ addiu  $v0, $zero, -0x1
/* 63D4 */ mfc1   $v0, $f6
.L63D8:
/* 63D8 */ nop
/* 63DC */ bltz   $v0, .L63CC
/* 63E0 */ nop
.L63E4:
/* 63E4 */ lw     $a2, GOT_bss($gp)
/* 63E8 */ lw     $a1, GOT_bss($gp)
/* 63EC */ lui    $at, 0x437F
/* 63F0 */ ctc1   $t8, $31
/* 63F4 */ mtc1   $at, $f14
/* 63F8 */ mtc1   $zero, $f12
/* 63FC */ addiu  $a2, $a2, %lo(bss_60)
/* 6400 */ addiu  $a1, $a1, %lo(bss_0)
.L6404:
/* 6404 */ cfc1   $t4, $31
/* 6408 */ addiu  $v1, $zero, 0x1
/* 640C */ ctc1   $v1, $31
/* 6410 */ lwc1   $f8, 0x0($a1)
/* 6414 */ lui    $at, 0x3F80
/* 6418 */ mtc1   $at, $f20
/* 641C */ cvt.w.s $f10, $f8
/* 6420 */ lui    $at, 0x4F00
/* 6424 */ andi   $a0, $v0, 0xFF
/* 6428 */ cfc1   $v1, $31
/* 642C */ nop
/* 6430 */ andi   $v1, $v1, 0x78
/* 6434 */ beql   $v1, $zero, .L6484
/* 6438 */ mfc1   $v1, $f10
/* 643C */ mtc1   $at, $f10
/* 6440 */ addiu  $v1, $zero, 0x1
/* 6444 */ sub.s  $f10, $f8, $f10
/* 6448 */ ctc1   $v1, $31
/* 644C */ nop
/* 6450 */ cvt.w.s $f10, $f10
/* 6454 */ cfc1   $v1, $31
/* 6458 */ nop
/* 645C */ andi   $v1, $v1, 0x78
/* 6460 */ bnez   $v1, .L6478
/* 6464 */ nop
/* 6468 */ mfc1   $v1, $f10
/* 646C */ lui    $at, 0x8000
/* 6470 */ b      .L6490
/* 6474 */ or     $v1, $v1, $at
.L6478:
/* 6478 */ b      .L6490
/* 647C */ addiu  $v1, $zero, -0x1
/* 6480 */ mfc1   $v1, $f10
.L6484:
/* 6484 */ nop
/* 6488 */ bltz   $v1, .L6478
/* 648C */ nop
.L6490:
/* 6490 */ andi   $t7, $v1, 0xFF
/* 6494 */ slt    $at, $t7, $a0
/* 6498 */ ctc1   $t4, $31
/* 649C */ beqz   $at, .L64AC
/* 64A0 */ or     $v1, $t7, $zero
/* 64A4 */ b      .L64B0
/* 64A8 */ sb     $a0, 0x7E($sp)
.L64AC:
/* 64AC */ sb     $v1, 0x7E($sp)
.L64B0:
/* 64B0 */ lbu    $t5, 0x7E($sp)
/* 64B4 */ lw     $t9, 0x70($sp)
/* 64B8 */ beql   $t5, $zero, .L6580
/* 64BC */ lwc1   $f16, 0xC($a2)
/* 64C0 */ lh     $t6, 0x46($t9)
/* 64C4 */ addiu  $at, $zero, 0x1F
/* 64C8 */ addiu  $t0, $zero, 0x2
/* 64CC */ bne    $t6, $at, .L64E4
/* 64D0 */ addiu  $t1, $zero, -0x1
/* 64D4 */ or     $t0, $zero, $zero
/* 64D8 */ or     $t1, $zero, $zero
/* 64DC */ b      .L64E8
/* 64E0 */ addiu  $v0, $zero, 0x35
.L64E4:
/* 64E4 */ addiu  $v0, $zero, 0x28
.L64E8:
/* 64E8 */ lw     $t4, GOT_data($gp)
/* 64EC */ lw     $t9, GOT_texLoad($gp)
/* 64F0 */ sll    $t8, $v0, 1
/* 64F4 */ addiu  $t4, $t4, %lo(data_9D8)
/* 64F8 */ addu   $t7, $t8, $t4
/* 64FC */ lh     $a0, 0x0($t7)
/* 6500 */ sb     $t1, 0x7C($sp)
/* 6504 */ jalr   $t9
/* 6508 */ sb     $t0, 0x7D($sp)
/* 650C */ lw     $gp, 0x48($sp)
/* 6510 */ lb     $t0, 0x7D($sp)
/* 6514 */ lb     $t1, 0x7C($sp)
/* 6518 */ lw     $s0, GOT_data($gp)
/* 651C */ lbu    $t5, 0x7E($sp)
/* 6520 */ or     $a0, $s2, $zero
/* 6524 */ addiu  $s0, $s0, %lo(data_68)
/* 6528 */ sw     $v0, 0x0($s0)
/* 652C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 6530 */ or     $a1, $v0, $zero
/* 6534 */ sw     $zero, 0x10($sp)
/* 6538 */ sw     $zero, 0x14($sp)
/* 653C */ sw     $zero, 0x1C($sp)
/* 6540 */ addiu  $a2, $t0, 0x14
/* 6544 */ addiu  $a3, $t1, 0xA
/* 6548 */ jalr   $t9
/* 654C */ sw     $t5, 0x18($sp)
/* 6550 */ lw     $gp, 0x48($sp)
/* 6554 */ lw     $a0, 0x0($s0)
/* 6558 */ lw     $t9, GOT_texFreeTexture($gp)
/* 655C */ jalr   $t9
/* 6560 */ nop
/* 6564 */ lw     $gp, 0x48($sp)
/* 6568 */ lui    $at, 0x437F
/* 656C */ mtc1   $at, $f14
/* 6570 */ lw     $a2, GOT_bss($gp)
/* 6574 */ mtc1   $zero, $f12
/* 6578 */ addiu  $a2, $a2, %lo(bss_60)
/* 657C */ lwc1   $f16, 0xC($a2)
.L6580:
/* 6580 */ lui    $at, 0x4108
/* 6584 */ addiu  $t6, $zero, 0x1
/* 6588 */ c.le.s $f12, $f16
/* 658C */ nop
/* 6590 */ bc1t   .L65AC
/* 6594 */ nop
/* 6598 */ lwc1   $f18, 0x14($a2)
/* 659C */ c.le.s $f12, $f18
/* 65A0 */ nop
/* 65A4 */ bc1fl  .L65B8
/* 65A8 */ mov.s  $f2, $f12
.L65AC:
/* 65AC */ b      .L65B8
/* 65B0 */ mov.s  $f2, $f14
/* 65B4 */ mov.s  $f2, $f12
.L65B8:
/* 65B8 */ lw     $v0, GOT_bss($gp)
/* 65BC */ addiu  $v0, $v0, %lo(bss_4)
/* 65C0 */ lwc1   $f0, 0x0($v0)
/* 65C4 */ c.lt.s $f0, $f2
/* 65C8 */ nop
/* 65CC */ bc1fl  .L6610
/* 65D0 */ c.lt.s $f2, $f0
/* 65D4 */ mtc1   $at, $f4
/* 65D8 */ lw     $at, GOT_D_8008C958($gp)
/* 65DC */ lwc1   $f6, 0x0($at)
/* 65E0 */ mul.s  $f8, $f4, $f6
/* 65E4 */ add.s  $f10, $f0, $f8
/* 65E8 */ swc1   $f10, 0x0($v0)
/* 65EC */ lwc1   $f0, 0x0($v0)
/* 65F0 */ c.lt.s $f14, $f0
/* 65F4 */ nop
/* 65F8 */ bc1fl  .L6654
/* 65FC */ cfc1   $t9, $31
/* 6600 */ swc1   $f14, 0x0($v0)
/* 6604 */ b      .L6650
/* 6608 */ lwc1   $f0, 0x0($v0)
/* 660C */ c.lt.s $f2, $f0
.L6610:
/* 6610 */ lui    $at, 0x4108
/* 6614 */ bc1fl  .L6654
/* 6618 */ cfc1   $t9, $31
/* 661C */ mtc1   $at, $f16
/* 6620 */ lw     $at, GOT_D_8008C958($gp)
/* 6624 */ lwc1   $f18, 0x0($at)
/* 6628 */ mul.s  $f4, $f16, $f18
/* 662C */ sub.s  $f6, $f0, $f4
/* 6630 */ swc1   $f6, 0x0($v0)
/* 6634 */ lwc1   $f0, 0x0($v0)
/* 6638 */ c.lt.s $f0, $f12
/* 663C */ nop
/* 6640 */ bc1fl  .L6654
/* 6644 */ cfc1   $t9, $31
/* 6648 */ swc1   $f12, 0x0($v0)
/* 664C */ lwc1   $f0, 0x0($v0)
.L6650:
/* 6650 */ cfc1   $t9, $31
.L6654:
/* 6654 */ ctc1   $t6, $31
/* 6658 */ lui    $at, 0x4F00
/* 665C */ cvt.w.s $f8, $f0
/* 6660 */ cfc1   $t6, $31
/* 6664 */ nop
/* 6668 */ andi   $t6, $t6, 0x78
/* 666C */ beql   $t6, $zero, .L66BC
/* 6670 */ mfc1   $t6, $f8
/* 6674 */ mtc1   $at, $f8
/* 6678 */ addiu  $t6, $zero, 0x1
/* 667C */ sub.s  $f8, $f0, $f8
/* 6680 */ ctc1   $t6, $31
/* 6684 */ nop
/* 6688 */ cvt.w.s $f8, $f8
/* 668C */ cfc1   $t6, $31
/* 6690 */ nop
/* 6694 */ andi   $t6, $t6, 0x78
/* 6698 */ bnez   $t6, .L66B0
/* 669C */ nop
/* 66A0 */ mfc1   $t6, $f8
/* 66A4 */ lui    $at, 0x8000
/* 66A8 */ b      .L66C8
/* 66AC */ or     $t6, $t6, $at
.L66B0:
/* 66B0 */ b      .L66C8
/* 66B4 */ addiu  $t6, $zero, -0x1
/* 66B8 */ mfc1   $t6, $f8
.L66BC:
/* 66BC */ nop
/* 66C0 */ bltz   $t6, .L66B0
/* 66C4 */ nop
.L66C8:
/* 66C8 */ ctc1   $t9, $31
/* 66CC */ andi   $t8, $t6, 0xFF
/* 66D0 */ beqz   $t8, .L695C
/* 66D4 */ sb     $t6, 0x7E($sp)
/* 66D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 66DC */ addiu  $a0, $zero, 0x919
/* 66E0 */ jalr   $t9
/* 66E4 */ nop
/* 66E8 */ beqz   $v0, .L695C
/* 66EC */ lw     $gp, 0x48($sp)
/* 66F0 */ lw     $t0, GOT_bss($gp)
/* 66F4 */ lbu    $t4, 0x7E($sp)
/* 66F8 */ addiu  $at, $zero, 0xFF
/* 66FC */ addiu  $t0, $t0, %lo(bss_89)
/* 6700 */ sb     $zero, 0x0($t0)
/* 6704 */ bne    $t4, $at, .L67A8
/* 6708 */ sw     $t4, 0x5C($sp)
/* 670C */ lw     $v1, GOT_bss($gp)
/* 6710 */ addiu  $t7, $zero, 0xB
/* 6714 */ addiu  $v1, $v1, %lo(bss_8B)
/* 6718 */ lbu    $v0, 0x0($v1)
/* 671C */ beqz   $v0, .L674C
/* 6720 */ subu   $t5, $t7, $v0
/* 6724 */ addiu  $t9, $v0, -0x1
/* 6728 */ andi   $t6, $t9, 0xFF
/* 672C */ sb     $t5, 0x0($t0)
/* 6730 */ bnez   $t6, .L67A8
/* 6734 */ sb     $t9, 0x0($v1)
/* 6738 */ lw     $s0, GOT_bss($gp)
/* 673C */ addiu  $t8, $zero, 0x50
/* 6740 */ addiu  $s0, $s0, %lo(bss_8A)
/* 6744 */ b      .L67A8
/* 6748 */ sb     $t8, 0x0($s0)
.L674C:
/* 674C */ lw     $s0, GOT_bss($gp)
/* 6750 */ addiu  $s0, $s0, %lo(bss_8A)
/* 6754 */ lbu    $v0, 0x0($s0)
/* 6758 */ beqz   $v0, .L6784
/* 675C */ addiu  $t4, $v0, -0x1
/* 6760 */ andi   $v1, $t4, 0xFF
/* 6764 */ slti   $at, $v1, 0x6
/* 6768 */ beqz   $at, .L67A8
/* 676C */ sb     $t4, 0x0($s0)
/* 6770 */ sra    $t7, $v1, 1
/* 6774 */ addiu  $t5, $zero, 0x3
/* 6778 */ subu   $t9, $t5, $t7
/* 677C */ b      .L67A8
/* 6780 */ sb     $t9, 0x0($t0)
.L6784:
/* 6784 */ lw     $t9, GOT_mathRnd($gp)
/* 6788 */ addiu  $a0, $zero, 0x14
/* 678C */ addiu  $a1, $zero, 0xFF
/* 6790 */ jalr   $t9
/* 6794 */ nop
/* 6798 */ lw     $gp, 0x48($sp)
/* 679C */ sb     $v0, 0x0($s0)
/* 67A0 */ lw     $t0, GOT_bss($gp)
/* 67A4 */ addiu  $t0, $t0, %lo(bss_89)
.L67A8:
/* 67A8 */ lw     $t7, 0x5C($sp)
/* 67AC */ lui    $at, 0x4180
/* 67B0 */ mtc1   $at, $f0
/* 67B4 */ lbu    $t6, 0x0($t0)
/* 67B8 */ addiu  $at, $zero, -0x100
/* 67BC */ or     $t9, $t7, $at
/* 67C0 */ lw     $t5, GOT_bss($gp)
/* 67C4 */ sw     $t9, 0x28($sp)
/* 67C8 */ sll    $t8, $t6, 2
/* 67CC */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 67D0 */ subu   $t8, $t8, $t6
/* 67D4 */ sll    $t8, $t8, 3
/* 67D8 */ addiu  $t4, $t8, 0x1B0
/* 67DC */ addiu  $t6, $zero, 0x4002
/* 67E0 */ addiu  $t5, $t5, %lo(bss_6B8)
/* 67E4 */ addu   $a1, $t4, $t5
/* 67E8 */ sw     $t6, 0x2C($sp)
/* 67EC */ or     $a0, $s2, $zero
/* 67F0 */ lui    $a2, 0x437C
/* 67F4 */ lui    $a3, 0x4346
/* 67F8 */ sw     $zero, 0x18($sp)
/* 67FC */ sw     $zero, 0x1C($sp)
/* 6800 */ swc1   $f20, 0x20($sp)
/* 6804 */ swc1   $f20, 0x24($sp)
/* 6808 */ swc1   $f0, 0x10($sp)
/* 680C */ jalr   $t9
/* 6810 */ swc1   $f0, 0x14($sp)
/* 6814 */ lw     $gp, 0x48($sp)
/* 6818 */ addiu  $a0, $sp, 0x68
/* 681C */ lw     $a2, 0xC($s1)
/* 6820 */ lw     $t9, GOT_sprintf($gp)
/* 6824 */ lw     $a1, GOT_ro($gp)
/* 6828 */ jalr   $t9
/* 682C */ addiu  $a1, $a1, %lo(ro_4)
/* 6830 */ lw     $gp, 0x48($sp)
/* 6834 */ addiu  $t8, $zero, 0xF0
/* 6838 */ sw     $t8, 0x10($sp)
/* 683C */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 6840 */ addiu  $a0, $zero, 0x3
/* 6844 */ or     $a1, $zero, $zero
/* 6848 */ or     $a2, $zero, $zero
/* 684C */ jalr   $t9
/* 6850 */ addiu  $a3, $zero, 0x140
/* 6854 */ lw     $gp, 0x48($sp)
/* 6858 */ addiu  $a0, $zero, 0x3
/* 685C */ addiu  $a1, $zero, 0x1
/* 6860 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 6864 */ jalr   $t9
/* 6868 */ nop
/* 686C */ lw     $gp, 0x48($sp)
/* 6870 */ addiu  $a0, $zero, 0x3
/* 6874 */ or     $a1, $zero, $zero
/* 6878 */ lw     $t9, GOT_fontSetWindowBoxColour($gp)
/* 687C */ or     $a2, $zero, $zero
/* 6880 */ or     $a3, $zero, $zero
/* 6884 */ jalr   $t9
/* 6888 */ sw     $zero, 0x10($sp)
/* 688C */ lw     $gp, 0x48($sp)
/* 6890 */ addiu  $a0, $zero, 0x3
/* 6894 */ lw     $t9, GOT_fontClearWindow($gp)
/* 6898 */ jalr   $t9
/* 689C */ nop
/* 68A0 */ lw     $gp, 0x48($sp)
/* 68A4 */ lw     $t5, 0x5C($sp)
/* 68A8 */ addiu  $t4, $zero, 0xFF
/* 68AC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 68B0 */ sw     $t4, 0x10($sp)
/* 68B4 */ addiu  $a0, $zero, 0x3
/* 68B8 */ addiu  $a1, $zero, 0xFF
/* 68BC */ addiu  $a2, $zero, 0xFF
/* 68C0 */ addiu  $a3, $zero, 0xFF
/* 68C4 */ jalr   $t9
/* 68C8 */ sw     $t5, 0x14($sp)
/* 68CC */ lw     $gp, 0x48($sp)
/* 68D0 */ addiu  $t7, $zero, 0x1
/* 68D4 */ sw     $t7, 0x10($sp)
/* 68D8 */ lw     $t9, GOT_fontAddText($gp)
/* 68DC */ addiu  $a0, $zero, 0x3
/* 68E0 */ addiu  $a1, $zero, 0x10E
/* 68E4 */ addiu  $a2, $zero, 0xCA
/* 68E8 */ addiu  $a3, $sp, 0x68
/* 68EC */ jalr   $t9
/* 68F0 */ sw     $zero, 0x14($sp)
/* 68F4 */ lw     $gp, 0x48($sp)
/* 68F8 */ addiu  $t9, $zero, 0xFF
/* 68FC */ sw     $t9, 0x10($sp)
/* 6900 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 6904 */ addiu  $t6, $zero, 0xFF
/* 6908 */ sw     $t6, 0x14($sp)
/* 690C */ addiu  $a0, $zero, 0x3
/* 6910 */ addiu  $a1, $zero, 0x14
/* 6914 */ addiu  $a2, $zero, 0x14
/* 6918 */ jalr   $t9
/* 691C */ addiu  $a3, $zero, 0x14
/* 6920 */ lw     $gp, 0x48($sp)
/* 6924 */ addiu  $a0, $zero, 0x3
/* 6928 */ addiu  $a1, $zero, 0x1
/* 692C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 6930 */ jalr   $t9
/* 6934 */ nop
/* 6938 */ lw     $gp, 0x48($sp)
/* 693C */ or     $a0, $s2, $zero
/* 6940 */ lw     $a1, 0x8C($sp)
/* 6944 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 6948 */ lw     $a2, 0x90($sp)
/* 694C */ addiu  $a3, $zero, 0x3
/* 6950 */ jalr   $t9
/* 6954 */ nop
/* 6958 */ lw     $gp, 0x48($sp)
.L695C:
/* 695C */ lw     $t8, 0x74($sp)
/* 6960 */ lw     $t4, 0x88($sp)
/* 6964 */ sw     $t8, 0x0($t4)
/* 6968 */ lw     $ra, 0x4C($sp)
/* 696C */ ldc1   $f20, 0x30($sp)
/* 6970 */ lw     $s0, 0x3C($sp)
/* 6974 */ lw     $s1, 0x40($sp)
/* 6978 */ lw     $s2, 0x44($sp)
/* 697C */ jr     $ra
/* 6980 */ addiu  $sp, $sp, 0x88

# Buttons from a sequence replace the pad for the HUD; -1 ends it.
# export 16
glabel hudForceButtons
/* 6984 */ lui    $gp, 0x0
/* 6988 */ ori    $gp, $gp, 0x0
/* 698C */ nop
/* 6990 */ addiu  $at, $zero, -0x1
/* 6994 */ bne    $a0, $at, .L69B0
/* 6998 */ nop
/* 699C */ lw     $at, GOT_bss($gp)
/* 69A0 */ sw     $zero, %lo(bss_C54)($at)
/* 69A4 */ lw     $at, GOT_bss($gp)
/* 69A8 */ jr     $ra
/* 69AC */ sb     $zero, %lo(bss_C48)($at)
.L69B0:
/* 69B0 */ lw     $at, GOT_bss($gp)
/* 69B4 */ addiu  $t6, $zero, 0x1
/* 69B8 */ sw     $a0, %lo(bss_C54)($at)
/* 69BC */ lw     $at, GOT_bss($gp)
/* 69C0 */ sb     $t6, %lo(bss_C48)($at)
/* 69C4 */ jr     $ra
/* 69C8 */ nop

# Clears the record of the pickup icon.
glabel hudClearPickupIcon
/* 69CC */ lui    $gp, 0x0
/* 69D0 */ ori    $gp, $gp, 0x0
/* 69D4 */ nop
/* 69D8 */ mtc1   $zero, $f4
/* 69DC */ addiu  $t6, $zero, -0x1
/* 69E0 */ sw     $t6, 0x4($a0)
/* 69E4 */ sh     $zero, 0xC($a0)
/* 69E8 */ sw     $zero, 0x0($a0)
/* 69EC */ swc1   $f4, 0x8($a0)
/* 69F0 */ jr     $ra
/* 69F4 */ nop

# Shows the icon of an item, found by its game bit, for some time.
# export 17
glabel hudShowItemIcon
/* 69F8 */ lui    $gp, 0x0
/* 69FC */ ori    $gp, $gp, 0x0
/* 6A00 */ nop
/* 6A04 */ addiu  $sp, $sp, -0x30
/* 6A08 */ sw     $s3, 0x24($sp)
/* 6A0C */ lw     $s3, GOT_bss($gp)
/* 6A10 */ lw     $v0, GOT_data($gp)
/* 6A14 */ sw     $s1, 0x1C($sp)
/* 6A18 */ sll    $s1, $a0, 16
/* 6A1C */ sra    $t6, $s1, 16
/* 6A20 */ or     $s1, $t6, $zero
/* 6A24 */ sw     $ra, 0x2C($sp)
/* 6A28 */ sw     $gp, 0x28($sp)
/* 6A2C */ sw     $s2, 0x20($sp)
/* 6A30 */ sw     $s0, 0x18($sp)
/* 6A34 */ sw     $a0, 0x30($sp)
/* 6A38 */ sw     $a1, 0x34($sp)
/* 6A3C */ sw     $a2, 0x38($sp)
/* 6A40 */ addiu  $s3, $s3, %lo(bss_C88)
/* 6A44 */ addiu  $v0, $v0, %lo(data_8F0)
/* 6A48 */ lw     $t7, 0x0($v0)
/* 6A4C */ or     $s2, $v0, $zero
/* 6A50 */ sw     $zero, 0x0($s3)
/* 6A54 */ beql   $t7, $zero, .L6AC4
/* 6A58 */ lw     $t9, 0x0($s3)
/* 6A5C */ lw     $t8, GOT_data($gp)
/* 6A60 */ addiu  $s0, $zero, -0x1
/* 6A64 */ addiu  $t8, $t8, %lo(data_8F0)
/* 6A68 */ lw     $a0, 0x0($t8)
/* 6A6C */ lh     $v1, 0x0($a0)
.L6A70:
/* 6A70 */ or     $v0, $a0, $zero
/* 6A74 */ beql   $s0, $v1, .L6AB4
/* 6A78 */ lw     $a0, 0x10($s2)
.L6A7C:
/* 6A7C */ bnel   $s1, $v1, .L6AA4
/* 6A80 */ lh     $v1, 0xC($v0)
/* 6A84 */ lw     $t9, GOT_texLoad($gp)
/* 6A88 */ lh     $a0, 0x4($v0)
/* 6A8C */ jalr   $t9
/* 6A90 */ nop
/* 6A94 */ lw     $gp, 0x28($sp)
/* 6A98 */ b      .L6AB0
/* 6A9C */ sw     $v0, 0x0($s3)
/* 6AA0 */ lh     $v1, 0xC($v0)
.L6AA4:
/* 6AA4 */ addiu  $v0, $v0, 0xC
/* 6AA8 */ bne    $s0, $v1, .L6A7C
/* 6AAC */ nop
.L6AB0:
/* 6AB0 */ lw     $a0, 0x10($s2)
.L6AB4:
/* 6AB4 */ addiu  $s2, $s2, 0x10
/* 6AB8 */ bnel   $a0, $zero, .L6A70
/* 6ABC */ lh     $v1, 0x0($a0)
/* 6AC0 */ lw     $t9, 0x0($s3)
.L6AC4:
/* 6AC4 */ lw     $t0, 0x34($sp)
/* 6AC8 */ beql   $t9, $zero, .L6AE8
/* 6ACC */ lw     $ra, 0x2C($sp)
/* 6AD0 */ lw     $t1, 0x38($sp)
/* 6AD4 */ mtc1   $zero, $f4
/* 6AD8 */ sw     $t0, 0x4($s3)
/* 6ADC */ sh     $t1, 0xC($s3)
/* 6AE0 */ swc1   $f4, 0x8($s3)
/* 6AE4 */ lw     $ra, 0x2C($sp)
.L6AE8:
/* 6AE8 */ lw     $s0, 0x18($sp)
/* 6AEC */ lw     $s1, 0x1C($sp)
/* 6AF0 */ lw     $s2, 0x20($sp)
/* 6AF4 */ lw     $s3, 0x24($sp)
/* 6AF8 */ jr     $ra
/* 6AFC */ addiu  $sp, $sp, 0x30

# Shows a texture as the pickup icon for some time.
# export 18
glabel hudShowTextureIcon
/* 6B00 */ lui    $gp, 0x0
/* 6B04 */ ori    $gp, $gp, 0x0
/* 6B08 */ nop
/* 6B0C */ addiu  $sp, $sp, -0x20
/* 6B10 */ sw     $a0, 0x20($sp)
/* 6B14 */ sll    $t6, $a0, 16
/* 6B18 */ sra    $a0, $t6, 16
/* 6B1C */ sw     $ra, 0x1C($sp)
/* 6B20 */ sw     $gp, 0x18($sp)
/* 6B24 */ sw     $a1, 0x24($sp)
/* 6B28 */ sw     $a2, 0x28($sp)
/* 6B2C */ lw     $t9, GOT_texLoad($gp)
/* 6B30 */ jalr   $t9
/* 6B34 */ nop
/* 6B38 */ lw     $gp, 0x18($sp)
/* 6B3C */ lw     $v1, GOT_bss($gp)
/* 6B40 */ addiu  $v1, $v1, %lo(bss_C88)
/* 6B44 */ beqz   $v0, .L6B64
/* 6B48 */ sw     $v0, 0x0($v1)
/* 6B4C */ lw     $t9, 0x24($sp)
/* 6B50 */ lw     $t0, 0x28($sp)
/* 6B54 */ mtc1   $zero, $f4
/* 6B58 */ sw     $t9, 0x4($v1)
/* 6B5C */ sh     $t0, 0xC($v1)
/* 6B60 */ swc1   $f4, 0x8($v1)
.L6B64:
/* 6B64 */ lw     $ra, 0x1C($sp)
/* 6B68 */ addiu  $sp, $sp, 0x20
/* 6B6C */ jr     $ra
/* 6B70 */ nop

# Draws the pickup icon, fades it and frees it at the end.
glabel hudDrawPickupIcon
/* 6B74 */ lui    $gp, 0x0
/* 6B78 */ ori    $gp, $gp, 0x0
/* 6B7C */ nop
/* 6B80 */ addiu  $sp, $sp, -0x38
/* 6B84 */ sw     $s0, 0x28($sp)
/* 6B88 */ or     $s0, $a1, $zero
/* 6B8C */ sw     $ra, 0x34($sp)
/* 6B90 */ sw     $gp, 0x30($sp)
/* 6B94 */ sw     $s1, 0x2C($sp)
/* 6B98 */ sw     $a0, 0x38($sp)
/* 6B9C */ lw     $v0, 0x4($s0)
/* 6BA0 */ bltzl  $v0, .L7090
/* 6BA4 */ lw     $ra, 0x34($sp)
/* 6BA8 */ lw     $v1, GOT_D_8008C950($gp)
/* 6BAC */ addiu  $a2, $zero, 0x16
/* 6BB0 */ addiu  $a3, $zero, 0xB0
/* 6BB4 */ lbu    $t6, 0x0($v1)
/* 6BB8 */ addiu  $t9, $zero, 0xFF
/* 6BBC */ addiu  $t3, $zero, 0x1
/* 6BC0 */ subu   $t7, $v0, $t6
/* 6BC4 */ sw     $t7, 0x4($s0)
/* 6BC8 */ bgez   $t7, .L6BEC
/* 6BCC */ or     $v0, $t7, $zero
/* 6BD0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 6BD4 */ lw     $a0, 0x0($s0)
/* 6BD8 */ jalr   $t9
/* 6BDC */ nop
/* 6BE0 */ lw     $gp, 0x30($sp)
/* 6BE4 */ b      .L708C
/* 6BE8 */ sw     $zero, 0x0($s0)
.L6BEC:
/* 6BEC */ mtc1   $v0, $f4
/* 6BF0 */ lui    $at, 0x41F0
/* 6BF4 */ mtc1   $at, $f14
/* 6BF8 */ cvt.s.w $f2, $f4
/* 6BFC */ lui    $at, 0x437F
/* 6C00 */ c.lt.s $f2, $f14
/* 6C04 */ nop
/* 6C08 */ bc1fl  .L6C34
/* 6C0C */ mtc1   $at, $f12
/* 6C10 */ lui    $at, 0x437F
/* 6C14 */ mtc1   $at, $f12
/* 6C18 */ nop
/* 6C1C */ mul.s  $f6, $f2, $f12
/* 6C20 */ div.s  $f8, $f6, $f14
/* 6C24 */ swc1   $f8, 0x8($s0)
/* 6C28 */ b      .L6C98
/* 6C2C */ lwc1   $f0, 0x8($s0)
/* 6C30 */ mtc1   $at, $f12
.L6C34:
/* 6C34 */ lwc1   $f0, 0x8($s0)
/* 6C38 */ c.eq.s $f12, $f0
/* 6C3C */ nop
/* 6C40 */ bc1tl  .L6C9C
/* 6C44 */ cfc1   $t2, $31
/* 6C48 */ lbu    $t8, 0x0($v1)
/* 6C4C */ lui    $at, 0x4108
/* 6C50 */ mtc1   $at, $f10
/* 6C54 */ mtc1   $t8, $f16
/* 6C58 */ lui    $at, 0x4F80
/* 6C5C */ bgez   $t8, .L6C70
/* 6C60 */ cvt.s.w $f18, $f16
/* 6C64 */ mtc1   $at, $f4
/* 6C68 */ nop
/* 6C6C */ add.s  $f18, $f18, $f4
.L6C70:
/* 6C70 */ mul.s  $f6, $f10, $f18
/* 6C74 */ add.s  $f8, $f0, $f6
/* 6C78 */ swc1   $f8, 0x8($s0)
/* 6C7C */ lwc1   $f0, 0x8($s0)
/* 6C80 */ c.lt.s $f12, $f0
/* 6C84 */ nop
/* 6C88 */ bc1fl  .L6C9C
/* 6C8C */ cfc1   $t2, $31
/* 6C90 */ swc1   $f12, 0x8($s0)
/* 6C94 */ lwc1   $f0, 0x8($s0)
.L6C98:
/* 6C98 */ cfc1   $t2, $31
.L6C9C:
/* 6C9C */ ctc1   $t3, $31
/* 6CA0 */ lw     $a1, GOT_bss($gp)
/* 6CA4 */ addiu  $t0, $zero, 0xFF
/* 6CA8 */ cvt.w.s $f16, $f0
/* 6CAC */ addiu  $t1, $zero, 0xFF
/* 6CB0 */ sw     $t1, 0x18($sp)
/* 6CB4 */ sw     $t0, 0x14($sp)
/* 6CB8 */ cfc1   $t3, $31
/* 6CBC */ lw     $a0, 0x38($sp)
/* 6CC0 */ sw     $t9, 0x10($sp)
/* 6CC4 */ andi   $t3, $t3, 0x78
/* 6CC8 */ beqz   $t3, .L6D18
/* 6CCC */ addiu  $a1, $a1, %lo(bss_B98)
/* 6CD0 */ lui    $at, 0x4F00
/* 6CD4 */ mtc1   $at, $f16
/* 6CD8 */ addiu  $t3, $zero, 0x1
/* 6CDC */ sub.s  $f16, $f0, $f16
/* 6CE0 */ ctc1   $t3, $31
/* 6CE4 */ nop
/* 6CE8 */ cvt.w.s $f16, $f16
/* 6CEC */ cfc1   $t3, $31
/* 6CF0 */ nop
/* 6CF4 */ andi   $t3, $t3, 0x78
/* 6CF8 */ bnez   $t3, .L6D10
/* 6CFC */ nop
/* 6D00 */ mfc1   $t3, $f16
/* 6D04 */ lui    $at, 0x8000
/* 6D08 */ b      .L6D28
/* 6D0C */ or     $t3, $t3, $at
.L6D10:
/* 6D10 */ b      .L6D28
/* 6D14 */ addiu  $t3, $zero, -0x1
.L6D18:
/* 6D18 */ mfc1   $t3, $f16
/* 6D1C */ nop
/* 6D20 */ bltz   $t3, .L6D10
/* 6D24 */ nop
.L6D28:
/* 6D28 */ lw     $t9, GOT_texDrawRects($gp)
/* 6D2C */ ctc1   $t2, $31
/* 6D30 */ sw     $t3, 0x1C($sp)
/* 6D34 */ jalr   $t9
/* 6D38 */ nop
/* 6D3C */ lw     $gp, 0x30($sp)
/* 6D40 */ addiu  $a1, $zero, 0xC
/* 6D44 */ lw     $s1, GOT_bss($gp)
/* 6D48 */ lw     $t9, GOT_bzero($gp)
/* 6D4C */ addiu  $s1, $s1, %lo(bss_C60)
/* 6D50 */ jalr   $t9
/* 6D54 */ or     $a0, $s1, $zero
/* 6D58 */ lw     $t4, 0x0($s0)
/* 6D5C */ addiu  $t5, $zero, 0xFF
/* 6D60 */ addiu  $t6, $zero, 0xFF
/* 6D64 */ addiu  $t7, $zero, 0xFF
/* 6D68 */ sw     $zero, 0xC($s1)
/* 6D6C */ sw     $t7, 0x18($sp)
/* 6D70 */ sw     $t6, 0x14($sp)
/* 6D74 */ sw     $t5, 0x10($sp)
/* 6D78 */ cfc1   $t8, $31
/* 6D7C */ addiu  $t9, $zero, 0x1
/* 6D80 */ sw     $t4, 0x0($s1)
/* 6D84 */ ctc1   $t9, $31
/* 6D88 */ lwc1   $f4, 0x8($s0)
/* 6D8C */ lw     $gp, 0x30($sp)
/* 6D90 */ lw     $a0, 0x38($sp)
/* 6D94 */ cvt.w.s $f10, $f4
/* 6D98 */ or     $a1, $s1, $zero
/* 6D9C */ addiu  $a2, $zero, 0x24
/* 6DA0 */ addiu  $a3, $zero, 0xAF
/* 6DA4 */ cfc1   $t9, $31
/* 6DA8 */ lui    $at, 0x4F00
/* 6DAC */ andi   $t9, $t9, 0x78
/* 6DB0 */ beql   $t9, $zero, .L6E00
/* 6DB4 */ mfc1   $t9, $f10
/* 6DB8 */ mtc1   $at, $f10
/* 6DBC */ addiu  $t9, $zero, 0x1
/* 6DC0 */ sub.s  $f10, $f4, $f10
/* 6DC4 */ ctc1   $t9, $31
/* 6DC8 */ nop
/* 6DCC */ cvt.w.s $f10, $f10
/* 6DD0 */ cfc1   $t9, $31
/* 6DD4 */ nop
/* 6DD8 */ andi   $t9, $t9, 0x78
/* 6DDC */ bnez   $t9, .L6DF4
/* 6DE0 */ nop
/* 6DE4 */ mfc1   $t9, $f10
/* 6DE8 */ lui    $at, 0x8000
/* 6DEC */ b      .L6E0C
/* 6DF0 */ or     $t9, $t9, $at
.L6DF4:
/* 6DF4 */ b      .L6E0C
/* 6DF8 */ addiu  $t9, $zero, -0x1
/* 6DFC */ mfc1   $t9, $f10
.L6E00:
/* 6E00 */ nop
/* 6E04 */ bltz   $t9, .L6DF4
/* 6E08 */ nop
.L6E0C:
/* 6E0C */ sw     $t9, 0x1C($sp)
/* 6E10 */ lw     $t9, GOT_texDrawRects($gp)
/* 6E14 */ ctc1   $t8, $31
/* 6E18 */ jalr   $t9
/* 6E1C */ nop
/* 6E20 */ addiu  $t0, $zero, 0xFF
/* 6E24 */ addiu  $t1, $zero, 0xFF
/* 6E28 */ addiu  $t2, $zero, 0xFF
/* 6E2C */ sw     $t2, 0x18($sp)
/* 6E30 */ sw     $t1, 0x14($sp)
/* 6E34 */ sw     $t0, 0x10($sp)
/* 6E38 */ cfc1   $t3, $31
/* 6E3C */ addiu  $t4, $zero, 0x1
/* 6E40 */ ctc1   $t4, $31
/* 6E44 */ lwc1   $f18, 0x8($s0)
/* 6E48 */ lw     $gp, 0x30($sp)
/* 6E4C */ lw     $a0, 0x38($sp)
/* 6E50 */ cvt.w.s $f6, $f18
/* 6E54 */ lw     $a1, GOT_bss($gp)
/* 6E58 */ addiu  $a2, $zero, 0x14
/* 6E5C */ addiu  $a3, $zero, 0xAF
/* 6E60 */ cfc1   $t4, $31
/* 6E64 */ lui    $at, 0x4F00
/* 6E68 */ addiu  $a1, $a1, %lo(bss_970)
/* 6E6C */ andi   $t4, $t4, 0x78
/* 6E70 */ beql   $t4, $zero, .L6EC0
/* 6E74 */ mfc1   $t4, $f6
/* 6E78 */ mtc1   $at, $f6
/* 6E7C */ addiu  $t4, $zero, 0x1
/* 6E80 */ sub.s  $f6, $f18, $f6
/* 6E84 */ ctc1   $t4, $31
/* 6E88 */ nop
/* 6E8C */ cvt.w.s $f6, $f6
/* 6E90 */ cfc1   $t4, $31
/* 6E94 */ nop
/* 6E98 */ andi   $t4, $t4, 0x78
/* 6E9C */ bnez   $t4, .L6EB4
/* 6EA0 */ nop
/* 6EA4 */ mfc1   $t4, $f6
/* 6EA8 */ lui    $at, 0x8000
/* 6EAC */ b      .L6ECC
/* 6EB0 */ or     $t4, $t4, $at
.L6EB4:
/* 6EB4 */ b      .L6ECC
/* 6EB8 */ addiu  $t4, $zero, -0x1
/* 6EBC */ mfc1   $t4, $f6
.L6EC0:
/* 6EC0 */ nop
/* 6EC4 */ bltz   $t4, .L6EB4
/* 6EC8 */ nop
.L6ECC:
/* 6ECC */ lw     $t9, GOT_texDrawRects($gp)
/* 6ED0 */ ctc1   $t3, $31
/* 6ED4 */ sw     $t4, 0x1C($sp)
/* 6ED8 */ jalr   $t9
/* 6EDC */ nop
/* 6EE0 */ addiu  $t5, $zero, 0xFF
/* 6EE4 */ addiu  $t6, $zero, 0xFF
/* 6EE8 */ addiu  $t7, $zero, 0xFF
/* 6EEC */ sw     $t7, 0x18($sp)
/* 6EF0 */ sw     $t6, 0x14($sp)
/* 6EF4 */ sw     $t5, 0x10($sp)
/* 6EF8 */ cfc1   $t8, $31
/* 6EFC */ addiu  $t9, $zero, 0x1
/* 6F00 */ ctc1   $t9, $31
/* 6F04 */ lwc1   $f8, 0x8($s0)
/* 6F08 */ lw     $gp, 0x30($sp)
/* 6F0C */ lw     $a0, 0x38($sp)
/* 6F10 */ cvt.w.s $f16, $f8
/* 6F14 */ lw     $a1, GOT_bss($gp)
/* 6F18 */ addiu  $a2, $zero, 0x44
/* 6F1C */ addiu  $a3, $zero, 0xAF
/* 6F20 */ cfc1   $t9, $31
/* 6F24 */ lui    $at, 0x4F00
/* 6F28 */ addiu  $a1, $a1, %lo(bss_988)
/* 6F2C */ andi   $t9, $t9, 0x78
/* 6F30 */ beql   $t9, $zero, .L6F80
/* 6F34 */ mfc1   $t9, $f16
/* 6F38 */ mtc1   $at, $f16
/* 6F3C */ addiu  $t9, $zero, 0x1
/* 6F40 */ sub.s  $f16, $f8, $f16
/* 6F44 */ ctc1   $t9, $31
/* 6F48 */ nop
/* 6F4C */ cvt.w.s $f16, $f16
/* 6F50 */ cfc1   $t9, $31
/* 6F54 */ nop
/* 6F58 */ andi   $t9, $t9, 0x78
/* 6F5C */ bnez   $t9, .L6F74
/* 6F60 */ nop
/* 6F64 */ mfc1   $t9, $f16
/* 6F68 */ lui    $at, 0x8000
/* 6F6C */ b      .L6F8C
/* 6F70 */ or     $t9, $t9, $at
.L6F74:
/* 6F74 */ b      .L6F8C
/* 6F78 */ addiu  $t9, $zero, -0x1
/* 6F7C */ mfc1   $t9, $f16
.L6F80:
/* 6F80 */ nop
/* 6F84 */ bltz   $t9, .L6F74
/* 6F88 */ nop
.L6F8C:
/* 6F8C */ sw     $t9, 0x1C($sp)
/* 6F90 */ lw     $t9, GOT_texDrawRects($gp)
/* 6F94 */ ctc1   $t8, $31
/* 6F98 */ jalr   $t9
/* 6F9C */ nop
/* 6FA0 */ lh     $t0, 0xC($s0)
/* 6FA4 */ lw     $gp, 0x30($sp)
/* 6FA8 */ addiu  $t5, $zero, 0xFF
/* 6FAC */ slti   $at, $t0, 0x2
/* 6FB0 */ bnez   $at, .L708C
/* 6FB4 */ addiu  $t6, $zero, 0xFF
/* 6FB8 */ lw     $t1, GOT_bss($gp)
/* 6FBC */ addiu  $t7, $zero, 0xFF
/* 6FC0 */ cfc1   $t8, $31
/* 6FC4 */ lw     $t1, %lo(bss_6B0)($t1)
/* 6FC8 */ addiu  $t9, $zero, 0x1
/* 6FCC */ ctc1   $t9, $31
/* 6FD0 */ sw     $t1, 0x0($s1)
/* 6FD4 */ lh     $t2, 0xC($s0)
/* 6FD8 */ sw     $t7, 0x18($sp)
/* 6FDC */ sw     $t6, 0x14($sp)
/* 6FE0 */ addiu  $t3, $t2, -0x2
/* 6FE4 */ sll    $t4, $t3, 8
/* 6FE8 */ sw     $t4, 0x4($s1)
/* 6FEC */ sw     $t5, 0x10($sp)
/* 6FF0 */ lwc1   $f4, 0x8($s0)
/* 6FF4 */ lw     $a0, 0x38($sp)
/* 6FF8 */ or     $a1, $s1, $zero
/* 6FFC */ cvt.w.s $f10, $f4
/* 7000 */ addiu  $a2, $zero, 0x34
/* 7004 */ addiu  $a3, $zero, 0xBF
/* 7008 */ lui    $at, 0x4F00
/* 700C */ cfc1   $t9, $31
/* 7010 */ nop
/* 7014 */ andi   $t9, $t9, 0x78
/* 7018 */ beql   $t9, $zero, .L7068
/* 701C */ mfc1   $t9, $f10
/* 7020 */ mtc1   $at, $f10
/* 7024 */ addiu  $t9, $zero, 0x1
/* 7028 */ sub.s  $f10, $f4, $f10
/* 702C */ ctc1   $t9, $31
/* 7030 */ nop
/* 7034 */ cvt.w.s $f10, $f10
/* 7038 */ cfc1   $t9, $31
/* 703C */ nop
/* 7040 */ andi   $t9, $t9, 0x78
/* 7044 */ bnez   $t9, .L705C
/* 7048 */ nop
/* 704C */ mfc1   $t9, $f10
/* 7050 */ lui    $at, 0x8000
/* 7054 */ b      .L7074
/* 7058 */ or     $t9, $t9, $at
.L705C:
/* 705C */ b      .L7074
/* 7060 */ addiu  $t9, $zero, -0x1
/* 7064 */ mfc1   $t9, $f10
.L7068:
/* 7068 */ nop
/* 706C */ bltz   $t9, .L705C
/* 7070 */ nop
.L7074:
/* 7074 */ sw     $t9, 0x1C($sp)
/* 7078 */ lw     $t9, GOT_texDrawRects($gp)
/* 707C */ ctc1   $t8, $31
/* 7080 */ jalr   $t9
/* 7084 */ nop
/* 7088 */ lw     $gp, 0x30($sp)
.L708C:
/* 708C */ lw     $ra, 0x34($sp)
.L7090:
/* 7090 */ lw     $s0, 0x28($sp)
/* 7094 */ lw     $s1, 0x2C($sp)
/* 7098 */ jr     $ra
/* 709C */ addiu  $sp, $sp, 0x38

# sets a byte that nothing in the DLL reads; the food bag sets it to 0 and back to 1 around its check
# export 11
glabel hudSetFlag88
/* 70A0 */ lui    $gp, 0x0
/* 70A4 */ ori    $gp, $gp, 0x0
/* 70A8 */ nop
/* 70AC */ sw     $a0, 0x0($sp)
/* 70B0 */ andi   $t6, $a0, 0xFF
/* 70B4 */ or     $a0, $t6, $zero
/* 70B8 */ lw     $at, GOT_data($gp)
/* 70BC */ sb     $a0, %lo(data_88)($at)
/* 70C0 */ jr     $ra
/* 70C4 */ nop

# Makes a bar with a lowest and highest value and two textures.
# export 20
glabel hudBarCreate
/* 70C8 */ lui    $gp, 0x0
/* 70CC */ ori    $gp, $gp, 0x0
/* 70D0 */ nop
/* 70D4 */ addiu  $sp, $sp, -0x20
/* 70D8 */ sw     $ra, 0x1C($sp)
/* 70DC */ sw     $gp, 0x18($sp)
/* 70E0 */ sw     $s0, 0x14($sp)
/* 70E4 */ sw     $a0, 0x20($sp)
/* 70E8 */ sw     $a1, 0x24($sp)
/* 70EC */ sw     $a2, 0x28($sp)
/* 70F0 */ sw     $a3, 0x2C($sp)
/* 70F4 */ lw     $t9, GOT_mmAlloc($gp)
/* 70F8 */ addiu  $a0, $zero, 0x50
/* 70FC */ addiu  $a1, $zero, 0x19
/* 7100 */ jalr   $t9
/* 7104 */ or     $a2, $zero, $zero
/* 7108 */ lw     $gp, 0x18($sp)
/* 710C */ or     $s0, $v0, $zero
/* 7110 */ or     $a0, $v0, $zero
/* 7114 */ lw     $t9, GOT_bzero($gp)
/* 7118 */ addiu  $a1, $zero, 0x50
/* 711C */ jalr   $t9
/* 7120 */ nop
/* 7124 */ lw     $t6, 0x20($sp)
/* 7128 */ lw     $gp, 0x18($sp)
/* 712C */ sw     $t6, 0x0($s0)
/* 7130 */ lw     $t7, 0x24($sp)
/* 7134 */ sw     $t7, 0x4($s0)
/* 7138 */ lw     $t9, GOT_texLoad($gp)
/* 713C */ lw     $a0, 0x28($sp)
/* 7140 */ jalr   $t9
/* 7144 */ nop
/* 7148 */ lw     $gp, 0x18($sp)
/* 714C */ addiu  $v1, $s0, 0x18
/* 7150 */ sw     $v0, 0x0($v1)
/* 7154 */ sw     $zero, 0x4($v1)
/* 7158 */ sh     $zero, 0x8($v1)
/* 715C */ sh     $zero, 0xA($v1)
/* 7160 */ sw     $zero, 0x24($s0)
/* 7164 */ lw     $t9, GOT_texLoad($gp)
/* 7168 */ lw     $a0, 0x2C($sp)
/* 716C */ jalr   $t9
/* 7170 */ nop
/* 7174 */ lw     $a1, 0x30($sp)
/* 7178 */ lw     $gp, 0x18($sp)
/* 717C */ addiu  $v1, $s0, 0x30
/* 7180 */ sw     $v0, 0x0($v1)
/* 7184 */ sw     $zero, 0x4($v1)
/* 7188 */ sh     $zero, 0x8($v1)
/* 718C */ sh     $zero, 0xA($v1)
/* 7190 */ lw     $a0, 0x18($s0)
/* 7194 */ sw     $zero, 0x3C($s0)
/* 7198 */ lbu    $t8, 0x0($a0)
/* 719C */ sw     $t8, 0x8($s0)
/* 71A0 */ lbu    $t9, 0x1($a0)
/* 71A4 */ bnez   $a1, .L71B0
/* 71A8 */ sw     $t9, 0xC($s0)
/* 71AC */ addiu  $a1, $zero, 0x1
.L71B0:
/* 71B0 */ lw     $at, GOT_bss($gp)
/* 71B4 */ sw     $a1, 0x48($s0)
/* 71B8 */ sw     $s0, %lo(bss_90)($at)
/* 71BC */ lw     $t0, 0x8($s0)
/* 71C0 */ lw     $t1, 0x48($s0)
/* 71C4 */ sb     $zero, 0x14($s0)
/* 71C8 */ lui    $at, 0x4F80
/* 71CC */ multu  $t0, $t1
/* 71D0 */ mflo   $t3
/* 71D4 */ mtc1   $t3, $f4
/* 71D8 */ sw     $t3, 0x8($s0)
/* 71DC */ bgez   $t3, .L71F0
/* 71E0 */ cvt.s.w $f6, $f4
/* 71E4 */ mtc1   $at, $f8
/* 71E8 */ nop
/* 71EC */ add.s  $f6, $f6, $f8
.L71F0:
/* 71F0 */ swc1   $f6, 0x10($s0)
/* 71F4 */ lw     $ra, 0x1C($sp)
/* 71F8 */ lw     $s0, 0x14($sp)
/* 71FC */ addiu  $sp, $sp, 0x20
/* 7200 */ jr     $ra
/* 7204 */ nop

# Sets how full the bar is.
# export 21
glabel hudBarSetValue
/* 7208 */ lui    $gp, 0x0
/* 720C */ ori    $gp, $gp, 0x0
/* 7210 */ nop
/* 7214 */ lw     $v0, GOT_bss($gp)
/* 7218 */ lui    $at, 0x4F80
/* 721C */ lw     $v0, %lo(bss_90)($v0)
/* 7220 */ lw     $v1, 0x0($v0)
/* 7224 */ lw     $t7, 0x4($v0)
/* 7228 */ lw     $t9, 0x8($v0)
/* 722C */ subu   $t6, $a0, $v1
/* 7230 */ subu   $t8, $t7, $v1
/* 7234 */ mtc1   $t8, $f8
/* 7238 */ mtc1   $t6, $f4
/* 723C */ mtc1   $t9, $f16
/* 7240 */ cvt.s.w $f10, $f8
/* 7244 */ cvt.s.w $f6, $f4
/* 7248 */ cvt.s.w $f18, $f16
/* 724C */ bgez   $t9, .L7260
/* 7250 */ div.s  $f0, $f6, $f10
/* 7254 */ mtc1   $at, $f4
/* 7258 */ nop
/* 725C */ add.s  $f18, $f18, $f4
.L7260:
/* 7260 */ mul.s  $f8, $f18, $f0
/* 7264 */ lui    $at, 0x4F80
/* 7268 */ trunc.w.s $f6, $f8
/* 726C */ mfc1   $a1, $f6
/* 7270 */ nop
/* 7274 */ mtc1   $a1, $f10
/* 7278 */ bgez   $a1, .L728C
/* 727C */ cvt.s.w $f16, $f10
/* 7280 */ mtc1   $at, $f4
/* 7284 */ nop
/* 7288 */ add.s  $f16, $f16, $f4
.L728C:
/* 728C */ swc1   $f16, 0x10($v0)
/* 7290 */ jr     $ra
/* 7294 */ nop

# Draws the bar and fades it.
glabel hudBarDraw
/* 7298 */ lui    $gp, 0x0
/* 729C */ ori    $gp, $gp, 0x0
/* 72A0 */ nop
/* 72A4 */ addiu  $sp, $sp, -0x48
/* 72A8 */ sw     $ra, 0x3C($sp)
/* 72AC */ sw     $gp, 0x38($sp)
/* 72B0 */ sw     $a0, 0x48($sp)
/* 72B4 */ lw     $v0, GOT_bss($gp)
/* 72B8 */ lw     $v0, %lo(bss_90)($v0)
/* 72BC */ beql   $v0, $zero, .L7544
/* 72C0 */ lw     $ra, 0x3C($sp)
/* 72C4 */ lw     $t6, 0x4C($v0)
/* 72C8 */ addiu  $a1, $v0, 0x18
/* 72CC */ addiu  $t9, $zero, 0xA0
/* 72D0 */ srl    $t7, $t6, 31
/* 72D4 */ beqz   $t7, .L731C
/* 72D8 */ nop
/* 72DC */ lw     $a0, GOT_D_8008C950($gp)
/* 72E0 */ lbu    $v1, 0x14($v0)
/* 72E4 */ lbu    $a0, 0x0($a0)
/* 72E8 */ slt    $at, $a0, $v1
/* 72EC */ bnez   $at, .L7314
/* 72F0 */ subu   $t1, $v1, $a0
/* 72F4 */ lbu    $t8, 0x4C($v0)
/* 72F8 */ andi   $t9, $t8, 0xFF7F
/* 72FC */ sb     $t9, 0x4C($v0)
/* 7300 */ lw     $t9, GOT_hudBarFree($gp)
/* 7304 */ jalr   $t9
/* 7308 */ nop
/* 730C */ b      .L7540
/* 7310 */ lw     $gp, 0x38($sp)
.L7314:
/* 7314 */ b      .L7370
/* 7318 */ sb     $t1, 0x14($v0)
.L731C:
/* 731C */ lw     $a0, GOT_D_8008C950($gp)
/* 7320 */ lbu    $v1, 0x14($v0)
/* 7324 */ addiu  $t3, $zero, 0xFF
/* 7328 */ lbu    $a0, 0x0($a0)
/* 732C */ sll    $t2, $a0, 1
/* 7330 */ subu   $t4, $t3, $t2
/* 7334 */ slt    $at, $v1, $t4
/* 7338 */ beqz   $at, .L7348
/* 733C */ addu   $t5, $v1, $t2
/* 7340 */ b      .L7370
/* 7344 */ sb     $t5, 0x14($v0)
.L7348:
/* 7348 */ mtc1   $zero, $f4
/* 734C */ lwc1   $f6, 0x10($v0)
/* 7350 */ addiu  $t6, $zero, 0xFF
/* 7354 */ c.eq.s $f4, $f6
/* 7358 */ nop
/* 735C */ bc1fl  .L7370
/* 7360 */ sb     $t6, 0x14($v0)
/* 7364 */ b      .L7370
/* 7368 */ sb     $zero, 0x14($v0)
/* 736C */ sb     $t6, 0x14($v0)
.L7370:
/* 7370 */ lw     $t7, 0x8($v0)
/* 7374 */ lui    $at, 0x3F80
/* 7378 */ mtc1   $at, $f2
/* 737C */ srl    $t8, $t7, 1
/* 7380 */ subu   $t1, $t9, $t8
/* 7384 */ mtc1   $t1, $f8
/* 7388 */ lw     $a0, 0x48($sp)
/* 738C */ bgez   $t1, .L73A4
/* 7390 */ cvt.s.w $f8, $f8
/* 7394 */ lui    $at, 0x4F80
/* 7398 */ mtc1   $at, $f10
/* 739C */ nop
/* 73A0 */ add.s  $f8, $f8, $f10
.L73A4:
/* 73A4 */ lw     $t0, 0xC($v0)
/* 73A8 */ addiu  $t2, $zero, 0xE6
/* 73AC */ mfc1   $a2, $f8
/* 73B0 */ subu   $t3, $t2, $t0
/* 73B4 */ mtc1   $t3, $f16
/* 73B8 */ mtc1   $t0, $f6
/* 73BC */ bgez   $t3, .L73D4
/* 73C0 */ cvt.s.w $f16, $f16
/* 73C4 */ lui    $at, 0x4F80
/* 73C8 */ mtc1   $at, $f18
/* 73CC */ nop
/* 73D0 */ add.s  $f16, $f16, $f18
.L73D4:
/* 73D4 */ lwc1   $f4, 0x10($v0)
/* 73D8 */ mfc1   $a3, $f16
/* 73DC */ cvt.s.w $f8, $f6
/* 73E0 */ bgez   $t0, .L73F8
/* 73E4 */ swc1   $f4, 0x10($sp)
/* 73E8 */ lui    $at, 0x4F80
/* 73EC */ mtc1   $at, $f10
/* 73F0 */ nop
/* 73F4 */ add.s  $f8, $f8, $f10
.L73F8:
/* 73F8 */ swc1   $f8, 0x14($sp)
/* 73FC */ sw     $zero, 0x18($sp)
/* 7400 */ sw     $zero, 0x1C($sp)
/* 7404 */ swc1   $f2, 0x20($sp)
/* 7408 */ swc1   $f2, 0x24($sp)
/* 740C */ lbu    $t4, 0x14($v0)
/* 7410 */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 7414 */ addiu  $at, $zero, -0x100
/* 7418 */ addiu  $t6, $zero, 0x4002
/* 741C */ or     $t5, $t4, $at
/* 7420 */ sw     $t5, 0x28($sp)
/* 7424 */ sw     $t6, 0x2C($sp)
/* 7428 */ jalr   $t9
/* 742C */ sw     $v0, 0x44($sp)
/* 7430 */ lw     $v0, 0x44($sp)
/* 7434 */ addiu  $t9, $zero, 0xA0
/* 7438 */ lui    $at, 0x3F80
/* 743C */ lw     $v1, 0x8($v0)
/* 7440 */ mtc1   $at, $f2
/* 7444 */ lw     $gp, 0x38($sp)
/* 7448 */ srl    $t7, $v1, 1
/* 744C */ subu   $t8, $t9, $t7
/* 7450 */ mtc1   $t8, $f16
/* 7454 */ lw     $a0, 0x48($sp)
/* 7458 */ addiu  $a1, $v0, 0x30
/* 745C */ lwc1   $f0, 0x10($v0)
/* 7460 */ bgez   $t8, .L7478
/* 7464 */ cvt.s.w $f18, $f16
/* 7468 */ lui    $at, 0x4F80
/* 746C */ mtc1   $at, $f4
/* 7470 */ nop
/* 7474 */ add.s  $f18, $f18, $f4
.L7478:
/* 7478 */ lw     $t0, 0xC($v0)
/* 747C */ add.s  $f6, $f18, $f0
/* 7480 */ addiu  $t1, $zero, 0xE6
/* 7484 */ subu   $t2, $t1, $t0
/* 7488 */ mtc1   $t2, $f10
/* 748C */ mfc1   $a2, $f6
/* 7490 */ bgez   $t2, .L74A8
/* 7494 */ cvt.s.w $f10, $f10
/* 7498 */ lui    $at, 0x4F80
/* 749C */ mtc1   $at, $f8
/* 74A0 */ nop
/* 74A4 */ add.s  $f10, $f10, $f8
.L74A8:
/* 74A8 */ mtc1   $v1, $f16
/* 74AC */ mfc1   $a3, $f10
/* 74B0 */ bgez   $v1, .L74C8
/* 74B4 */ cvt.s.w $f4, $f16
/* 74B8 */ lui    $at, 0x4F80
/* 74BC */ mtc1   $at, $f18
/* 74C0 */ nop
/* 74C4 */ add.s  $f4, $f4, $f18
.L74C8:
/* 74C8 */ sub.s  $f6, $f4, $f0
/* 74CC */ mtc1   $t0, $f10
/* 74D0 */ lui    $at, 0x4F80
/* 74D4 */ swc1   $f6, 0x10($sp)
/* 74D8 */ bgez   $t0, .L74EC
/* 74DC */ cvt.s.w $f8, $f10
/* 74E0 */ mtc1   $at, $f16
/* 74E4 */ nop
/* 74E8 */ add.s  $f8, $f8, $f16
.L74EC:
/* 74EC */ lui    $at, 0x4200
/* 74F0 */ mtc1   $at, $f18
/* 74F4 */ swc1   $f8, 0x14($sp)
/* 74F8 */ sw     $zero, 0x1C($sp)
/* 74FC */ mul.s  $f4, $f0, $f18
/* 7500 */ swc1   $f2, 0x20($sp)
/* 7504 */ swc1   $f2, 0x24($sp)
/* 7508 */ addiu  $t9, $zero, 0x4002
/* 750C */ addiu  $at, $zero, -0x100
/* 7510 */ trunc.w.s $f6, $f4
/* 7514 */ mfc1   $t4, $f6
/* 7518 */ nop
/* 751C */ sw     $t4, 0x18($sp)
/* 7520 */ lbu    $t5, 0x14($v0)
/* 7524 */ sw     $t9, 0x2C($sp)
/* 7528 */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 752C */ or     $t6, $t5, $at
/* 7530 */ sw     $t6, 0x28($sp)
/* 7534 */ jalr   $t9
/* 7538 */ nop
/* 753C */ lw     $gp, 0x38($sp)
.L7540:
/* 7540 */ lw     $ra, 0x3C($sp)
.L7544:
/* 7544 */ addiu  $sp, $sp, 0x48
/* 7548 */ jr     $ra
/* 754C */ nop

# Frees the bar and its textures.
# export 22
glabel hudBarFree
/* 7550 */ lui    $gp, 0x0
/* 7554 */ ori    $gp, $gp, 0x0
/* 7558 */ nop
/* 755C */ addiu  $sp, $sp, -0x28
/* 7560 */ sw     $ra, 0x1C($sp)
/* 7564 */ sw     $gp, 0x18($sp)
/* 7568 */ lw     $v0, GOT_bss($gp)
/* 756C */ lw     $v0, %lo(bss_90)($v0)
/* 7570 */ sb     $zero, 0x14($v0)
/* 7574 */ lw     $t9, GOT_texFreeTexture($gp)
/* 7578 */ lw     $a0, 0x18($v0)
/* 757C */ sw     $v0, 0x24($sp)
/* 7580 */ jalr   $t9
/* 7584 */ nop
/* 7588 */ lw     $gp, 0x18($sp)
/* 758C */ lw     $v0, 0x24($sp)
/* 7590 */ lw     $t9, GOT_texFreeTexture($gp)
/* 7594 */ lw     $a0, 0x30($v0)
/* 7598 */ jalr   $t9
/* 759C */ nop
/* 75A0 */ lw     $gp, 0x18($sp)
/* 75A4 */ lw     $t9, GOT_mmFree($gp)
/* 75A8 */ lw     $a0, GOT_bss($gp)
/* 75AC */ jalr   $t9
/* 75B0 */ lw     $a0, %lo(bss_90)($a0)
/* 75B4 */ lw     $gp, 0x18($sp)
/* 75B8 */ lw     $ra, 0x1C($sp)
/* 75BC */ lw     $at, GOT_bss($gp)
/* 75C0 */ sw     $zero, %lo(bss_90)($at)
/* 75C4 */ jr     $ra
/* 75C8 */ addiu  $sp, $sp, 0x28

# Sets the flag that fades the bar out and frees it.
# export 23
glabel hudBarFadeOut
/* 75CC */ lui    $gp, 0x0
/* 75D0 */ ori    $gp, $gp, 0x0
/* 75D4 */ nop
/* 75D8 */ lw     $v0, GOT_bss($gp)
/* 75DC */ lw     $v0, %lo(bss_90)($v0)
/* 75E0 */ beqz   $v0, .L75F4
/* 75E4 */ nop
/* 75E8 */ lbu    $t7, 0x4C($v0)
/* 75EC */ ori    $t8, $t7, 0x80
/* 75F0 */ sb     $t8, 0x4C($v0)
.L75F4:
/* 75F4 */ jr     $ra
/* 75F8 */ nop
/* 75FC */ nop

dll_rodata
ro_0:
    .word 0x20202000
ro_4:
    .word 0x25640000
    .asciz "qInfoShow\n"
    .balign 4
    .asciz "qInfoShowTex\n"
    .balign 4
    .asciz " Width %i Length %i "
    .balign 4
    .asciz " Killing Bar "
    .balign 4
jtbl_4C:
    .gpword .L3130
    .gpword .L3130
    .gpword .L3130
    .gpword .L3130
    .gpword .L3130
    .gpword .L3130
    .gpword .L3118
    .gpword .L3100
    .gpword .L3110
ro_70:
    .word 0x3F51EB85  # 0.82f
ro_74:
    .word 0x4241851F  # 48.38f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x01000000
data_C:
    .word 0x00480000
data_10:
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0xFFFF0000
data_1C:
    .word 0x00000000
data_20:
    .word 0x003C0000
data_24:
    .word 0x00320000
data_28:
    .word 0x00140000
data_2C:
    .word 0x00A00000
data_30:
    .word 0x00000000
data_34:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_44:
    .word 0xFFFF0000
data_48:
    .word 0x00000000
data_4C:
    .word 0x00780000
data_50:
    .word 0x00500000
data_54:
    .word 0x00140000
data_58:
    .word 0x00A00000
data_5C:
    .word 0x00000000
data_60:
    .word 0x00000000
    .word 0xFFFF0000
data_68:
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0xFF000000
data_74:
    .word 0x00000000
data_78:
    .word 0x00000000
data_7C:
    .word 0x00000000
data_80:
    .word 0x00000000
data_84:
    .word 0x00000000
data_88:
    .word 0x01000000
data_8C:
    .word 0x002D0040
data_90:
    .word 0x01D705BD
    .word 0x05CE05FC
    .word 0x07770000
data_9C:
    .word 0x0578057A
data_A0:
    .word 0x057D057C
    .word 0x057B057E
    .word 0x05790000
data_AC:
    .word 0x057F057F
    .word 0x05810580
    .word 0x05820583
data_B8:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x0D051310
    .word 0x040A0C16
    .word 0x04160C20
    .word 0x0D161328
    .word 0x140A1C16
    .word 0x14161C20
    .word 0x0B00150A
    .word 0x02040C10
    .word 0x04170C28
    .word 0x0B20152C
    .word 0x14171C28
    .word 0x14041E10
    .word 0x080E1812
    .word 0x08121818
data_118:
    .word 0x00000000
data_11C:
    .word 0x00000000
data_120:
    .word 0x00000000
data_124:
    .word 0x00000000
data_128:
    .word 0x00C700B4
    .word 0x0245FFFF
    .word 0x0010FF01
    .word 0x0044FFFF
    .word 0x0175FFFF
    .word 0x0007FF01
    .word 0x0060FFFF
    .word 0x0176FFFF
    .word 0x0008FF01
    .word 0x0051FFFF
    .word 0x0180FFFF
    .word 0x0009FF01
    .word 0x0052FFFF
    .word 0x0181FFFF
    .word 0x0009FF01
    .word 0x0053FFFF
    .word 0x0182FFFF
    .word 0x0009FF01
    .word 0x00C8FFFF
    .word 0x0175FFFF
    .word 0x0011FF01
    .word 0x002B002A
    .word 0x0175FFFF
    .word 0x0013FF01
    .word 0x0170FFFF
    .word 0x01A3FFFF
    .word 0x000BFF01
    .word 0x017B0181
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x017E0182
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x017F0183
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x01800184
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x01630164
    .word 0x027AFFFF
    .word 0x00160202
    .word 0x01640165
    .word 0x0244FFFF
    .word 0x00170202
    .word 0x0165FFFF
    .word 0x02BFFFFF
    .word 0x00180202
    .word 0x00AA00F1
    .word 0x0471FFFF
    .word 0x002F0902
    .word 0x00F100FE
    .word 0x0560FFFF
    .word 0x00300902
    .word 0x00FEFFFF
    .word 0x0560FFFF
    .word 0x00310902
    .word 0x02B60088
    .word 0x0257FFFF
    .word 0xFFFFFF01
    .word 0x02B702C5
    .word 0x0257FFFF
    .word 0xFFFFFF01
    .word 0x03D5FFFF
    .word 0x04F7FFFF
    .word 0x0102FF01
    .word 0x03ED02C5
    .word 0x0175FFFF
    .word 0x001EFF01
    .word 0x02E8FFFF
    .word 0x0562FFFF
    .word 0xFFFFFF01
    .word 0x083AFFFF
    .word 0x0562FFFF
    .word 0xFFFFFF01
    .word 0x07BDFFFF
    .word 0x0562FFFF
    .word 0xFFFFFF01
    .word 0x07BFFFFF
    .word 0x0496FFFF
    .word 0xFFFFFF01
    .word 0x01EEFFFF
    .word 0x0258FFFF
    .word 0x001DFF01
    .word 0x0336FFFF
    .word 0x0568FFFF
    .word 0xFFFFFF01
    .word 0x0023FFFF
    .word 0x01A5FFFF
    .word 0x002AFF01
    .word 0x013DFFFF
    .word 0x046DFFFF
    .word 0x003DFF01
    .word 0x0611FFFF
    .word 0x0175FFFF
    .word 0x0007FF01
    .word 0x023BFFFF
    .word 0x0496FFFF
    .word 0x005BFF01
    .word 0x086AFFFF
    .word 0x040DFFFF
    .word 0x005EFF01
    .word 0x08FCFFFF
    .word 0x0175FFFF
    .word 0x0064FF01
    .word 0x03950088
    .word 0x0257FFFF
    .word 0x0103FF01
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_2E4:
    .word 0x0098FFFF
    .word 0x0175FFFF
    .word 0x000AFF01
    .word 0x0576FFFF
    .word 0x01A3FFFF
    .word 0x000BFF01
    .word 0x00C1FFFF
    .word 0x01A5FFFF
    .word 0x000CFF01
    .word 0x066CFFFF
    .word 0x0498FFFF
    .word 0x0057FF01
    .word 0x066DFFFF
    .word 0x0497FFFF
    .word 0x0056FF01
    .word 0x002B002A
    .word 0x0175FFFF
    .word 0x0013FF01
    .word 0x0170FFFF
    .word 0x01A3FFFF
    .word 0x000BFF01
    .word 0x017B0181
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x017E0182
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x017F0183
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x01800184
    .word 0x0479FFFF
    .word 0x000BFF01
    .word 0x01F101F2
    .word 0x0175FFFF
    .word 0x0019FF01
    .word 0x01F301F4
    .word 0x0175FFFF
    .word 0x0019FF01
    .word 0x08A008A2
    .word 0x0245FFFF
    .word 0x0010FF01
    .word 0x02410242
    .word 0x0175FFFF
    .word 0x0019FF01
    .word 0x02820283
    .word 0x0175FFFF
    .word 0x0019FF01
    .word 0x01600161
    .word 0x027AFFFF
    .word 0x00160302
    .word 0x01610162
    .word 0x0244FFFF
    .word 0x00170302
    .word 0x0162FFFF
    .word 0x02BFFFFF
    .word 0x00180302
    .word 0x00090024
    .word 0x0471FFFF
    .word 0x00320A02
    .word 0x002400A6
    .word 0x0560FFFF
    .word 0x00330A02
    .word 0x00A6FFFF
    .word 0x0560FFFF
    .word 0x00340A02
    .word 0x02D6FFFF
    .word 0x0175FFFF
    .word 0x001DFF01
    .word 0x01EEFFFF
    .word 0x0258FFFF
    .word 0x001DFF01
    .word 0x05D6FFFF
    .word 0x046DFFFF
    .word 0x003DFF01
    .word 0x081D081F
    .word 0x052BFFFF
    .word 0x0000FF01
    .word 0x081E0820
    .word 0x052AFFFF
    .word 0x0000FF01
    .word 0x02010202
    .word 0x03A8FFFF
    .word 0x001BFF01
    .word 0x02640243
    .word 0x03D6FFFF
    .word 0x001CFF01
    .word 0x086AFFFF
    .word 0x040DFFFF
    .word 0x0062FF01
    .word 0x0123022B
    .word 0x0562FFFF
    .word 0x0060FF01
    .word 0x022BFFFF
    .word 0x0563FFFF
    .word 0x0061FF01
    .word 0x083BFFFF
    .word 0x0180FFFF
    .word 0xFFFFFF01
    .word 0x083CFFFF
    .word 0x0180FFFF
    .word 0xFFFFFF01
    .word 0x086DFFFF
    .word 0x055EFFFF
    .word 0x005EFF01
    .word 0x086CFFFF
    .word 0x055FFFFF
    .word 0x005FFF01
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_4A0:
    .word 0x0385FFFF
    .word 0x02C7FFFF
    .word 0x001F0402
    .word 0x0386FFFF
    .word 0x02C8FFFF
    .word 0x00200402
    .word 0x0387FFFF
    .word 0x02EFFFFF
    .word 0x00210402
    .word 0x0383FFFF
    .word 0x0265FFFF
    .word 0x00390202
    .word 0x0384FFFF
    .word 0x0529FFFF
    .word 0x003A0202
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_4E8:
    .word 0x0385FFFF
    .word 0x02C7FFFF
    .word 0x001F0502
    .word 0x0386FFFF
    .word 0x02C8FFFF
    .word 0x00200502
    .word 0x0387FFFF
    .word 0x02EFFFFF
    .word 0x00210502
    .word 0x0383FFFF
    .word 0x0265FFFF
    .word 0x00390302
    .word 0x0384FFFF
    .word 0x0529FFFF
    .word 0x003A0302
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_530:
    .word 0x0166FFFF
    .word 0x026EFFFF
    .word 0x0022FF01
    .word 0x0167FFFF
    .word 0x026FFFFF
    .word 0x0023FF01
    .word 0x0256FFFF
    .word 0x0270FFFF
    .word 0x0024FF01
    .word 0x036EFFFF
    .word 0x0272FFFF
    .word 0x0025FF01
    .word 0x037FFFFF
    .word 0x02C6FFFF
    .word 0x0026FF01
    .word 0x0380FFFF
    .word 0x02C4FFFF
    .word 0x0027FF01
    .word 0x0381FFFF
    .word 0x02C5FFFF
    .word 0x0028FF01
    .word 0x0543FFFF
    .word 0x0270FFFF
    .word 0x0035FF01
    .word 0x0544FFFF
    .word 0x0270FFFF
    .word 0x0036FF01
    .word 0x0545FFFF
    .word 0x0270FFFF
    .word 0x0037FF01
    .word 0x0546FFFF
    .word 0x0270FFFF
    .word 0x0038FF01
    .word 0x01630164
    .word 0x027AFFFF
    .word 0x00160202
    .word 0x01640165
    .word 0x0244FFFF
    .word 0x00170202
    .word 0x0165FFFF
    .word 0x02BFFFFF
    .word 0x00180202
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_5E4:
    .word 0x0166FFFF
    .word 0x026EFFFF
    .word 0x0022FF01
    .word 0x0167FFFF
    .word 0x026FFFFF
    .word 0x0023FF01
    .word 0x0256FFFF
    .word 0x0270FFFF
    .word 0x0024FF01
    .word 0x036EFFFF
    .word 0x0272FFFF
    .word 0x0025FF01
    .word 0x037FFFFF
    .word 0x02C6FFFF
    .word 0x0026FF01
    .word 0x0380FFFF
    .word 0x02C4FFFF
    .word 0x0027FF01
    .word 0x0381FFFF
    .word 0x02C5FFFF
    .word 0x0028FF01
    .word 0x0543FFFF
    .word 0x0270FFFF
    .word 0x0035FF01
    .word 0x0544FFFF
    .word 0x0270FFFF
    .word 0x0036FF01
    .word 0x0545FFFF
    .word 0x0270FFFF
    .word 0x0037FF01
    .word 0x0546FFFF
    .word 0x0270FFFF
    .word 0x0038FF01
    .word 0x01600161
    .word 0x027AFFFF
    .word 0x00160302
    .word 0x01610162
    .word 0x0244FFFF
    .word 0x00170302
    .word 0x0162FFFF
    .word 0x02BFFFFF
    .word 0x00180302
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_698:
    .word 0x002DFFFF
    .word 0x0183FFFF
    .word 0x000DFF00
    .word 0x05CEFFFF
    .word 0x0468FFFF
    .word 0x003CFF00
    .word 0x0777FFFF
    .word 0x04F8FFFF
    .word 0x000FFF00
    .word 0x0040FFFF
    .word 0x0177FFFF
    .word 0x000EFF00
    .word 0x01D7FFFF
    .word 0x0265FFFF
    .word 0x0014FF00
    .word 0x0107FFFF
    .word 0x0183FFFF
    .word 0x000DFF00
    .word 0x03410348
    .word 0x0529FFFF
    .word 0x000DFF00
    .word 0x05BDFFFF
    .word 0x0466FFFF
    .word 0x003BFF00
    .word 0x05FCFFFF
    .word 0x0470FFFF
    .word 0x003EFF00
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_710:
    .word 0x00010000
    .word 0x01CD01CD
    .word 0x00000000
    .word 0x00200005
    .word 0x01D101D1
    .word 0x00060000
    .word 0x00020001
    .word 0x01CE01CE
    .word 0x00010000
    .word 0x00100004
    .word 0x01CF01CF
    .word 0x00020000
    .word 0x00040002
    .word 0x01D001D0
    .word 0x00030000
    .word 0x00080003
    .word 0x01D201D2
    .word 0x00040000
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_764:
    .word 0x00010000
    .word 0x01CD01CD
    .word 0x00000000
    .word 0x00200005
    .word 0x01D101D1
    .word 0x00060000
    .word 0x00020001
    .word 0x01CE01CE
    .word 0x00010000
    .word 0x00100004
    .word 0x01CF01CF
    .word 0x00020000
    .word 0x00040002
    .word 0x01D001D0
    .word 0x00030000
    .word 0x00080003
    .word 0x01D201D2
    .word 0x00040000
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_7B8:
    .word 0x0200FFFF
    .word 0x02C8FFFF
    .word 0x00200B02
    .word 0x022CFFFF
    .word 0x0561FFFF
    .word 0x00210B02
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_7DC:
    .word 0x0200FFFF
    .word 0x02C8FFFF
    .word 0x00200C02
    .word 0x022CFFFF
    .word 0x0561FFFF
    .word 0x00210C02
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_800:
    .word 0x00AA00F1
    .word 0x027AFFFF
    .word 0x002F0902
    .word 0x00F100FE
    .word 0x0244FFFF
    .word 0x00300902
    .word 0x00FEFFFF
    .word 0x02BFFFFF
    .word 0x00310902
    .word 0x012EFFFF
    .word 0x0270FFFF
    .word 0x000CFF01
    .word 0x0169FFFF
    .word 0x0270FFFF
    .word 0x002DFF01
    .word 0x01D0FFFF
    .word 0x0270FFFF
    .word 0x002EFF01
    .word 0x01D6FFFF
    .word 0x0270FFFF
    .word 0x002AFF01
    .word 0x01EDFFFF
    .word 0x0270FFFF
    .word 0x002BFF01
    .word 0x01FDFFFF
    .word 0x0270FFFF
    .word 0x002CFF01
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_878:
    .word 0x00090024
    .word 0x027AFFFF
    .word 0x00320A02
    .word 0x002400A6
    .word 0x0244FFFF
    .word 0x00330A02
    .word 0x00A6FFFF
    .word 0x02BFFFFF
    .word 0x00340A02
    .word 0x012EFFFF
    .word 0x0270FFFF
    .word 0x000CFF01
    .word 0x0169FFFF
    .word 0x0270FFFF
    .word 0x002DFF01
    .word 0x01D0FFFF
    .word 0x0270FFFF
    .word 0x002EFF01
    .word 0x01D6FFFF
    .word 0x0270FFFF
    .word 0x002AFF01
    .word 0x01EDFFFF
    .word 0x0270FFFF
    .word 0x002BFF01
    .word 0x01FDFFFF
    .word 0x0270FFFF
    .word 0x002CFF01
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
data_8F0:
    .word data_128
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_900:
    .word data_2E4
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_910:
    .word data_4A0
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_920:
    .word data_4E8
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_930:
    .word data_530
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_940:
    .word data_5E4
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_950:
    .word data_698
    .word 0x00000000
    .word 0x00080002
    .word 0x00000002
data_960:
    .word data_710
data_964:
    .word 0x00000000
    .word 0x00080009
    .word 0x00000004
data_970:
    .word data_764
data_974:
    .word 0x00000000
    .word 0x00080009
    .word 0x00000004
data_980:
    .word data_7B8
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_990:
    .word data_7DC
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_9A0:
    .word data_800
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
data_9B0:
    .word data_878
    .word 0x00000000
    .word 0x00080001
    .word 0x00000001
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_9D0:
    .word 0x00000000
data_9D4:
    .word 0x00000000
data_9D8:
    .word 0x01BE01BF
    .word 0x01C001C2
    .word 0x01C301C4
    .word 0x01C501C6
    .word 0x03E203E3
    .word 0x03E403E5
    .word 0x042101C9
    .word 0x03EA03EB
    .word 0x01CB03E6
    .word 0x03E703F5
    .word 0x03F603F7
    .word 0x03F803F9
    .word 0x03FA03FB
    .word 0x03FC03FD
    .word 0x03FE0422
    .word 0x04230429
    .word 0x042A042B
    .word 0x042C0424
    .word 0x042D0431
    .word 0x01D4042F
    .word 0x04320430
    .word 0x0433042E
    .word 0x04350436
data_A34:
    .word 0x0438043A
    .word 0x043B043D
    .word 0x043E0434
    .word 0x04370267
    .word 0x02680476
    .word 0x04770478
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x8
bss_10: .space 0x28
bss_38: .space 0x14
bss_4C: .space 0x14
bss_60: .space 0x4
bss_64: .space 0x24
bss_88: .space 0x1
bss_89: .space 0x1
bss_8A: .space 0x1
bss_8B: .space 0x1
bss_8C: .space 0x4
bss_90: .space 0x8
bss_98: .space 0x100
bss_198: .space 0x100
bss_298: .space 0x80
bss_318: .space 0x100
bss_418: .space 0x80
bss_498: .space 0x40
bss_4D8: .space 0x40
bss_518: .space 0x40
bss_558: .space 0x40
bss_598: .space 0x4
bss_59C: .space 0x4
bss_5A0: .space 0x4
bss_5A4: .space 0x4
bss_5A8: .space 0x4
bss_5AC: .space 0x4
bss_5B0: .space 0x4
bss_5B4: .space 0x4
bss_5B8: .space 0x4
bss_5BC: .space 0x4
bss_5C0: .space 0x8
bss_5C8: .space 0xC
bss_5D4: .space 0x4
bss_5D8: .space 0x4
bss_5DC: .space 0x4
bss_5E0: .space 0x4
bss_5E4: .space 0xCC
bss_6B0: .space 0x8
bss_6B8: .space 0x18
bss_6D0: .space 0x18
bss_6E8: .space 0x288
bss_970: .space 0x18
bss_988: .space 0x18
bss_9A0: .space 0x18
bss_9B8: .space 0x18
bss_9D0: .space 0x18
bss_9E8: .space 0x18
bss_A00: .space 0x18
bss_A18: .space 0x18
bss_A30: .space 0x30
bss_A60: .space 0x30
bss_A90: .space 0x108
bss_B98: .space 0x90
bss_C28: .space 0x2
bss_C2A: .space 0x2
bss_C2C: .space 0x2
bss_C2E: .space 0x2
bss_C30: .space 0x4
bss_C34: .space 0x4
bss_C38: .space 0x2
bss_C3A: .space 0x2
bss_C3C: .space 0x1
bss_C3D: .space 0x1
bss_C3E: .space 0x2
bss_C40: .space 0x4
bss_C44: .space 0x4
bss_C48: .space 0x4
bss_C4C: .space 0x4
bss_C50: .space 0x4
bss_C54: .space 0x4
bss_C58: .space 0x8
bss_C60: .space 0x18
bss_C78: .space 0x2
bss_C7A: .space 0x2
bss_C7C: .space 0x2
bss_C7E: .space 0x2
bss_C80: .space 0x8
bss_C88: .space 0x18
