.include "macro.inc"

.section .bss, "wa"

dlabel D_800A3D70
    /* 800A3D70 */ .space 0x48

dlabel D_800A3DB8
    /* 800A3DB8 */ .space 0xB8

dlabel D_800A3E70
    /* 800A3E70 */ .space 0x1F48

dlabel D_800A5DB8
    /* 800A5DB8 */ .space 0x08

dlabel D_800A5DC0
    /* 800A5DC0 */ .space 0x230

dlabel D_800A5FF0
    /* 800A5FF0 */ .space 0x280

dlabel D_800A6270
    /* 800A6270 */ .space 0x04

dlabel D_800A6274
    /* 800A6274 */ .space 0x04

dlabel D_800A6278
    /* 800A6278 */ .space 0x56

dlabel D_800A62CE
    /* 800A62CE */ .space 0x12A

dlabel D_800A63F8
    /* 800A63F8 */ .space 0x180

dlabel D_800A6578
    /* 800A6578 */ .space 0x180

dlabel D_800A66F8
    /* 800A66F8 */ .space 0x04

dlabel D_800A66FC
    /* 800A66FC */ .space 0x04

dlabel D_800A6700
    /* 800A6700 */ .space 0x08

dlabel D_800A6708
    /* 800A6708 */ .space 0x18

dlabel D_800A6720
    /* 800A6720 */ .space 0x04

dlabel D_800A6724
    /* 800A6724 */ .space 0x04

dlabel D_800A6728
    /* 800A6728 */ .space 0x01

dlabel D_800A6729
    /* 800A6729 */ .space 0x07

dlabel D_800A6730
    /* 800A6730 */ .space 0x320

dlabel D_800A6A50
    /* 800A6A50 */ .space 0x04

dlabel D_800A6A54
    /* 800A6A54 */ .space 0x04

dlabel D_800A6A58
    /* 800A6A58 */ .space 0x08

dlabel D_800A6A60
    /* 800A6A60 */ .space 0x40

dlabel D_800A6AA0
    /* 800A6AA0 */ .space 0x40

dlabel D_800A6AE0
    /* 800A6AE0 */ .space 0x08

dlabel D_800A6AE8
    /* 800A6AE8 */ .space 0x40

dlabel D_800A6B28
    /* 800A6B28 */ .space 0x40

dlabel D_800A6B68
    /* 800A6B68 */ .space 0x40

dlabel D_800A6BA8
    /* 800A6BA8 */ .space 0x40

dlabel D_800A6BE8
    /* 800A6BE8 */ .space 0x40

dlabel D_800A6C28
    /* 800A6C28 */ .space 0x40

dlabel D_800A6C68
    /* 800A6C68 */ .space 0x40

dlabel D_800A6CA8
    /* 800A6CA8 */ .space 0x578

dlabel D_800A7220
    /* 800A7220 */ .space 0x208

dlabel D_800A7428
    /* 800A7428 */ .space 0x780

dlabel D_800A7BA8
    /* 800A7BA8 */ .space 0x04

dlabel D_800A7BAC
    /* 800A7BAC */ .space 0x04

dlabel D_800A7BB0
    /* 800A7BB0 */ .space 0x70

dlabel D_800A7C20
    /* 800A7C20 */ .space 0x10

dlabel D_800A7C30
    /* 800A7C30 */ .space 0x10

dlabel D_800A7C40
    /* 800A7C40 */ .space 0x08

dlabel D_800A7C48
    /* 800A7C48 */ .space 0x1C

dlabel D_800A7C64
    /* 800A7C64 */ .space 0x0C

dlabel D_800A7C70
    /* 800A7C70 */ .space 0x04

dlabel D_800A7C74
    /* 800A7C74 */ .space 0x04

dlabel D_800A7C78
    /* 800A7C78 */ .space 0x08

dlabel D_800A7C80
    /* 800A7C80 */ .space 0x04

dlabel D_800A7C84
    /* 800A7C84 */ .space 0x14

dlabel D_800A7C98
    /* 800A7C98 */ .space 0x08

dlabel D_800A7CA0
    /* 800A7CA0 */ .space 0x0C

dlabel D_800A7CAC
    /* 800A7CAC */ .space 0x0C

dlabel D_800A7CB8
    /* 800A7CB8 */ .space 0x04

dlabel D_800A7CBC
    /* 800A7CBC */ .space 0x14

dlabel D_800A7CD0
    /* 800A7CD0 */ .space 0x04

dlabel D_800A7CD4
    /* 800A7CD4 */ .space 0x14

dlabel D_800A7CE8
    /* 800A7CE8 */ .space 0x01

dlabel D_800A7CE9
    /* 800A7CE9 */ .space 0x07

dlabel D_800A7CF0
    /* 800A7CF0 */ .space 0x02

dlabel D_800A7CF2
    /* 800A7CF2 */ .space 0x02

dlabel D_800A7CF4
    /* 800A7CF4 */ .space 0x02

dlabel D_800A7CF6
    /* 800A7CF6 */ .space 0x12

dlabel D_800A7D08
    /* 800A7D08 */ .space 0x04

dlabel D_800A7D0C
    /* 800A7D0C */ .space 0x04

/* 16 bytes each: number, reference count, exports pointer, end address */
dlabel gLoadedDlls
    /* 800A7D10 */ .space 0x04

dlabel gLoadedDllCount
    /* 800A7D14 */ .space 0x04

dlabel gDllsTab
    /* 800A7D18 */ .space 0x04

dlabel gDllCount
    /* 800A7D1C */ .space 0x04

dlabel gDllImportTab
    /* 800A7D20 */ .space 0x10

dlabel D_800A7D30
    /* 800A7D30 */ .space 0x04

dlabel D_800A7D34
    /* 800A7D34 */ .space 0x04

dlabel D_800A7D38
    /* 800A7D38 */ .space 0x04

dlabel D_800A7D3C
    /* 800A7D3C */ .space 0x04

dlabel D_800A7D40
    /* 800A7D40 */ .space 0x10

dlabel D_800A7D50
    /* 800A7D50 */ .space 0x04

dlabel D_800A7D54
    /* 800A7D54 */ .space 0x04

dlabel D_800A7D58
    /* 800A7D58 */ .space 0x04

dlabel D_800A7D5C
    /* 800A7D5C */ .space 0x04

dlabel D_800A7D60
    /* 800A7D60 */ .space 0x04

dlabel D_800A7D64
    /* 800A7D64 */ .space 0x04

dlabel D_800A7D68
    /* 800A7D68 */ .space 0x01

dlabel D_800A7D69
    /* 800A7D69 */ .space 0x03

dlabel D_800A7D6C
    /* 800A7D6C */ .space 0x04

dlabel D_800A7D70
    /* 800A7D70 */ .space 0x04

dlabel D_800A7D74
    /* 800A7D74 */ .space 0x04

dlabel D_800A7D78
    /* 800A7D78 */ .space 0x01

dlabel D_800A7D79
    /* 800A7D79 */ .space 0x03

dlabel D_800A7D7C
    /* 800A7D7C */ .space 0x04

dlabel D_800A7D80
    /* 800A7D80 */ .space 0x04

dlabel D_800A7D84
    /* 800A7D84 */ .space 0x04

dlabel D_800A7D88
    /* 800A7D88 */ .space 0x04

dlabel D_800A7D8C
    /* 800A7D8C */ .space 0x02

dlabel D_800A7D8E
    /* 800A7D8E */ .space 0x02

dlabel D_800A7D90
    /* 800A7D90 */ .space 0x02

dlabel D_800A7D92
    /* 800A7D92 */ .space 0x02

dlabel D_800A7D94
    /* 800A7D94 */ .space 0x04

dlabel D_800A7D98
    /* 800A7D98 */ .space 0x08

dlabel D_800A7DA0
    /* 800A7DA0 */ .space 0x10

dlabel D_800A7DB0
    /* 800A7DB0 */ .space 0x02

dlabel D_800A7DB2
    /* 800A7DB2 */ .space 0x01

dlabel D_800A7DB3
    /* 800A7DB3 */ .space 0x05

dlabel D_800A7DB8
    /* 800A7DB8 */ .space 0x04

dlabel D_800A7DBC
    /* 800A7DBC */ .space 0x04

dlabel D_800A7DC0
    /* 800A7DC0 */ .space 0xA0

dlabel D_800A7E60
    /* 800A7E60 */ .space 0xA0

dlabel D_800A7F00
    /* 800A7F00 */ .space 0x18

dlabel D_800A7F18
    /* 800A7F18 */ .space 0x18

dlabel D_800A7F30
    /* 800A7F30 */ .space 0x18

dlabel D_800A7F48
    /* 800A7F48 */ .space 0x08

dlabel D_800A7F50
    /* 800A7F50 */ .space 0x20

dlabel D_800A7F70
    /* 800A7F70 */ .space 0x04

dlabel D_800A7F74
    /* 800A7F74 */ .space 0x04

dlabel D_800A7F78
    /* 800A7F78 */ .space 0x10

dlabel D_800A7F88
    /* 800A7F88 */ .space 0x02

dlabel D_800A7F8A
    /* 800A7F8A */ .space 0x01

dlabel D_800A7F8B
    /* 800A7F8B */ .space 0x15

dlabel D_800A7FA0
    /* 800A7FA0 */ .space 0x08

dlabel D_800A7FA8
    /* 800A7FA8 */ .space 0x08

dlabel D_800A7FB0
    /* 800A7FB0 */ .space 0x01

dlabel D_800A7FB1
    /* 800A7FB1 */ .space 0x01

dlabel D_800A7FB2
    /* 800A7FB2 */ .space 0x01

dlabel D_800A7FB3
    /* 800A7FB3 */ .space 0x01

dlabel D_800A7FB4
    /* 800A7FB4 */ .space 0x04

dlabel D_800A7FB8
    /* 800A7FB8 */ .space 0x04

dlabel D_800A7FBC
    /* 800A7FBC */ .space 0x04

dlabel D_800A7FC0
    /* 800A7FC0 */ .space 0x04

dlabel D_800A7FC4
    /* 800A7FC4 */ .space 0x04

dlabel D_800A7FC8
    /* 800A7FC8 */ .space 0x08

dlabel D_800A7FD0
    /* 800A7FD0 */ .space 0x630

dlabel D_800A8600
    /* 800A8600 */ .space 0x08

dlabel D_800A8608
    /* 800A8608 */ .space 0x10

dlabel D_800A8618
    /* 800A8618 */ .space 0x20

dlabel D_800A8638
    /* 800A8638 */ .space 0x08

dlabel D_800A8640
    /* 800A8640 */ .space 0x08

dlabel D_800A8648
    /* 800A8648 */ .space 0x34

dlabel D_800A867C
    /* 800A867C */ .space 0x14

dlabel D_800A8690
    /* 800A8690 */ .space 0x08

dlabel D_800A8698
    /* 800A8698 */ .space 0x10

dlabel D_800A86A8
    /* 800A86A8 */ .space 0x230

dlabel D_800A88D8
    /* 800A88D8 */ .space 0x2070

dlabel D_800AA948
    /* 800AA948 */ .space 0x50

dlabel D_800AA998
    /* 800AA998 */ .space 0x08

dlabel D_800AA9A0
    /* 800AA9A0 */ .space 0x0C

dlabel D_800AA9AC
    /* 800AA9AC */ .space 0x06

dlabel D_800AA9B2
    /* 800AA9B2 */ .space 0x06

dlabel D_800AA9B8
    /* 800AA9B8 */ .space 0x18

dlabel D_800AA9D0
    /* 800AA9D0 */ .space 0x18

dlabel D_800AA9E8
    /* 800AA9E8 */ .space 0x20

dlabel D_800AAA08
    /* 800AAA08 */ .space 0x20

dlabel D_800AAA28
    /* 800AAA28 */ .space 0x10

dlabel D_800AAA38
    /* 800AAA38 */ .space 0x14

dlabel D_800AAA4C
    /* 800AAA4C */ .space 0x62C

dlabel D_800AB078
    /* 800AB078 */ .space 0x04

dlabel D_800AB07C
    /* 800AB07C */ .space 0x04

dlabel D_800AB080
    /* 800AB080 */ .space 0x04

dlabel D_800AB084
    /* 800AB084 */ .space 0x04

dlabel D_800AB088
    /* 800AB088 */ .space 0x780

dlabel D_800AB808
    /* 800AB808 */ .space 0x18

dlabel D_800AB820
    /* 800AB820 */ .space 0x140

dlabel D_800AB960
    /* 800AB960 */ .space 0xFB0

dlabel D_800AC910
    /* 800AC910 */ .space 0x08

dlabel D_800AC918
    /* 800AC918 */ .space 0x230

dlabel D_800ACB48
    /* 800ACB48 */ .space 0x18

dlabel D_800ACB60
    /* 800ACB60 */ .space 0x08

dlabel D_800ACB68
    /* 800ACB68 */ .space 0x18

dlabel D_800ACB80
    /* 800ACB80 */ .space 0x18

dlabel D_800ACB98
    /* 800ACB98 */ .space 0x18

dlabel D_800ACBB0
    /* 800ACBB0 */ .space 0x08

dlabel D_800ACBB8
    /* 800ACBB8 */ .space 0x10

dlabel D_800ACBC8
    /* 800ACBC8 */ .space 0x08

dlabel D_800ACBD0
    /* 800ACBD0 */ .space 0xAF0

dlabel D_800AD6C0
    /* 800AD6C0 */ .space 0x02

dlabel D_800AD6C2
    /* 800AD6C2 */ .space 0x04

dlabel D_800AD6C6
    /* 800AD6C6 */ .space 0x02

dlabel D_800AD6C8
    /* 800AD6C8 */ .space 0x02

dlabel D_800AD6CA
    /* 800AD6CA */ .space 0x02

dlabel D_800AD6CC
    /* 800AD6CC */ .space 0x04

dlabel D_800AD6D0
    /* 800AD6D0 */ .space 0xAF0

dlabel D_800AE1C0
    /* 800AE1C0 */ .space 0x10

dlabel D_800AE1D0
    /* 800AE1D0 */ .space 0x08

dlabel D_800AE1D8
    /* 800AE1D8 */ .space 0x68

dlabel D_800AE240
    /* 800AE240 */ .space 0x30

dlabel D_800AE270
    /* 800AE270 */ .space 0x2C

dlabel D_800AE29C
    /* 800AE29C */ .space 0x01

