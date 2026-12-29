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
# Rare's newer animseq and player do not look at the cartridge any more
@disc 3 none
@dll 210 A674-A678
    ori    $v0, $zero, 0x4C53
@dll 210 A67C-A680
    ori    $t5, $zero, 0x4653
@disc 210 none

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

# Fix: The picture fades out before a warp
# Where: core `mapWarp` 0x8004D1D4, `mapWarpUpdate` 0x8004D3C4
# Bug: A warp with a fade starts the fade and then waits for its end. The question "is the fade at its end" was
#   asked in the same frame, when the answer still belonged to the fade before. So the place changed
#   at once with a hard cut, and only then the screen went black and came back.
# Now: The question is asked from the next frame on. A warp that is under way is not started again.
# Seen: game
@core 8004D1D4-8004D268
    lui    $a2, %hi(0x800B4A58)
    lb     $a2, %lo(0x800B4A58)($a2)
    bnez   $a2, .Lwarp_under_way
    sll    $a2, $a0, 4
    addiu  $sp, $sp, -0x20
    sw     $ra, 0x14($sp)
    sw     $a0, 0x20($sp)
    sw     $a1, 0x24($sp)
    lui    $a0, %hi(0x800B9724)
    lw     $a0, %lo(0x800B9724)($a0)
    addiu  $a1, $zero, 0x1E
    addiu  $a3, $zero, 0x10
    jal    queueReadFilePart
    sw     $a0, 0x1C($sp)
    lw     $a0, 0x1C($sp)
    lui    $v0, %hi(0x800B4A60)
    addiu  $v0, $v0, %lo(0x800B4A60)
    lw     $t4, 0x0($a0)
    lw     $t5, 0x4($a0)
    lw     $t6, 0x8($a0)
    lw     $t7, 0xC($a0)
    sw     $t4, 0x0($v0)
    sw     $t5, 0x4($v0)
    sw     $t6, 0x8($v0)
    sw     $t7, 0xC($v0)
    lw     $t8, 0x20($sp)
    lb     $t1, 0x27($sp)
    sh     $t8, -0x4($v0)
    sb     $t1, -0x7($v0)
    addiu  $t9, $zero, 0x1
    beqz   $t1, .L8004D288
    sb     $t9, -0x8($v0)
    addiu  $t9, $zero, -0x1
    sb     $t9, -0x8($v0)
    lui    $t2, %hi(gDLL_screenfade)
@core 8004D320-8004D324
.Lwarp_under_way:
    jr     $ra
@core 8004D3C4-8004D404
    lui    $v1, %hi(0x800B4A58)
    lb     $t7, %lo(0x800B4A58)($v1)
    subu   $t6, $zero, $t7
    blezl  $t7, .L8004D460
    sb     $t6, %lo(0x800B4A58)($v1)
    lui    $t8, %hi(gDLL_screenfade)
    lw     $t8, %lo(gDLL_screenfade)($t8)
    lw     $t0, 0x0($t8)
    lw     $t9, 0x14($t0)
    jalr   $t9
    sw     $a2, 0x1C($sp)
    bnez   $v0, .L8004D404
    lw     $a2, 0x1C($sp)
    lui    $t1, %hi(0x800B4A59)
    lb     $t1, %lo(0x800B4A59)($t1)
    bnez   $t1, .L8004D460

# Fix: Memory: one thread at a time
# Where: core `interruptsDisable` 0x80014E70, `interruptsEnable` 0x80014E9C; `mmAllocFromPool` 0x8001705C
# Bug: The heap and the loading queue are guarded by a pair of functions that do nothing, because the byte that
#   switches them on is never set. The loading thread can run in the middle of an allocation of the main
#   thread and damage the lists. When no block was free, the guard was not even released.
# Now: The pair raises the priority of the thread that is inside above that of the others that use the heap, and sets
#   it back. Interrupts and sound go on.
# Seen: code
@core 80014E70-80014E9C
    lui    $a0, %hi(0x80097EE0)
    lw     $a0, %lo(0x80097EE0)($a0)
    addiu  $sp, $sp, -0x20
    sw     $ra, 0x14($sp)
    lw     $v0, 0x4($a0)
    addiu  $a1, $zero, 0xD
    jal    0x8007CE90
    sw     $v0, 0x18($sp)
    lw     $ra, 0x14($sp)
    b      .Llock_end
    lw     $v0, 0x18($sp)
