# DLL 16 (id 0x10): partfx_old (three small exports and a table of 0x1140 bytes; the slot before partfx)
# text 0x60, rodata 0x0, data 0x1140, bss 0x0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   partfx_old_ctor
dll_dtor   partfx_old_dtor
dll_export partfxOldEmptyExport0  # 0
dll_export partfxOldEmptyExport1  # 1
dll_export partfxOldSetUnusedByte  # 2
dll_header_end

dll_got
dll_gp_relocs
    .word partfxOldSetUnusedByte
dll_data_relocs
    .word data_C30
    .word data_C34
    .word data_C40
    .word data_C44
    .word data_C50
    .word data_C54
    .word data_C60
    .word data_C64
    .word data_C70
    .word data_C74
    .word data_C80
    .word data_C84
    .word data_C90
    .word data_C94
    .word data_CA0
    .word data_CA4
    .word data_CB0
    .word data_CB4
    .word data_CC0
    .word data_CC4
    .word data_CD0
    .word data_CD4
    .word data_CE0
    .word data_CE4
    .word data_CF0
    .word data_CF4
    .word data_D00
    .word data_D04
    .word data_D10
    .word data_D14
    .word data_D20
    .word data_D24
    .word data_D30
    .word data_D34
    .word data_D40
    .word data_D44
    .word data_D50
    .word data_D54
    .word data_D60
    .word data_D64
    .word data_D70
    .word data_D74
    .word data_D80
    .word data_D84
    .word data_D90
    .word data_D94
    .word data_DA0
    .word data_DA4
    .word data_DB0
    .word data_DB4
    .word data_DC0
    .word data_DC4
    .word data_DD0
    .word data_DD4
    .word data_DE0
    .word data_DE4
    .word data_DF0
    .word data_DF4
    .word data_E00
    .word data_E04
    .word data_E10
    .word data_E14
    .word data_E20
    .word data_E24
    .word data_E30
    .word data_E34
    .word data_E40
    .word data_E44
    .word data_E50
    .word data_E54
    .word data_E60
    .word data_E64
    .word data_E70
    .word data_E74
    .word data_E80
    .word data_E84
    .word data_E90
    .word data_E94
    .word data_EA0
    .word data_EA4
    .word data_EB0
    .word data_EB4
    .word data_EC0
    .word data_EC4
    .word data_ED0
    .word data_ED4
    .word data_EE0
    .word data_EE4
    .word data_EF0
    .word data_EF4
    .word data_F00
    .word data_F04
    .word data_F10
    .word data_F14
    .word data_F20
    .word data_F24
    .word data_F30
    .word data_F34
    .word data_F40
    .word data_F44
    .word data_F50
    .word data_F54
    .word data_F60
    .word data_F64
dll_got_end

dll_text

glabel partfx_old_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel partfx_old_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# does nothing
# export 0
glabel partfxOldEmptyExport0
/* 0018 */ jr     $ra
/* 001C */ nop

# does nothing; the player's draw function still calls it
# export 1
glabel partfxOldEmptyExport1
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# stores a byte that nothing reads; called by Trigger and DIM_Boss
# export 2
glabel partfxOldSetUnusedByte
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ sw     $a0, 0x0($sp)
/* 003C */ andi   $t6, $a0, 0xFF
/* 0040 */ or     $a0, $t6, $zero
/* 0044 */ lw     $at, GOT_data($gp)
/* 0048 */ sb     $a0, %lo(data_1130)($at)
/* 004C */ jr     $ra
/* 0050 */ nop
/* 0054 */ nop
/* 0058 */ nop
/* 005C */ nop

dll_data
data_0:
    .word 0xFC121603
    .word 0xFFFFFFF8
    .word 0xFC121603
    .word 0xFFFFFFF8
data_10:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112008
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8104A50
    .word 0xEF182C00
    .word 0xC81049D8
data_90:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104340
    .word 0xEF182C00
    .word 0x00104340
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112008
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112038
    .word 0xEF182C00
    .word 0xC8104340
    .word 0xEF182C00
    .word 0xC8104340
    .word 0xEF182C00
    .word 0xC8104B50
    .word 0xEF182C00
    .word 0xC8104B50