dlabel D_800AE29D
    /* 800AE29D */ .space 0x01

dlabel D_800AE29E
    /* 800AE29E */ .space 0x02

dlabel D_800AE2A0
    /* 800AE2A0 */ .space 0x04

dlabel D_800AE2A4
    /* 800AE2A4 */ .space 0x04

dlabel D_800AE2A8
    /* 800AE2A8 */ .space 0x08

dlabel D_800AE2B0
    /* 800AE2B0 */ .space 0x3B0

dlabel D_800AE660
    /* 800AE660 */ .space 0x10

dlabel D_800AE670
    /* 800AE670 */ .space 0x04

dlabel D_800AE674
    /* 800AE674 */ .space 0x04

dlabel D_800AE678
    /* 800AE678 */ .space 0x08

dlabel D_800AE680
    /* 800AE680 */ .space 0x08

dlabel D_800AE688
    /* 800AE688 */ .space 0x08

dlabel D_800AE690
    /* 800AE690 */ .space 0x08

dlabel D_800AE698
    /* 800AE698 */ .space 0x08

dlabel D_800AE6A0
    /* 800AE6A0 */ .space 0x08

dlabel D_800AE6A8
    /* 800AE6A8 */ .space 0x08

dlabel D_800AE6B0
    /* 800AE6B0 */ .space 0x08

dlabel D_800AE6B8
    /* 800AE6B8 */ .space 0x2308

dlabel D_800B09C0
    /* 800B09C0 */ .space 0x01

dlabel D_800B09C1
    /* 800B09C1 */ .space 0x01

dlabel D_800B09C2
    /* 800B09C2 */ .space 0x01

dlabel D_800B09C3
    /* 800B09C3 */ .space 0x01

dlabel D_800B09C4
    /* 800B09C4 */ .space 0x0C

dlabel D_800B09D0
    /* 800B09D0 */ .space 0x08

dlabel D_800B09D8
    /* 800B09D8 */ .space 0x20

dlabel D_800B09F8
    /* 800B09F8 */ .space 0x78

dlabel D_800B0A70
    /* 800B0A70 */ .space 0x08

dlabel D_800B0A78
    /* 800B0A78 */ .space 0xD20

dlabel D_800B1798
    /* 800B1798 */ .space 0x04

dlabel D_800B179C
    /* 800B179C */ .space 0x04

dlabel D_800B17A0
    /* 800B17A0 */ .space 0x04

dlabel D_800B17A4
    /* 800B17A4 */ .space 0x04

dlabel D_800B17A8
    /* 800B17A8 */ .space 0x04

dlabel D_800B17AC
    /* 800B17AC */ .space 0x04

dlabel D_800B17B0
    /* 800B17B0 */ .space 0x04

dlabel D_800B17B4
    /* 800B17B4 */ .space 0x04

dlabel D_800B17B8
    /* 800B17B8 */ .space 0x04

dlabel D_800B17BC
    /* 800B17BC */ .space 0x04

dlabel D_800B17C0
    /* 800B17C0 */ .space 0x04

dlabel D_800B17C4
    /* 800B17C4 */ .space 0x04

dlabel D_800B17C8
    /* 800B17C8 */ .space 0x08

dlabel D_800B17D0
    /* 800B17D0 */ .space 0x60

dlabel D_800B1830
    /* 800B1830 */ .space 0x01

dlabel D_800B1831
    /* 800B1831 */ .space 0x01

dlabel D_800B1832
    /* 800B1832 */ .space 0x02

dlabel D_800B1834
    /* 800B1834 */ .space 0x04

dlabel D_800B1838
    /* 800B1838 */ .space 0x04

dlabel D_800B183C
    /* 800B183C */ .space 0x04

dlabel D_800B1840
    /* 800B1840 */ .space 0x01

dlabel D_800B1841
    /* 800B1841 */ .space 0x01

dlabel D_800B1842
    /* 800B1842 */ .space 0x01

dlabel D_800B1843
    /* 800B1843 */ .space 0x01

dlabel D_800B1844
    /* 800B1844 */ .space 0x01

dlabel D_800B1845
    /* 800B1845 */ .space 0x01

dlabel D_800B1846
    /* 800B1846 */ .space 0x01

dlabel D_800B1847
    /* 800B1847 */ .space 0x01

dlabel D_800B1848
    /* 800B1848 */ .space 0x04

dlabel D_800B184C
    /* 800B184C */ .space 0x04

dlabel D_800B1850
    /* 800B1850 */ .space 0x02

dlabel D_800B1852
    /* 800B1852 */ .space 0x02

dlabel D_800B1854
    /* 800B1854 */ .space 0x04

dlabel D_800B1858
    /* 800B1858 */ .space 0x08

dlabel D_800B1860
    /* 800B1860 */ .space 0x04

dlabel D_800B1864
    /* 800B1864 */ .space 0x04

dlabel D_800B1868
    /* 800B1868 */ .space 0x70

dlabel D_800B18D8
    /* 800B18D8 */ .space 0x08

dlabel D_800B18E0
    /* 800B18E0 */ .space 0x04

dlabel D_800B18E4
    /* 800B18E4 */ .space 0x04

dlabel D_800B18E8
    /* 800B18E8 */ .space 0x04

dlabel D_800B18EC
    /* 800B18EC */ .space 0x04

dlabel D_800B18F0
    /* 800B18F0 */ .space 0x04

dlabel D_800B18F4
    /* 800B18F4 */ .space 0x04

dlabel D_800B18F8
    /* 800B18F8 */ .space 0x04

dlabel D_800B18FC
    /* 800B18FC */ .space 0x04

dlabel D_800B1900
    /* 800B1900 */ .space 0x04

dlabel D_800B1904
    /* 800B1904 */ .space 0x04

dlabel D_800B1908
    /* 800B1908 */ .space 0x04

dlabel D_800B190C
    /* 800B190C */ .space 0x04

dlabel D_800B1910
    /* 800B1910 */ .space 0x04

dlabel D_800B1914
    /* 800B1914 */ .space 0x04

dlabel D_800B1918
    /* 800B1918 */ .space 0x04

dlabel D_800B191C
    /* 800B191C */ .space 0x04

dlabel D_800B1920
    /* 800B1920 */ .space 0x04

dlabel D_800B1924
    /* 800B1924 */ .space 0x04

dlabel D_800B1928
    /* 800B1928 */ .space 0x02

dlabel D_800B192A
    /* 800B192A */ .space 0x02

dlabel D_800B192C
    /* 800B192C */ .space 0x04

dlabel D_800B1930
    /* 800B1930 */ .space 0x08

dlabel D_800B1938
    /* 800B1938 */ .space 0x50

dlabel D_800B1988
    /* 800B1988 */ .space 0x08

dlabel D_800B1990
    /* 800B1990 */ .space 0x04

dlabel D_800B1994
    /* 800B1994 */ .space 0x04

dlabel D_800B1998
    /* 800B1998 */ .space 0x04

dlabel D_800B199C
    /* 800B199C */ .space 0x04

dlabel D_800B19A0
    /* 800B19A0 */ .space 0x700

dlabel D_800B20A0
    /* 800B20A0 */ .space 0x08

dlabel D_800B20A8
    /* 800B20A8 */ .space 0x04

