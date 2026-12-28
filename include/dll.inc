# Macros used by the generated DLL sources.  Format: docs/dll_format.md
# Every section is linked at address 0, so "%lo(sym)" and ".word sym" are
# offsets into the section, which is what the DLL loader expects.
.include "imports.inc"

.abicalls  # makes .gpword (jump table entries) gp-relative
.set noat
.set noreorder
.set nomacro
.set gp=64

.section .hdr,    "a",  @progbits
.section .code,   "ax", @progbits
.section .gotrel, "a",  @progbits
.section .ro,     "a",  @progbits
.section .dat,    "aw", @progbits
.section .zero,   "aw", @nobits

.macro glabel name
    .global \name
    .type \name, @function
\name:
.endm

.macro dll_header exports, has_rodata, has_data
    .section .hdr
    .word __hdr_size
    .if \has_data
    .word __data_file
    .else
    .word -1
    .endif
    .if \has_rodata
    .word __rodata_file
    .else
    .word -1
    .endif
    .half \exports, 0
.endm
.macro dll_ctor func
    .word \func
.endm
.macro dll_dtor func
    .word \func, 0
.endm
.macro dll_export func
    .word \func
.endm
.macro dll_header_end
    .word 0
.endm

# The GOT.  GOT_<name> is the $gp offset of the slot that holds <name>.
.macro dll_got
    .section .gotrel
    .word 0, __got_rodata, __got_data, __got_bss
    .set GOT_text, 0
    .set GOT_ro,   4
    .set GOT_data, 8
    .set GOT_bss,  12
.endm
.macro got_import name, slot
    .set GOT_\name, \slot
    .word 0x80000000 + IMPORT_\name
.endm
.macro got_func name, slot
    .set GOT_\name, \slot
    .word \name
.endm
# 64K page of .text, for %lo references to code past 0x8000.
.macro got_page num, slot
    .set GOT_page\num, \slot
    .word \num << 16
.endm
# Functions whose "lui/ori $gp" pair gets the GOT address patched in.
.macro dll_gp_relocs
    .word -2
.endm
# Words in .data that hold a pointer into .data.
.macro dll_data_relocs
    .word -3
.endm
.macro dll_got_end
    .word -1
.endm

.macro dll_text
    .section .code
.endm
.macro dll_rodata
    .section .ro
.endm
.macro dll_data
    .section .dat
.endm
.macro dll_bss
    .section .zero
.endm