data_110:
    .word 0xFC41FFFF
    .word 0xFFFFF638
    .word 0xFC41FFFF
    .word 0xFFFFF638
data_120:
    .word 0xEF180C00
    .word 0x03024000
    .word 0xEF180C00
    .word 0x00112008
    .word 0xEF180C00
    .word 0x00112230
    .word 0xEF180C00
    .word 0x00112038
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00104A50
    .word 0xEF180C00
    .word 0x001049D8
    .word 0xEF180C00
    .word 0xCB024000
    .word 0xEF180C00
    .word 0xC8112008
    .word 0xEF180C00
    .word 0xC8112230
    .word 0xEF180C00
    .word 0xC8112038
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC8104A50
    .word 0xEF180C00
    .word 0xC81049D8
data_1A0:
    .word 0xFC121803
    .word 0xFF0FFFFF
    .word 0xFC121803
    .word 0xFF0FFFFF
data_1B0:
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_230:
    .word 0xFC41C683
    .word 0xFF8FFFFF
    .word 0xFC41C683
    .word 0xFF8FFFFF
data_240:
    .word 0xEF080C00
    .word 0x0C184240
    .word 0xEF080C00
    .word 0x005461C8
    .word 0xEF080C00
    .word 0x00546A70
    .word 0xEF080C00
    .word 0x005469F8
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00504A50
    .word 0xEF080C00
    .word 0x005049D8
    .word 0xEF080C00
    .word 0x0C184240
    .word 0xEF080C00
    .word 0x005461C8
    .word 0xEF080C00
    .word 0x00546A70
    .word 0xEF080C00
    .word 0x005469F8
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00504A50
    .word 0xEF080C00
    .word 0x005049D8
data_2C0:
    .word 0xFC12160B
    .word 0xFFFFFFF8
    .word 0xFC12160B
    .word 0xFFFFFFF8
data_2D0:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_310:
    .word 0xFC45FFFF
    .word 0xFFFFF638
    .word 0xFC45FFFF
    .word 0xFFFFF638
data_320:
    .word 0xEF180C00
    .word 0x03024000
    .word 0xEF180C00
    .word 0x00112008
    .word 0xEF180C00
    .word 0x00112230
    .word 0xEF180C00
    .word 0x00112038
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00104A50
    .word 0xEF180C00
    .word 0x001049D8
data_360:
    .word 0xFC12166B
    .word 0xF0FFFE38
    .word 0xFC12166B
    .word 0xF0FFFE38
data_370:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_3B0:
    .word 0xFC35FFFF
    .word 0x4FFC7638
    .word 0xFC35FFFF
    .word 0x4FFC7638
data_3C0:
    .word 0xEF180C00
    .word 0x03024000
    .word 0xEF180C00
    .word 0x00112008
    .word 0xEF180C00
    .word 0x00112230
    .word 0xEF180C00
    .word 0x00112038
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00104A50
    .word 0xEF180C00
    .word 0x001049D8
data_400:
    .word 0xFC26A04D
    .word 0x11409249
    .word 0xFC26A004
    .word 0x1F0C93FF
data_410:
    .word 0xEF192C00
    .word 0x03024000
    .word 0xEF192C00
    .word 0x00112008
    .word 0xEF192C00
    .word 0x00112230
    .word 0xEF192C00
    .word 0x00112038
    .word 0xEF192C00
    .word 0x00104240
    .word 0xEF192C00
    .word 0x001041C8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0xCB024000
    .word 0xEF192C00
    .word 0xC8112008
    .word 0xEF192C00
    .word 0xC8112230
    .word 0xEF192C00
    .word 0xC8112038
    .word 0xEF192C00
    .word 0xC8104240
    .word 0xEF192C00
    .word 0xC81041C8
    .word 0xEF192C00
    .word 0xC8104A50
    .word 0xEF192C00
    .word 0xC81049D8
data_490:
    .word 0xFC22AA04
    .word 0x1F0C93FF
    .word 0xFC22AA04
    .word 0x1F0C93FF
data_4A0:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112008
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8104A50
    .word 0xEF182C00
    .word 0xC81049D8