dlabel D_800B20AC
    /* 800B20AC */ .space 0x04

dlabel D_800B20B0
    /* 800B20B0 */ .space 0x04

dlabel D_800B20B4
    /* 800B20B4 */ .space 0x04

dlabel D_800B20B8
    /* 800B20B8 */ .space 0x300

dlabel D_800B23B8
    /* 800B23B8 */ .space 0x04

dlabel D_800B23BC
    /* 800B23BC */ .space 0xFC

dlabel D_800B24B8
    /* 800B24B8 */ .space 0x3F8

dlabel D_800B28B0
    /* 800B28B0 */ .space 0x84

dlabel D_800B2934
    /* 800B2934 */ .space 0x04

dlabel D_800B2938
    /* 800B2938 */ .space 0x408

dlabel D_800B2D40
    /* 800B2D40 */ .space 0xC0

dlabel D_800B2E00
    /* 800B2E00 */ .space 0x10

dlabel D_800B2E10
    /* 800B2E10 */ .space 0x04

dlabel D_800B2E14
    /* 800B2E14 */ .space 0x02

dlabel D_800B2E16
    /* 800B2E16 */ .space 0x02

dlabel D_800B2E18
    /* 800B2E18 */ .space 0x04

dlabel D_800B2E1C
    /* 800B2E1C */ .space 0x04

dlabel D_800B2E20
    /* 800B2E20 */ .space 0x01

dlabel D_800B2E21
    /* 800B2E21 */ .space 0x01

dlabel D_800B2E22
    /* 800B2E22 */ .space 0x01

dlabel D_800B2E23
    /* 800B2E23 */ .space 0x0D

dlabel D_800B2E30
    /* 800B2E30 */ .space 0x18

dlabel D_800B2E48
    /* 800B2E48 */ .space 0x08

dlabel D_800B2E50
    /* 800B2E50 */ .space 0x18

dlabel D_800B2E68
    /* 800B2E68 */ .space 0x40

dlabel D_800B2EA8
    /* 800B2EA8 */ .space 0x18

dlabel D_800B2EC0
    /* 800B2EC0 */ .space 0x04

dlabel D_800B2EC4
    /* 800B2EC4 */ .space 0x64C

dlabel D_800B3510
    /* 800B3510 */ .space 0x08

dlabel D_800B3518
    /* 800B3518 */ .space 0x230

dlabel D_800B3748
    /* 800B3748 */ .space 0x0C

dlabel D_800B3754
    /* 800B3754 */ .space 0x04

dlabel D_800B3758
    /* 800B3758 */ .space 0x18

dlabel D_800B3770
    /* 800B3770 */ .space 0x20

dlabel D_800B3790
    /* 800B3790 */ .space 0x400

dlabel D_800B3B90
    /* 800B3B90 */ .space 0x18

dlabel D_800B3BA8
    /* 800B3BA8 */ .space 0x08

dlabel D_800B3BB0
    /* 800B3BB0 */ .space 0x18

dlabel D_800B3BC8
    /* 800B3BC8 */ .space 0x18

dlabel D_800B3BE0
    /* 800B3BE0 */ .space 0x20

dlabel D_800B3C00
    /* 800B3C00 */ .space 0x20

dlabel D_800B3C20
    /* 800B3C20 */ .space 0xE0

dlabel D_800B3D00
    /* 800B3D00 */ .space 0x20

dlabel D_800B3D20
    /* 800B3D20 */ .space 0xC00

dlabel D_800B4920
    /* 800B4920 */ .space 0x10

dlabel D_800B4930
    /* 800B4930 */ .space 0x04

dlabel D_800B4934
    /* 800B4934 */ .space 0x04

dlabel D_800B4938
    /* 800B4938 */ .space 0x48

dlabel D_800B4980
    /* 800B4980 */ .space 0x04

dlabel D_800B4984
    /* 800B4984 */ .space 0x04

dlabel D_800B4988
    /* 800B4988 */ .space 0x04

dlabel D_800B498C
    /* 800B498C */ .space 0x04

dlabel D_800B4990
    /* 800B4990 */ .space 0x04

dlabel D_800B4994
    /* 800B4994 */ .space 0x0C

dlabel D_800B49A0
    /* 800B49A0 */ .space 0x04

dlabel D_800B49A4
    /* 800B49A4 */ .space 0x04

dlabel D_800B49A8
    /* 800B49A8 */ .space 0x04

dlabel D_800B49AC
    /* 800B49AC */ .space 0x04

dlabel D_800B49B0
    /* 800B49B0 */ .space 0x08

dlabel D_800B49B8
    /* 800B49B8 */ .space 0x08

dlabel D_800B49C0
    /* 800B49C0 */ .space 0x04

dlabel D_800B49C4
    /* 800B49C4 */ .space 0x04

dlabel D_800B49C8
    /* 800B49C8 */ .space 0x04

dlabel D_800B49CC
    /* 800B49CC */ .space 0x04

dlabel D_800B49D0
    /* 800B49D0 */ .space 0x04

dlabel D_800B49D4
    /* 800B49D4 */ .space 0x04

dlabel D_800B49D8
    /* 800B49D8 */ .space 0x04

dlabel D_800B49DC
    /* 800B49DC */ .space 0x04

dlabel D_800B49E0
    /* 800B49E0 */ .space 0x10

dlabel D_800B49F0
    /* 800B49F0 */ .space 0x30

dlabel D_800B4A20
    /* 800B4A20 */ .space 0x30

dlabel D_800B4A50
    /* 800B4A50 */ .space 0x04

dlabel D_800B4A54
    /* 800B4A54 */ .space 0x04

dlabel D_800B4A58
    /* 800B4A58 */ .space 0x01

dlabel D_800B4A59
    /* 800B4A59 */ .space 0x03

dlabel D_800B4A5C
    /* 800B4A5C */ .space 0x02

dlabel D_800B4A5E
    /* 800B4A5E */ .space 0x02

dlabel D_800B4A60
    /* 800B4A60 */ .space 0x10

dlabel D_800B4A70
    /* 800B4A70 */ .space 0x02

dlabel D_800B4A72
    /* 800B4A72 */ .space 0x06

dlabel D_800B4A78
    /* 800B4A78 */ .space 0x04

dlabel D_800B4A7C
    /* 800B4A7C */ .space 0x04

dlabel D_800B4A80
    /* 800B4A80 */ .space 0x04

dlabel D_800B4A84
    /* 800B4A84 */ .space 0x58

dlabel D_800B4ADC
    /* 800B4ADC */ .space 0x04

dlabel D_800B4AE0
    /* 800B4AE0 */ .space 0x04

dlabel D_800B4AE4
    /* 800B4AE4 */ .space 0x63C

dlabel D_800B5120
    /* 800B5120 */ .space 0x08

dlabel D_800B5128
    /* 800B5128 */ .space 0xA0

dlabel D_800B51C8
    /* 800B51C8 */ .space 0x04

dlabel D_800B51CC
    /* 800B51CC */ .space 0x04

dlabel D_800B51D0
    /* 800B51D0 */ .space 0x04

dlabel D_800B51D4
    /* 800B51D4 */ .space 0x04

dlabel D_800B51D8
    /* 800B51D8 */ .space 0x04

dlabel D_800B51DC
    /* 800B51DC */ .space 0x04