@core 80014E9C-80014EC4
    or     $a1, $a0, $zero
    j      0x8007CE90
    or     $a0, $zero, $zero
.Llock_end:
    jr     $ra
    addiu  $sp, $sp, 0x20
@core 8001705C-80017068
    jal    0x80014E9C
    lw     $a0, 0x38($sp)
    or     $v0, $zero, $zero

# Fix: Unpacking: one thread at a time
# Where: core `rzipUncompress` 0x8003A4B4
# Bug: The unpacker keeps its places in the packed and the unpacked data in global variables, and both the main thread
#   and the loading thread use it. When one interrupts the other in the middle of a file, the rest of that file becomes
#   garbage.
# Now: The guard of the heap (see above) holds for the unpacker too.
# Seen: code
@core 8003A4B4-8003A534
    addiu  $sp, $sp, -0x20
    sw     $ra, 0x1C($sp)
    sw     $s0, 0x18($sp)
    sw     $a0, 0x20($sp)
    jal    0x80014E70
    sw     $a1, 0x24($sp)
    sw     $v0, 0x14($sp)
    lw     $t6, 0x20($sp)
    lw     $s0, 0x24($sp)
    addiu  $t7, $t6, 0x5
    lui    $at, %hi(0x800918B8)
    sw     $t7, %lo(0x800918B8)($at)
    lui    $at, %hi(0x800918BC)
    sw     $s0, %lo(0x800918BC)($at)
    lui    $at, %hi(0x800B4934)
    sw     $zero, %lo(0x800B4934)($at)
    lui    $at, %hi(0x800B4930)
    sw     $zero, %lo(0x800B4930)($at)
.Lunpack_next:
    jal    rzipInflateBlock
    nop
    bnez   $v0, .Lunpack_next
    nop
    jal    0x80014E9C
    lw     $a0, 0x14($sp)
    or     $v0, $s0, $zero
    lw     $ra, 0x1C($sp)
    lw     $s0, 0x18($sp)
    jr     $ra
    addiu  $sp, $sp, 0x20

# Fix: A scene goes on without an actor that has no memory
# Where: DLL 3 `animseqPlay` 0x8C18, 0x8DE0
# Bug: A scene makes its actors when it starts. When the memory is full there is no actor, but his state was written all
#   the same, at address 0. No map was seen to fill the memory in normal play; a test that kept the picture of the
#   game select screen in memory did it.
# Now: The actor is left out.
# Seen: code
@dll 3 8C18-8C1C
    beqz   $v0, .L8F50
    or     $a0, $v0, $zero
@dll 3 8DE0-8DF4
    lw     $gp, 0x30($sp)
    lwc1   $f2, 0x5C($sp)
    lwc1   $f12, 0x54($sp)
    lwc1   $f14, 0x58($sp)
    beqz   $v0, .L8F50
    nop
    lw     $a0, 0xB8($v0)
@disc 3 8C08-8C0C
    beqz   $v0, .L8F40
    or     $a0, $v0, $zero
@disc 3 8DD0-8DE4
    lw     $gp, 0x30($sp)
    lwc1   $f2, 0x5C($sp)
    lwc1   $f12, 0x54($sp)
    lwc1   $f14, 0x58($sp)
    beqz   $v0, .L8F40
    nop
    lw     $a0, 0xB8($v0)