data_520:
    .word 0xFC22AA04
    .word 0x1F1093FF
    .word 0xFC22AA04
    .word 0x1F1093FF
data_530:
    .word 0xFC25A804
    .word 0x1F0C93FF
    .word 0xFC25A804
    .word 0x1F0C93FF
data_540:
    .word 0xFC25A803
    .word 0x1F0C93FF
    .word 0xFC25A803
    .word 0x1F0C93FF
data_550:
    .word 0xFC119623
    .word 0xFF2FFFFF
    .word 0xFC1196AC
    .word 0xF0FFFE38
data_560:
    .word 0xFC367EA0
    .word 0x5F0EF3FF
    .word 0xFC367EA0
    .word 0x5F0EF3FF
data_570:
    .word 0xEF082C00
    .word 0x00504240
    .word 0xEF082C00
    .word 0x005041C8
    .word 0xEF082C00
    .word 0x00553078
    .word 0xEF082C00
    .word 0x005045D8
    .word 0xEF082C00
    .word 0x00504240
    .word 0xEF082C00
    .word 0x005041C8
    .word 0xEF082C00
    .word 0x00553078
    .word 0xEF082C00
    .word 0x005045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC81045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC81045F8
    .word 0xEF182C00
    .word 0xC81045D8
data_5F0:
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00553078
    .word 0xEF080C00
    .word 0x005045D8
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00553078
    .word 0xEF080C00
    .word 0x005045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC8113078
    .word 0xEF180C00
    .word 0xC81045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC81045F8
    .word 0xEF180C00
    .word 0xC81045D8
data_670:
    .word 0xEF082C80
    .word 0x00504240
    .word 0xEF082C80
    .word 0x005041C8
    .word 0xEF082C80
    .word 0x00553078
    .word 0xEF082C80
    .word 0x00504B50
    .word 0xEF082C80
    .word 0x00504240
    .word 0xEF082C80
    .word 0x005041C8
    .word 0xEF082C80
    .word 0x00553078
    .word 0xEF082C80
    .word 0x00504B50
    .word 0xEF182C80
    .word 0xC8104240
    .word 0xEF182C80
    .word 0xC81041C8
    .word 0xEF182C80
    .word 0xC8113078
    .word 0xEF182C80
    .word 0xC8104B50
    .word 0xEF182C80
    .word 0xC8104240
    .word 0xEF182C80
    .word 0xC81041C8
    .word 0xEF182C80
    .word 0xC81045F8
    .word 0xEF182C80
    .word 0xC8104B50
data_6F0:
    .word 0xFC22AA04
    .word 0x1F0C93FF
    .word 0xFC22AA04
    .word 0x1F0C93FF
data_700:
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00113078
    .word 0xEF182C00
    .word 0x001045D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x001045F8
    .word 0xEF182C00
    .word 0x001045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC81045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC81045F8
    .word 0xEF182C00
    .word 0xC81045D8
data_780:
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00113078
    .word 0xEF180C00
    .word 0x001045D8
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x001045F8
    .word 0xEF180C00
    .word 0x001045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC8113078
    .word 0xEF180C00
    .word 0xC81045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC81045F8
    .word 0xEF180C00
    .word 0xC81045D8
data_800:
    .word 0xFC121603
    .word 0xFFFFFFF8
    .word 0xFC121603
    .word 0xFFFFFFF8
data_810:
    .word 0xEF182C00
    .word 0x00112E10
    .word 0xEF182C00
    .word 0x00112D18
    .word 0xEF182C00
    .word 0x00112E10
    .word 0xEF182C00
    .word 0x00112D18
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0xC8112E10
    .word 0xEF182C00
    .word 0xC8112D18
    .word 0xEF182C00
    .word 0xC8112E10
    .word 0xEF182C00
    .word 0xC8112D18
    .word 0xEF182C00
    .word 0xC8104E50
    .word 0xEF182C00
    .word 0xC8104DD8
    .word 0xEF182C00
    .word 0xC8104E50
    .word 0xEF182C00
    .word 0xC8104DD8
data_890:
    .word 0xFC121603
    .word 0xFFFFFFF8
    .word 0xFC121603
    .word 0xFFFFFFF8