dlabel D_800B51E0
    /* 800B51E0 */ .space 0x04

dlabel D_800B51E4
    /* 800B51E4 */ .space 0x04

dlabel D_800B51E8
    /* 800B51E8 */ .space 0x140

dlabel D_800B5328
    /* 800B5328 */ .space 0x140

dlabel D_800B5468
    /* 800B5468 */ .space 0xA0

dlabel D_800B5508
    /* 800B5508 */ .space 0x88

dlabel D_800B5590
    /* 800B5590 */ .space 0x4118

dlabel D_800B96A8
    /* 800B96A8 */ .space 0x04

dlabel D_800B96AC
    /* 800B96AC */ .space 0x04

dlabel D_800B96B0
    /* 800B96B0 */ .space 0x04

dlabel D_800B96B4
    /* 800B96B4 */ .space 0x04

dlabel D_800B96B8
    /* 800B96B8 */ .space 0x04

dlabel D_800B96BC
    /* 800B96BC */ .space 0x04

dlabel D_800B96C0
    /* 800B96C0 */ .space 0x04

dlabel D_800B96C4
    /* 800B96C4 */ .space 0x04

dlabel D_800B96C8
    /* 800B96C8 */ .space 0x04

dlabel D_800B96CC
    /* 800B96CC */ .space 0x04

dlabel D_800B96D0
    /* 800B96D0 */ .space 0x04

dlabel D_800B96D4
    /* 800B96D4 */ .space 0x0C

dlabel D_800B96E0
    /* 800B96E0 */ .space 0x04

dlabel D_800B96E4
    /* 800B96E4 */ .space 0x04

dlabel D_800B96E8
    /* 800B96E8 */ .space 0x04

dlabel D_800B96EC
    /* 800B96EC */ .space 0x10

dlabel D_800B96FC
    /* 800B96FC */ .space 0x04

dlabel D_800B9700
    /* 800B9700 */ .space 0x04

dlabel D_800B9704
    /* 800B9704 */ .space 0x0C

dlabel D_800B9710
    /* 800B9710 */ .space 0x04

dlabel D_800B9714
    /* 800B9714 */ .space 0x04

dlabel D_800B9718
    /* 800B9718 */ .space 0x04

dlabel D_800B971C
    /* 800B971C */ .space 0x04

dlabel D_800B9720
    /* 800B9720 */ .space 0x04

dlabel D_800B9724
    /* 800B9724 */ .space 0x04

dlabel D_800B9728
    /* 800B9728 */ .space 0x06

dlabel D_800B972E
    /* 800B972E */ .space 0x3A

dlabel D_800B9768
    /* 800B9768 */ .space 0x04

dlabel D_800B976C
    /* 800B976C */ .space 0x04

dlabel D_800B9770
    /* 800B9770 */ .space 0x10

dlabel D_800B9780
    /* 800B9780 */ .space 0x14

dlabel D_800B9794
    /* 800B9794 */ .space 0x04

dlabel D_800B9798
    /* 800B9798 */ .space 0x04

dlabel D_800B979C
    /* 800B979C */ .space 0x02

dlabel D_800B979E
    /* 800B979E */ .space 0x02

dlabel D_800B97A0
    /* 800B97A0 */ .space 0x04

dlabel D_800B97A4
    /* 800B97A4 */ .space 0x04

dlabel D_800B97A8
    /* 800B97A8 */ .space 0x04

dlabel D_800B97AC
    /* 800B97AC */ .space 0x04

dlabel D_800B97B0
    /* 800B97B0 */ .space 0x04

dlabel D_800B97B4
    /* 800B97B4 */ .space 0x04

dlabel D_800B97B8
    /* 800B97B8 */ .space 0x04

dlabel D_800B97BC
    /* 800B97BC */ .space 0x04

dlabel D_800B97C0
    /* 800B97C0 */ .space 0x04

dlabel D_800B97C4
    /* 800B97C4 */ .space 0x1C

dlabel D_800B97E0
    /* 800B97E0 */ .space 0x60

dlabel D_800B9840
    /* 800B9840 */ .space 0x60

dlabel D_800B98A0
    /* 800B98A0 */ .space 0x08

dlabel D_800B98A8
    /* 800B98A8 */ .space 0x08

dlabel D_800B98B0
    /* 800B98B0 */ .space 0x08

dlabel D_800B98B8
    /* 800B98B8 */ .space 0x258

dlabel D_800B9B10
    /* 800B9B10 */ .space 0x50

dlabel D_800B9B60
    /* 800B9B60 */ .space 0x640

dlabel D_800BA1A0
    /* 800BA1A0 */ .space 0xFA0

dlabel D_800BB140
    /* 800BB140 */ .space 0x04

dlabel D_800BB144
    /* 800BB144 */ .space 0x04

dlabel D_800BB148
    /* 800BB148 */ .space 0x04

dlabel D_800BB14C
    /* 800BB14C */ .space 0x04

dlabel D_800BB150
    /* 800BB150 */ .space 0x04

dlabel D_800BB154
    /* 800BB154 */ .space 0x04

dlabel D_800BB158
    /* 800BB158 */ .space 0x08

dlabel D_800BB160
    /* 800BB160 */ .space 0x08

dlabel D_800BB168
    /* 800BB168 */ .space 0x08

dlabel D_800BB170
    /* 800BB170 */ .space 0x04

dlabel D_800BB174
    /* 800BB174 */ .space 0x04

dlabel D_800BB178
    /* 800BB178 */ .space 0x04

dlabel D_800BB17C
    /* 800BB17C */ .space 0x04

dlabel D_800BB180
    /* 800BB180 */ .space 0x04

dlabel D_800BB184
    /* 800BB184 */ .space 0x04

dlabel D_800BB188
    /* 800BB188 */ .space 0x04

dlabel D_800BB18C
    /* 800BB18C */ .space 0x04

dlabel D_800BB190
    /* 800BB190 */ .space 0x08

dlabel D_800BB198
    /* 800BB198 */ .space 0x10

dlabel D_800BB1A8
    /* 800BB1A8 */ .space 0x04

dlabel D_800BB1AC
    /* 800BB1AC */ .space 0x04

dlabel D_800BB1B0
    /* 800BB1B0 */ .space 0x50

dlabel D_800BB200
    /* 800BB200 */ .space 0x60

dlabel D_800BB260
    /* 800BB260 */ .space 0x04

dlabel D_800BB264
    /* 800BB264 */ .space 0x04

dlabel D_800BB268
    /* 800BB268 */ .space 0x04

dlabel D_800BB26C
    /* 800BB26C */ .space 0x0C

dlabel D_800BB278
    /* 800BB278 */ .space 0x130

dlabel D_800BB3A8
    /* 800BB3A8 */ .space 0x08

dlabel D_800BB3B0
    /* 800BB3B0 */ .space 0xF0

dlabel D_800BB4A0
    /* 800BB4A0 */ .space 0x08

dlabel D_800BB4A8
    /* 800BB4A8 */ .space 0x28

dlabel D_800BB4D0
    /* 800BB4D0 */ .space 0x04

dlabel D_800BB4D4
    /* 800BB4D4 */ .space 0x02

dlabel D_800BB4D6
    /* 800BB4D6 */ .space 0x02

dlabel D_800BB4D8
    /* 800BB4D8 */ .space 0x08

dlabel D_800BB4E0
    /* 800BB4E0 */ .space 0x4C

dlabel D_800BB52C
    /* 800BB52C */ .space 0x04

dlabel D_800BB530
    /* 800BB530 */ .space 0x04

dlabel D_800BB534
    /* 800BB534 */ .space 0x04

dlabel D_800BB538
    /* 800BB538 */ .space 0x01

dlabel D_800BB539
    /* 800BB539 */ .space 0x01

dlabel D_800BB53A
    /* 800BB53A */ .space 0x06

dlabel D_800BB540
    /* 800BB540 */ .space 0x10

dlabel D_800BB550
    /* 800BB550 */ .space 0x08

dlabel D_800BB558
    /* 800BB558 */ .space 0x08

dlabel D_800BB560
    /* 800BB560 */ .space 0x10

dlabel D_800BB570
    /* 800BB570 */ .space 0x08

dlabel D_800BB578
    /* 800BB578 */ .space 0x18

dlabel D_800BB590
    /* 800BB590 */ .space 0x18

dlabel D_800BB5A8
    /* 800BB5A8 */ .space 0x6C

dlabel D_800BB614
    /* 800BB614 */ .space 0x04

dlabel D_800BB618
    /* 800BB618 */ .space 0x15F8

dlabel D_800BCC10
    /* 800BCC10 */ .space 0x08

dlabel D_800BCC18
    /* 800BCC18 */ .space 0x04

dlabel D_800BCC1C
    /* 800BCC1C */ .space 0x04

dlabel D_800BCC20
    /* 800BCC20 */ .space 0x04

dlabel D_800BCC24
    /* 800BCC24 */ .space 0x04

dlabel D_800BCC28
    /* 800BCC28 */ .space 0x04

dlabel D_800BCC2C
    /* 800BCC2C */ .space 0x04

dlabel D_800BCC30
    /* 800BCC30 */ .space 0x04

dlabel D_800BCC34
    /* 800BCC34 */ .space 0x04

dlabel D_800BCC38
    /* 800BCC38 */ .space 0x04

dlabel D_800BCC3C
    /* 800BCC3C */ .space 0x04

dlabel D_800BCC40
    /* 800BCC40 */ .space 0x04

dlabel D_800BCC44
    /* 800BCC44 */ .space 0x04

dlabel D_800BCC48
    /* 800BCC48 */ .space 0x04

dlabel D_800BCC4C
    /* 800BCC4C */ .space 0x04

dlabel D_800BCC50
    /* 800BCC50 */ .space 0x04

dlabel D_800BCC54
    /* 800BCC54 */ .space 0x04

dlabel D_800BCC58
    /* 800BCC58 */ .space 0x04

dlabel D_800BCC5C
    /* 800BCC5C */ .space 0x04

dlabel D_800BCC60
    /* 800BCC60 */ .space 0x04

dlabel D_800BCC64
    /* 800BCC64 */ .space 0x04

dlabel D_800BCC68
    /* 800BCC68 */ .space 0x04

dlabel D_800BCC6C
    /* 800BCC6C */ .space 0x04

dlabel D_800BCC70
    /* 800BCC70 */ .space 0x08

dlabel D_800BCC78
    /* 800BCC78 */ .space 0x08

dlabel D_800BCC80
    /* 800BCC80 */ .space 0x10

dlabel D_800BCC90
    /* 800BCC90 */ .space 0x18

dlabel D_800BCCA8
    /* 800BCCA8 */ .space 0x04

dlabel D_800BCCAC
    /* 800BCCAC */ .space 0x04

dlabel D_800BCCB0
    /* 800BCCB0 */ .space 0x04

dlabel D_800BCCB4
    /* 800BCCB4 */ .space 0x04

dlabel D_800BCCB8
    /* 800BCCB8 */ .space 0x08

dlabel D_800BCCC0
    /* 800BCCC0 */ .space 0x20

dlabel D_800BCCE0
    /* 800BCCE0 */ .space 0xC0

dlabel D_800BCDA0
    /* 800BCDA0 */ .space 0x50

dlabel D_800BCDF0
    /* 800BCDF0 */ .space 0x08

dlabel D_800BCDF8
    /* 800BCDF8 */ .space 0x08

dlabel D_800BCE00
    /* 800BCE00 */ .space 0x08

dlabel D_800BCE08
    /* 800BCE08 */ .space 0x04

dlabel D_800BCE0C
    /* 800BCE0C */ .space 0x04

dlabel D_800BCE10
    /* 800BCE10 */ .space 0x04

dlabel D_800BCE14
    /* 800BCE14 */ .space 0x04

dlabel D_800BCE18
    /* 800BCE18 */ .space 0x08

dlabel D_800BCE20
    /* 800BCE20 */ .space 0x02

dlabel D_800BCE22
    /* 800BCE22 */ .space 0x02

dlabel D_800BCE24
    /* 800BCE24 */ .space 0x01

dlabel D_800BCE25
    /* 800BCE25 */ .space 0x03

dlabel D_800BCE28
    /* 800BCE28 */ .space 0x04

dlabel D_800BCE2C
    /* 800BCE2C */ .space 0x04

dlabel D_800BCE30
    /* 800BCE30 */ .space 0x04

dlabel D_800BCE34
    /* 800BCE34 */ .space 0x24

dlabel D_800BCE58
    /* 800BCE58 */ .space 0x01

dlabel D_800BCE59
    /* 800BCE59 */ .space 0x07

dlabel D_800BCE60
    /* 800BCE60 */ .space 0x10

dlabel D_800BCE70
    /* 800BCE70 */ .space 0x08

dlabel D_800BCE78
    /* 800BCE78 */ .space 0x1230

dlabel D_800BE0A8
    /* 800BE0A8 */ .space 0x18

dlabel D_800BE0C0
    /* 800BE0C0 */ .space 0x18

dlabel D_800BE0D8
    /* 800BE0D8 */ .space 0x18

dlabel D_800BE0F0
    /* 800BE0F0 */ .space 0x20

dlabel D_800BE110
    /* 800BE110 */ .space 0x10

dlabel D_800BE120
    /* 800BE120 */ .space 0x02

dlabel D_800BE122
    /* 800BE122 */ .space 0x02

dlabel D_800BE124
    /* 800BE124 */ .space 0x04

dlabel D_800BE128
    /* 800BE128 */ .space 0x04

dlabel D_800BE12C
    /* 800BE12C */ .space 0x04

dlabel D_800BE130
    /* 800BE130 */ .space 0x08

dlabel D_800BE138
    /* 800BE138 */ .space 0x18

dlabel D_800BE150
    /* 800BE150 */ .space 0x04

dlabel D_800BE154
    /* 800BE154 */ .space 0x01

dlabel D_800BE155
    /* 800BE155 */ .space 0x01

dlabel D_800BE156
    /* 800BE156 */ .space 0x01

dlabel D_800BE157
    /* 800BE157 */ .space 0x01

dlabel D_800BE158
    /* 800BE158 */ .space 0x01

dlabel D_800BE159
    /* 800BE159 */ .space 0x03

dlabel D_800BE15C
    /* 800BE15C */ .space 0x04

dlabel D_800BE160
    /* 800BE160 */ .space 0x64

dlabel D_800BE1C4
    /* 800BE1C4 */ .space 0x04

