# Fix: Starts on any cartridge
# Where: core `mainCheckDevCart` 0x800145AC; DLL 3 `animseq` 0x645C; DLL 210 `Sabre` 0xA670
# Bug: The game reads a mark from a development cartridge and clears its own memory when the
#   mark is missing, so the screen stays black.
# Now: The three places act as if the mark had been found.
# Seen: game
@core 800145AC-800145FC
    b          .L800145FC
     nop
@dll 3 6460-6464
    ori    $v0, $zero, 0x4C53
@dll 3 6468-646C
    ori    $t0, $zero, 0x4653
@dll 210 A674-A678
    ori    $v0, $zero, 0x4C53
@dll 210 A67C-A680
    ori    $t5, $zero, 0x4653

# Fix: Memory: every heap is tried
# Where: core `mmAlloc` 0x80016AA8
# Bug: The game has three heaps. A request of 4,500 bytes or more looked only in the first and second,
#   one of 1,024 or more only in the second and third, a smaller one only in the third. So a
#   request could fail while 100 KB lay free. No map was seen to get that far in normal play.
# Now: The order is the same, but the heaps that are left are tried too.
# Seen: code
@core 80016AA8-80016BB4
    addiu      $sp, $sp, -0x28
    sw         $s0, 0x18($sp)
    sw         $s1, 0x1C($sp)
    sw         $ra, 0x20($sp)
    or         $s0, $a0, $zero
    sw         $a1, 0x2C($sp)
    beqz       $s0, .Lmm_none
     sw        $a2, 0x30($sp)
    lui        $t6, %hi(osMemSize)
    lw         $t6, %lo(osMemSize)($t6)
    lui        $at, 0x80
    bne        $t6, $at, .Lmm_start
     addiu     $s1, $zero, 0x3
    # two bits per heap, the first in the lowest bits; 3 ends the list
    slti       $at, $s0, 0x400
    bnez       $at, .Lmm_start
     addiu     $s1, $zero, 0xC6
    slti       $at, $s0, 0x1194
    bnez       $at, .Lmm_start
     addiu     $s1, $zero, 0xC9
    addiu      $s1, $zero, 0xE4
.Lmm_start:
    lui        $t6, %hi(osMemSize)
    lw         $t6, %lo(osMemSize)($t6)
    lui        $at, 0x80
    beq        $t6, $at, .Lmm_next
     nop
    addiu      $s1, $zero, 0xC
.Lmm_next:
    andi       $a0, $s1, 0x3
    addiu      $at, $zero, 0x3
    beq        $a0, $at, .Lmm_none
     srl       $s1, $s1, 2
    or         $a1, $s0, $zero
    lw         $a2, 0x2C($sp)
    jal        mmAllocFromPool
     lw        $a3, 0x30($sp)
    beqz       $v0, .Lmm_next
     nop
    b          .Lmm_end
     nop
.Lmm_none:
    or         $v0, $zero, $zero
.Lmm_end:
    lw         $ra, 0x20($sp)
    lw         $s1, 0x1C($sp)
    lw         $s0, 0x18($sp)
    jr         $ra
     addiu     $sp, $sp, 0x28