data_8A0:
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00111338
    .word 0xEF182C00
    .word 0x00111038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00111338
    .word 0xEF182C00
    .word 0x00111038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8111338
    .word 0xEF182C00
    .word 0xC8111038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8111338
    .word 0xEF182C00
    .word 0xC8111038
data_920:
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC8105858
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC8105858
data_960:
    .word 0xFC121803
    .word 0xFF0FFFFF
    .word 0xFC121803
    .word 0xFF0FFFFF
data_970:
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
data_9F0:
    .word 0xFC26A004
    .word 0x1F1093FF
    .word 0xFC26A004
    .word 0x1F1093FF
data_A00:
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
data_A80:
    .word 0xFC121603
    .word 0xFF0FFFFF
    .word 0xFC121603
    .word 0xFF0FFFFF
data_A90:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112248
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112278
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112248
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112278
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8104A50
    .word 0xEF182C00
    .word 0xC81049D8
data_B10:
    .word 0xFC26A004
    .word 0x1F0C93FF
    .word 0xFC26A004
    .word 0x1F0C93FF
data_B20:
    .word 0xEF192C00
    .word 0x03024000
    .word 0xEF192C00
    .word 0x00112248
    .word 0xEF192C00
    .word 0x00112230
    .word 0xEF192C00
    .word 0x00112278
    .word 0xEF192C00
    .word 0x00104240
    .word 0xEF192C00
    .word 0x001041C8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0xCB024000
    .word 0xEF192C00
    .word 0xC8112248
    .word 0xEF192C00
    .word 0xC8112230
    .word 0xEF192C00
    .word 0xC8112278
    .word 0xEF192C00
    .word 0xC8104240
    .word 0xEF192C00
    .word 0xC81041C8
    .word 0xEF192C00
    .word 0xC8104A50
    .word 0xEF192C00
    .word 0xC81049D8
data_BA0:
    .word 0xFC55FE04
    .word 0x1FFCFDFE
    .word 0xFC55FE04
    .word 0x1FFCFDFE
data_BB0:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_C30:
    .word data_0
data_C34:
    .word data_10
    .word 0x0000000F
    .word 0x00000000
data_C40:
    .word data_1A0
data_C44:
    .word data_1B0
    .word 0x00000007
    .word 0x00000004
data_C50:
    .word data_2C0
data_C54:
    .word data_2D0
    .word 0x00000007
    .word 0x00000000
data_C60:
    .word data_360
data_C64:
    .word data_370
    .word 0x00000007
    .word 0x00000000
data_C70:
    .word data_490
data_C74:
    .word data_4A0
    .word 0x0000000F
    .word 0x00000000
data_C80:
    .word data_520
data_C84:
    .word data_4A0
    .word 0x00000007
    .word 0x00000004
data_C90:
    .word data_530
data_C94:
    .word data_4A0
    .word 0x00000007
    .word 0x00000000
data_CA0:
    .word data_540
data_CA4:
    .word data_4A0
    .word 0x00000007
    .word 0x00000000
data_CB0:
    .word data_800
data_CB4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CC0:
    .word data_800
data_CC4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CD0:
    .word data_800
data_CD4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CE0:
    .word data_800
data_CE4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CF0:
    .word data_490
data_CF4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_D00:
    .word data_520
data_D04:
    .word data_810
    .word 0x0000000F
    .word 0x00000006
data_D10:
    .word data_530
data_D14:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_D20:
    .word data_540
data_D24:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_D30:
    .word data_890
data_D34:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D40:
    .word data_890
data_D44:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D50:
    .word data_890
data_D54:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D60:
    .word data_890
data_D64:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D70:
    .word data_490
data_D74:
    .word data_920
    .word 0x00000007
    .word 0x00000000
data_D80:
    .word data_520
data_D84:
    .word data_920
    .word 0x00000007
    .word 0x00000004
data_D90:
    .word data_530
data_D94:
    .word data_920
    .word 0x00000007
    .word 0x00000000
data_DA0:
    .word data_540
data_DA4:
    .word data_920
    .word 0x00000007
    .word 0x00000000
data_DB0:
    .word data_A80
data_DB4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_DC0:
    .word data_1A0
data_DC4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000004
data_DD0:
    .word data_2C0