dlabel D_800BE1C8
    /* 800BE1C8 */ .space 0x08

dlabel D_800BE1D0
    /* 800BE1D0 */ .space 0x900

dlabel D_800BEAD0
    /* 800BEAD0 */ .space 0x04

dlabel D_800BEAD4
    /* 800BEAD4 */ .space 0x04

dlabel D_800BEAD8
    /* 800BEAD8 */ .space 0x04

dlabel D_800BEADC
    /* 800BEADC */ .space 0x02

dlabel D_800BEADE
    /* 800BEADE */ .space 0x02

dlabel D_800BEAE0
    /* 800BEAE0 */ .space 0x04

dlabel D_800BEAE4
    /* 800BEAE4 */ .space 0x04

dlabel D_800BEAE8
    /* 800BEAE8 */ .space 0x04

dlabel D_800BEAEC
    /* 800BEAEC */ .space 0x04

dlabel D_800BEAF0
    /* 800BEAF0 */ .space 0x04

dlabel D_800BEAF4
    /* 800BEAF4 */ .space 0x04

dlabel D_800BEAF8
    /* 800BEAF8 */ .space 0x04

dlabel D_800BEAFC
    /* 800BEAFC */ .space 0x04

dlabel D_800BEB00
    /* 800BEB00 */ .space 0x02

dlabel D_800BEB02
    /* 800BEB02 */ .space 0x02

dlabel D_800BEB04
    /* 800BEB04 */ .space 0x01

dlabel D_800BEB05
    /* 800BEB05 */ .space 0x01

dlabel D_800BEB06
    /* 800BEB06 */ .space 0x01

dlabel D_800BEB07
    /* 800BEB07 */ .space 0x1009

dlabel D_800BFB10
    /* 800BFB10 */ .space 0x230

dlabel D_800BFD40
    /* 800BFD40 */ .space 0x14

dlabel D_800BFD54
    /* 800BFD54 */ .space 0x04

dlabel D_800BFD58
    /* 800BFD58 */ .space 0x18

dlabel D_800BFD70
    /* 800BFD70 */ .space 0x20

dlabel D_800BFD90
    /* 800BFD90 */ .space 0x20

dlabel D_800BFDB0
    /* 800BFDB0 */ .space 0x18

dlabel D_800BFDC8
    /* 800BFDC8 */ .space 0x18

dlabel D_800BFDE0
    /* 800BFDE0 */ .space 0x06

dlabel D_800BFDE6
    /* 800BFDE6 */ .space 0x06

dlabel D_800BFDEC
    /* 800BFDEC */ .space 0x06

dlabel D_800BFDF2
    /* 800BFDF2 */ .space 0x06

dlabel D_800BFDF8
    /* 800BFDF8 */ .space 0x06

dlabel D_800BFDFE
    /* 800BFDFE */ .space 0x06

dlabel D_800BFE04
    /* 800BFE04 */ .space 0x06

dlabel D_800BFE0A
    /* 800BFE0A */ .space 0x06

dlabel D_800BFE10
    /* 800BFE10 */ .space 0x02

dlabel D_800BFE12
    /* 800BFE12 */ .space 0x02

dlabel D_800BFE14
    /* 800BFE14 */ .space 0x02

dlabel D_800BFE16
    /* 800BFE16 */ .space 0x02

dlabel D_800BFE18
    /* 800BFE18 */ .space 0x28

dlabel D_800BFE40
    /* 800BFE40 */ .space 0x30

dlabel D_800BFE70
    /* 800BFE70 */ .space 0x04

dlabel D_800BFE74
    /* 800BFE74 */ .space 0x0C

dlabel D_800BFE80
    /* 800BFE80 */ .space 0x02

dlabel D_800BFE82
    /* 800BFE82 */ .space 0x01

dlabel D_800BFE83
    /* 800BFE83 */ .space 0x01

dlabel D_800BFE84
    /* 800BFE84 */ .space 0x02

dlabel D_800BFE86
    /* 800BFE86 */ .space 0x02

dlabel D_800BFE88
    /* 800BFE88 */ .space 0x08

dlabel D_800BFE90
    /* 800BFE90 */ .space 0x64

dlabel D_800BFEF4
    /* 800BFEF4 */ .space 0x0C

dlabel D_800BFF00
    /* 800BFF00 */ .space 0x04

dlabel D_800BFF04
    /* 800BFF04 */ .space 0x04

dlabel D_800BFF08
    /* 800BFF08 */ .space 0x04

dlabel D_800BFF0C
    /* 800BFF0C */ .space 0x02

dlabel D_800BFF0E
    /* 800BFF0E */ .space 0x02

dlabel D_800BFF10
    /* 800BFF10 */ .space 0x02

dlabel D_800BFF12
    /* 800BFF12 */ .space 0x02

dlabel D_800BFF14
    /* 800BFF14 */ .space 0x02

dlabel D_800BFF16
    /* 800BFF16 */ .space 0x02

dlabel D_800BFF18
    /* 800BFF18 */ .space 0x02

dlabel D_800BFF1A
    /* 800BFF1A */ .space 0x02

dlabel D_800BFF1C
    /* 800BFF1C */ .space 0x02

dlabel D_800BFF1E
    /* 800BFF1E */ .space 0x02

dlabel D_800BFF20
    /* 800BFF20 */ .space 0x02

dlabel D_800BFF22
    /* 800BFF22 */ .space 0x02

dlabel D_800BFF24
    /* 800BFF24 */ .space 0x04

dlabel D_800BFF28
    /* 800BFF28 */ .space 0x04

dlabel D_800BFF2C
    /* 800BFF2C */ .space 0x04

dlabel D_800BFF30
    /* 800BFF30 */ .space 0x04

dlabel D_800BFF34
    /* 800BFF34 */ .space 0x04

dlabel D_800BFF38
    /* 800BFF38 */ .space 0x04

dlabel D_800BFF3C
    /* 800BFF3C */ .space 0x04

dlabel D_800BFF40
    /* 800BFF40 */ .space 0x04

dlabel D_800BFF44
    /* 800BFF44 */ .space 0x04

dlabel D_800BFF48
    /* 800BFF48 */ .space 0x04

dlabel D_800BFF4C
    /* 800BFF4C */ .space 0x04

dlabel D_800BFF50
    /* 800BFF50 */ .space 0x04

dlabel D_800BFF54
    /* 800BFF54 */ .space 0x04

dlabel D_800BFF58
    /* 800BFF58 */ .space 0x04

dlabel D_800BFF5C
    /* 800BFF5C */ .space 0x02

dlabel D_800BFF5E
    /* 800BFF5E */ .space 0x02

dlabel D_800BFF60
    /* 800BFF60 */ .space 0x01

dlabel D_800BFF61
    /* 800BFF61 */ .space 0x0F

dlabel D_800BFF70
    /* 800BFF70 */ .space 0x04

dlabel D_800BFF74
    /* 800BFF74 */ .space 0x0C

dlabel D_800BFF80
    /* 800BFF80 */ .space 0x90

dlabel D_800C0010
    /* 800C0010 */ .space 0x120

dlabel D_800C0130
    /* 800C0130 */ .space 0x90

dlabel D_800C01C0
    /* 800C01C0 */ .space 0x04

dlabel D_800C01C4
    /* 800C01C4 */ .space 0x04

dlabel D_800C01C8
    /* 800C01C8 */ .space 0x08

dlabel D_800C01D0
    /* 800C01D0 */ .space 0x400

dlabel D_800C05D0
    /* 800C05D0 */ .space 0x400

dlabel D_800C09D0
    /* 800C09D0 */ .space 0x88

dlabel D_800C0A58
    /* 800C0A58 */ .space 0x2200

dlabel D_800C2C58
    /* 800C2C58 */ .space 0x2208

dlabel D_800C4E60
    /* 800C4E60 */ .space 0x8480

dlabel D_800CD2E0
    /* 800CD2E0 */ .space 0x40

dlabel D_800CD320
    /* 800CD320 */ .space 0x10

dlabel D_800CD330
    /* 800CD330 */ .space 0xC0

dlabel D_800CD3F0
    /* 800CD3F0 */ .space 0x3C

dlabel D_800CD42C
    /* 800CD42C */ .space 0x04

dlabel D_800CD430
    /* 800CD430 */ .space 0x01

dlabel D_800CD431
    /* 800CD431 */ .space 0x27

dlabel D_800CD458
    /* 800CD458 */ .space 0x18

dlabel D_800CD470
    /* 800CD470 */ .space 0x10

dlabel D_800CD480
    /* 800CD480 */ .space 0x08

dlabel D_800CD488
    /* 800CD488 */ .space 0x18

dlabel D_800CD4A0
    /* 800CD4A0 */ .space 0x100

dlabel D_800CD5A0
    /* 800CD5A0 */ .space 0x04

dlabel D_800CD5A4
    /* 800CD5A4 */ .space 0x01

dlabel D_800CD5A5
    /* 800CD5A5 */ .space 0x01

dlabel D_800CD5A6
    /* 800CD5A6 */ .space 0x01

dlabel D_800CD5A7
    /* 800CD5A7 */ .space 0x01

dlabel D_800CD5A8
    /* 800CD5A8 */ .space 0x70

dlabel D_800CD618
    /* 800CD618 */ .space 0x04

dlabel D_800CD61C
    /* 800CD61C */ .space 0x01

dlabel D_800CD61D
    /* 800CD61D */ .space 0x01

dlabel D_800CD61E
    /* 800CD61E */ .space 0x01

dlabel D_800CD61F
    /* 800CD61F */ .space 0x01

dlabel D_800CD620
    /* 800CD620 */ .space 0x70

dlabel D_800CD690
    /* 800CD690 */ .space 0x11B0

dlabel D_800CE840
    /* 800CE840 */ .space 0x5B0

dlabel D_800CEDF0
    /* 800CEDF0 */ .space 0x18

dlabel D_800CEE08
    /* 800CEE08 */ .space 0x08

dlabel D_800CEE10
    /* 800CEE10 */ .space 0x18

dlabel D_800CEE28
    /* 800CEE28 */ .space 0x08

dlabel D_800CEE30
    /* 800CEE30 */ .space 0x18

dlabel D_800CEE48
    /* 800CEE48 */ .space 0x08

dlabel D_800CEE50
    /* 800CEE50 */ .space 0x40

dlabel D_800CEE90
    /* 800CEE90 */ .space 0x20

dlabel D_800CEEB0
    /* 800CEEB0 */ .space 0x04

dlabel D_800CEEB4
    /* 800CEEB4 */ .space 0x04

dlabel D_800CEEB8
    /* 800CEEB8 */ .space 0x04

dlabel D_800CEEBC
    /* 800CEEBC */ .space 0x04

dlabel D_800CEEC0
    /* 800CEEC0 */ .space 0x08

dlabel D_800CEEC8
    /* 800CEEC8 */ .space 0x18

dlabel D_800CEEE0
    /* 800CEEE0 */ .space 0x04

dlabel D_800CEEE4
    /* 800CEEE4 */ .space 0x04

dlabel D_800CEEE8
    /* 800CEEE8 */ .space 0x08

dlabel D_800CEEF0
    /* 800CEEF0 */ .space 0x18

dlabel D_800CEF08
    /* 800CEF08 */ .space 0x08

dlabel D_800CEF10
    /* 800CEF10 */ .space 0x18

dlabel D_800CEF28
    /* 800CEF28 */ .space 0x04

dlabel D_800CEF2C
    /* 800CEF2C */ .space 0x04

dlabel D_800CEF30
    /* 800CEF30 */ .space 0x10

dlabel D_800CEF40
    /* 800CEF40 */ .space 0x08

dlabel D_800CEF48
    /* 800CEF48 */ .space 0x18

dlabel D_800CEF60
    /* 800CEF60 */ .space 0x1B0

dlabel D_800CF110
    /* 800CF110 */ .space 0x10

dlabel D_800CF120
    /* 800CF120 */ .space 0x18

dlabel D_800CF138
    /* 800CF138 */ .space 0x04

dlabel D_800CF13C
    /* 800CF13C */ .space 0x04

dlabel D_800CF140
    /* 800CF140 */ .space 0x800

dlabel D_800CF940
    /* 800CF940 */ .space 0x04

dlabel D_800CF944
    /* 800CF944 */ .space 0x04

dlabel D_800CF948
    /* 800CF948 */ .space 0x04

dlabel D_800CF94C
    /* 800CF94C */ .space 0x04

dlabel D_800CF950
    /* 800CF950 */ .space 0x10

dlabel D_800CF960
    /* 800CF960 */ .space 0x3C

dlabel D_800CF99C
    /* 800CF99C */ .space 0x04

dlabel D_800CF9A0
    /* 800CF9A0 */ .space 0x100

dlabel D_800CFAA0
    /* 800CFAA0 */ .space 0x100

dlabel D_800CFBA0
    /* 800CFBA0 */ .space 0x18

dlabel D_800CFBB8
    /* 800CFBB8 */ .space 0x1B0

dlabel D_800CFD68
    /* 800CFD68 */ .space 0x20

dlabel D_800CFD88
    /* 800CFD88 */ .space 0x4000

dlabel D_800D3D88
    /* 800D3D88 */ .space 0x20

dlabel D_800D3DA8
    /* 800D3DA8 */ .space 0x18

dlabel D_800D3DC0
    /* 800D3DC0 */ .space 0x04

dlabel D_800D3DC4
    /* 800D3DC4 */ .space 0x04

dlabel D_800D3DC8
    /* 800D3DC8 */ .space 0x18

dlabel D_800D3DE0
    /* 800D3DE0 */ .space 0x80

dlabel D_800D3E60
    /* 800D3E60 */ .space 0x04

dlabel D_800D3E64
    /* 800D3E64 */ .space 0x04

dlabel D_800D3E68
    /* 800D3E68 */ .space 0x80

dlabel D_800D3EE8
    /* 800D3EE8 */ .space 0x08

dlabel D_800D3EF0
    /* 800D3EF0 */ .space 0x08

dlabel D_800D3EF8
    /* 800D3EF8 */ .space 0x460

dlabel D_800D4358
    /* 800D4358 */ .space 0x01

dlabel D_800D4359
    /* 800D4359 */ .space 0x03

dlabel D_800D435C
    /* 800D435C */ .space 0x04

dlabel D_800D4360
    /* 800D4360 */ .space 0x10
