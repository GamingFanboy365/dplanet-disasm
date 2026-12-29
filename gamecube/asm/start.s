# Sets up the processor before anything else of the program runs. Takes the place of the library's PPCEarlyInit
# (tools/build.py: --wrap), which switches all caches off and on again, leaves the power management on meanwhile, and waits
# without a limit for the second cache. Here a cache that is on stays on with what it holds, and every wait has an end.
.set HID0, 1008
.set HID2, 920
.set L2CR, 1017
.text
.globl __wrap_PPCEarlyInit
__wrap_PPCEarlyInit:
    mfmsr 3                             # no interrupts
    rlwinm 3, 3, 0, 17, 15
    mtmsr 3
    isync
    mflr 3                              # the way back, with the address the program is linked for
    oris 3, 3, 0x8000
    mtlr 3
    lis 3, (real - 0x80000000)@h        # go on without address translation
    ori 3, 3, (real - 0x80000000)@l
    mtsrr0 3
    li 3, 0x3002                        # floats, machine check, recoverable
    mtsrr1 3
    rfi

real:
    li 0, 0
    # no power management (it disturbs the reset of the second cache), no locked caches; branch prediction on,
    # no loads ahead of time, as the library has it
    mfspr 3, HID0
    rlwinm 3, 3, 0, 12, 7               # DOZE, NAP, SLEEP, DPM
    rlwinm 3, 3, 0, 20, 17              # ILOCK, DLOCK
    oris 3, 3, 1                        # NHR
    ori 3, 3, 0x0264                    # SPD, DCFA, BTIC, BHT
    sync
    mtspr HID0, 3
    isync
    sync

    # data cache: if it is off, empty it in the moment it is switched on; the bit does nothing while it is off
    andi. 4, 3, 0x4000
    bne 1f
    ori 3, 3, 0x4400                    # DCE, DCFI
    sync
    isync
    mtspr HID0, 3
    rlwinm 3, 3, 0, 22, 20
    sync
    mtspr HID0, 3
    isync
1:  # instruction cache: on, and emptied while it is on
    ori 3, 3, 0x8800                    # ICE, ICFI
    isync
    mtspr HID0, 3
    isync
    rlwinm 3, 3, 0, 21, 19
    mtspr HID0, 3
    isync
    sync

    # second cache: only if it is off
    mfspr 3, L2CR
    andis. 3, 3, 0x8000
    bne 4f
    mtspr L2CR, 0
    sync
    lis 3, 0x0020                       # L2I
    mtspr L2CR, 3
    sync
    lis 3, 0x10                         # some milliseconds; it takes far less
    mtctr 3
2:  mfspr 3, L2CR
    andi. 3, 3, 1                       # L2IP
    beq 3f
    bdnz 2b
    mtspr L2CR, 0                       # it does not get ready: go on without it
    sync
    b 4f
3:  mtspr L2CR, 0
    sync
    lis 3, 0x8000                       # L2E
    mtspr L2CR, 3
    sync
    isync
4:
    lis 3, 0xA000                       # LSQE, PSE
    mtspr HID2, 3
    isync

    # addresses: 256 MB from 0x80000000 with cache, from 0xC0000000 without; everything else is an error
    .irp n, 528, 530, 532, 534, 536, 538, 540, 542
    mtspr \n, 0
    .endr
    isync
    lis 3, 0x8000
    .irp n, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15
    mtsr \n, 3
    .endr
    li 3, 2
    ori 4, 0, 0x1FFF
    oris 4, 4, 0x8000
    mtspr 529, 3                        # IBAT0
    mtspr 528, 4
    mtspr 537, 3                        # DBAT0
    mtspr 536, 4
    li 3, 0x2A
    ori 4, 0, 0x1FFF
    oris 4, 4, 0xC000
    mtspr 539, 3                        # DBAT1
    mtspr 538, 4
    isync

    .irp n, 912, 913, 914, 915, 916, 917, 918, 919
    mtspr \n, 0                         # formats of the paired singles
    .endr
    .irp n, 952, 956, 953, 954, 957, 958
    mtspr \n, 0                         # counters
    .endr

    # floats: every register holds a number in both halves
    lis 3, (zero - 0x80000000)@h
    ori 3, 3, (zero - 0x80000000)@l
    .irp n, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31
    lfs \n, 0(3)
    .endr
    mtfsf 0xFF, 0
    mtfsb1 29                           # tiny numbers become 0

    mflr 3
    mtsrr0 3
    mfmsr 3
    ori 3, 3, 0x30                      # address translation on
    mtsrr1 3
    rfi
.balign 4
zero: .long 0