data_DD4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_DE0:
    .word data_360
data_DE4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_DF0:
    .word data_490
data_DF4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_E00:
    .word data_520
data_E04:
    .word data_A90
    .word 0x0000000F
    .word 0x00000004
data_E10:
    .word data_530
data_E14:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_E20:
    .word data_540
data_E24:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_E30:
    .word data_400
data_E34:
    .word data_410
    .word 0x0000000F
    .word 0x00000000
data_E40:
    .word data_B10
data_E44:
    .word data_B20
    .word 0x00000007
    .word 0x00000000
data_E50:
    .word data_960
data_E54:
    .word data_970
    .word 0x00000007
    .word 0x00000002
data_E60:
    .word data_9F0
data_E64:
    .word data_A00
    .word 0x00000007
    .word 0x00000002
data_E70:
    .word data_BA0
data_E74:
    .word data_BB0
    .word 0x0000000B
    .word 0x00000000
data_E80:
    .word data_0
data_E84:
    .word data_90
    .word 0x0000000F
    .word 0x00000000
data_E90:
    .word data_110
data_E94:
    .word data_120
    .word 0x0000000F
    .word 0x00000000
data_EA0:
    .word data_230
data_EA4:
    .word data_240
    .word 0x00000007
    .word 0x00000004
data_EB0:
    .word data_310
data_EB4:
    .word data_320
    .word 0x00000007
    .word 0x00000000
data_EC0:
    .word data_3B0
data_EC4:
    .word data_3C0
    .word 0x00000007
    .word 0x00000000
data_ED0:
    .word data_110
data_ED4:
    .word data_120
    .word 0x0000000F
    .word 0x00000000
data_EE0:
    .word data_230
data_EE4:
    .word data_240
    .word 0x00000007
    .word 0x00000004
data_EF0:
    .word data_310
data_EF4:
    .word data_320
    .word 0x00000007
    .word 0x00000000
data_F00:
    .word data_3B0
data_F04:
    .word data_3C0
    .word 0x00000007
    .word 0x00000000
data_F10:
    .word data_550
data_F14:
    .word data_570
    .word 0x0000000F
    .word 0x00000000
data_F20:
    .word data_6F0
data_F24:
    .word data_700
    .word 0x0000000F
    .word 0x00000000
data_F30:
    .word data_550
data_F34:
    .word data_5F0
    .word 0x0000000F
    .word 0x00000000
data_F40:
    .word data_6F0
data_F44:
    .word data_780
    .word 0x0000000F
    .word 0x00000000
data_F50:
    .word data_560
data_F54:
    .word data_570
    .word 0x0000000F
    .word 0x00000000
data_F60:
    .word data_560
data_F64:
    .word data_670
    .word 0x0000000F
    .word 0x00000000
    .word 0xF5101000
    .word 0x00014050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100900
    .word 0x01010441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF5100540
    .word 0x0200C832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF5100350
    .word 0x03008C23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5101000
    .word 0x00080050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100900
    .word 0x01080441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF5100540
    .word 0x02080832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF5100350
    .word 0x03080C23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5101000
    .word 0x00014200
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100900
    .word 0x01010601
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF5100540
    .word 0x0200CA02
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF5100350
    .word 0x03008E03
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5100400
    .word 0x00018050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100280
    .word 0x01414441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF51002A0
    .word 0x02810832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF51002A8
    .word 0x03C0CC23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5100400
    .word 0x00080050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100280
    .word 0x01480441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF51002A0
    .word 0x02880832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF51002A8
    .word 0x03C80C23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5100400
    .word 0x00018200
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100280
    .word 0x01414601
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF51002A0
    .word 0x02810A02
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF51002A8
    .word 0x03C0CE03
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5180800
    .word 0x00010040
    .word 0xF5180440
    .word 0x0100C431
    .word 0xF5180250
    .word 0x02008822
    .word 0xF5180254
    .word 0x03008822
    .word 0xF2000000
    .word 0x0003C03C
    .word 0xF2000000
    .word 0x0001C01C
    .word 0xF2000000
    .word 0x0000C00C
    .word 0xF2000000
    .word 0x0000C00C
data_1130:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
