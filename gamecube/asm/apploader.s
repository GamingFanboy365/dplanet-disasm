# Loads the program (each section of the DOL) and the file table from the disc.
# tools/mkiso.py fills in the values at "info" and appends the list of (address, size, disc offset).
.globl _start
_start:
    lis 6, init@h;  ori 6, 6, init@l;  stw 6, 0(3)
    lis 6, main@h;  ori 6, 6, main@l;  stw 6, 0(4)
    lis 6, close@h; ori 6, 6, close@l; stw 6, 0(5)
init:
.if GARBAGE         # for tests: memory holds anything after the console is switched on, but zeros in emulators
    lis 6, 0x8000; ori 6, 6, 0x3200; lis 7, 0x8120      # Dolphin's boot program has variables at 0x80003100
    mflr 10; bl fill
    lis 6, 0x8121; lis 7, 0x8170
    bl fill; mtlr 10
.endif
    blr
.if GARBAGE
fill:               # r6 to r7 with numbers that look random
    lis 8, 0x41C6; ori 8, 8, 0x4E6D
    mr 9, 6
1:  mullw 9, 9, 8; addi 9, 9, 0x3039; stw 9, 0(6)
    andi. 0, 6, 0x1F; cmpwi 0, 0x1C; bne 2f
    dcbf 0, 6       # the program comes from the disc past the cache
2:  addi 6, 6, 4; cmplw 6, 7; blt 1b
    sync
    blr
.endif
# returns 1 with *r3 = address, *r4 = size, *r5 = disc offset, or 0 when everything is loaded
main:
    lis 6, next@h;  ori 6, 6, next@l;  lwz 7, 0(6)
    lis 8, list@h;  ori 8, 8, list@l;  add 8, 8, 7
    lwz 9, 4(8); cmpwi 9, 0; beq done
    stw 9, 0(4); lwz 9, 0(8); stw 9, 0(3); lwz 9, 8(8); stw 9, 0(5)
    addi 7, 7, 12; stw 7, 0(6)
    li 3, 1
    blr
done:
    lis 6, info@h; ori 6, 6, info@l
    lis 7, 0x8000
    lwz 9, 0(6); stw 9, 0x38(7); stw 9, 0x34(7)     # file table, end of the free memory
    lwz 10, 4(6); stw 10, 0x3C(7)
    li 3, 0
    blr
close:
    lis 6, info@h; ori 6, 6, info@l
    lwz 3, 8(6)
    blr
.balign 4
next: .long 0
info: .long 0x11111111, 0x22222222, 0x33333333       # file table address, size; entry point
list:
