# First thing in the program on the disc (tools/pack.py): the real program is packed behind it, see unpack.c.
.section .first, "ax"
.globl _start
_start:
    b 1f
    .ascii "_arg"                       # a loader that starts homebrew leaves the name of the file here
.globl arguments
arguments: .long 0, 0, 0, 0, 0, 0
1:  bl __wrap_PPCEarlyInit              # start.s: caches and addresses, whatever the loader has left
    lis 1, stack_end@h
    ori 1, 1, stack_end@l
    li 0, 0
    stwu 0, -16(1)
    bl unpack
    mtctr 3
    bctr
.data
.balign 4
.globl packed
packed: .incbin PACKED
.bss
.balign 32
    .skip 0x4000
stack_end:
    .skip 32