# Fix: The list of memory to be freed later can no longer run over
# Where: core `mmFreeQueue` 0x800175D4
# Bug: The list has room for 420 blocks and nobody checked it. The next blocks overwrite the counter of the list
#   and the pointer to the table of loaded models behind it; the game then crashes in `ModFreeModel`.
# Now: When the list is full the block is freed at once.
# Seen: code
@core 800175D4-80017610
    lui    $a1, %hi(D_800B1798)
    lh     $v0, %lo(D_800B1798)($a1)
    lui    $v1, %hi(D_800B0A78)
    slti   $at, $v0, 420
    beqz   $at, mmFreeNow
     sll   $t6, $v0, 3
    addu   $v1, $v1, $t6
    sw     $a0, %lo(D_800B0A78)($v1)
    lui    $t8, %hi(D_800B179C)
    lw     $t8, %lo(D_800B179C)($t8)
    addiu  $t9, $v0, 0x1
    sh     $t9, %lo(D_800B1798)($a1)
    jr     $ra
     sb    $t8, %lo(D_800B0A78+4)($v1)

# Fix: A picture that finds no room is loaded again after a clean-up
# Where: core `texLoad` 0x8003CD7C, new code in `animUnpackBits` 0x800204FC
# Bug: Memory that is given back stays taken for two more frames, because the graphics chip may still read it. The
#   background of the name screen needs 614 KB in one piece, and so does that of the game select screen before it.
#   After playing for a while there is only one such piece. The second picture is then missing, and drawing a
#   picture that is not there divides by zero: the console stops when a new game is started.
# Now: When a picture finds no room, the game waits for the graphics chip, frees at once what is waiting to be freed
#   and tries again.
# Seen: game
@core 8003CD7C-8003CDA8
    addiu  $sp, $sp, -0x20
    sw     $ra, 0x14($sp)
    or     $a1, $a0, $zero
    sw     $a1, 0x18($sp)
    sw     $zero, 0x1C($sp)
    jal    queueLoadTexture
     addiu $a0, $sp, 0x1C
    j      animUnpackBits
     nop
    nop
    nop
@core 800204FC-80020540
    lw     $v0, 0x1C($sp)
    bnez   $v0, .Ltex_done
     nop
    jal    rcpWaitGfxTask
     nop
    jal    mmFreeTimer
     or    $a0, $zero, $zero
    jal    mmFreeTimer
     addiu $a0, $zero, 0x2
    lw     $a1, 0x18($sp)
    jal    queueLoadTexture
     addiu $a0, $sp, 0x1C
    lw     $v0, 0x1C($sp)
.Ltex_done:
    lw     $ra, 0x14($sp)
    jr     $ra
     addiu $sp, $sp, 0x20
    nop

# Fix: Enough room for the shadows of many objects
# Where: core `shadowInit` 0x8004D484
# Bug: Drawn shadows use six buffers in one piece of memory. It is 0x8020 bytes long, but the last buffer starts at 0x76C0
#   and may hold 0x1900 bytes, so 0x8FC0 are needed. With more than 150 shadow corners on the screen, in every
#   other picture, the rest is written over the drawing commands of the simple shadows. The graphics chip then
#   gets corners for commands: it can hang or draw into any place in memory. Seen on the ground floor of Dragon Rock
#   with a crowd of creatures.
# Now: The piece is as long as its buffers.
# Seen: game
@core 8004D484-8004D488
    ori    $a0, $zero, 0x8FC0

# Fix: Enough room for the sound commands of a crowd
# Where: core `amInit` 0x80011940
# Bug: For every picture the game writes a list of commands for sound. Each of the two buffers has room for 2,048
#   commands, and nothing checks this. 32 sounds at once and the music need more: 2,063 were counted on the ground
#   floor of Dragon Rock. The rest is written over whatever lies behind, there the program of the
#   health display, and the game crashes in the next picture.
# Now: Room for 4,096 commands. The most seen were 2,158, with 59 voices; the game plays at most 72.
# Seen: game
@core 80011940-80011944
    ori    $t9, $zero, 0x8000
