# Fix: A lost sound does not stop the game
# Where: core `osSyncPrintf` 0x800815D4
# Bug: The game has 32 places for playing sounds. When all are taken it writes a line to the port of the
#   development board and waits until the board has read it. Without the board that wait never ends.
# Now: The function returns at once; the sound is left out.
# Seen: accurate
@core 800815D4-800815DC
    jr         $ra
     nop

# Fix: Free memory starts empty
# Where: core `mmInit` 0x80016900
# Bug: The loop that fills the free memory at the start compares an address with a size and never runs.
#   Emulators start with zeros there, a console does not.
# Now: The loop runs up to the end of the memory and writes zeros.
# Seen: accurate
@core 80016900-80016944
    addiu      $sp, $sp, -0x28
    lui        $a1, %hi(osMemSize)
    sw         $ra, 0x14($sp)
    lw         $v1, %lo(osMemSize)($a1)
    lui        $a3, %hi(D_800D4370)
    addiu      $a3, $a3, %lo(D_800D4370)
    lui        $at, 0x8000
    addu       $t0, $v1, $at
    or         $v0, $a3, $zero
.Lmmi_loop:
    sw         $zero, 0x0($v0)
    sw         $zero, 0x4($v0)
    sw         $zero, 0x8($v0)
    addiu      $v0, $v0, 0x10
    bne        $v0, $t0, .Lmmi_loop
     sw        $zero, -0x4($v0)

# Fix: Two loads at the same time
# Where: core `fsReadRom` 0x8003734C
# Bug: The main program and the loading thread use the same request block and the same answer queue. When both
#   read from the cartridge at once, one read is lost or answered too early.
# Now: Each call has its own block and queue on its stack.
# Seen: code
@core 8003734C-80037418
    addiu      $sp, $sp, -0x70
    sw         $ra, 0x2C($sp)
    sw         $s0, 0x1C($sp)
    sw         $s1, 0x20($sp)
    sw         $s2, 0x24($sp)
    sw         $s3, 0x28($sp)
    or         $s3, $a0, $zero
    or         $s2, $a1, $zero
    or         $s1, $a2, $zero
    or         $a0, $s2, $zero
    jal        osInvalDCache
     or        $a1, $s1, $zero
    addiu      $a0, $sp, 0x48
    addiu      $a1, $sp, 0x60
    jal        osCreateMesgQueue
     addiu     $a2, $zero, 0x1
    blez       $s1, .Lfsr_done
     addiu     $s0, $zero, 0x5000
.Lfsr_loop:
    slt        $at, $s1, $s0
    beqz       $at, .Lfsr_size
     addiu     $a0, $sp, 0x30
    or         $s0, $s1, $zero
.Lfsr_size:
    or         $a1, $zero, $zero
    or         $a2, $zero, $zero
    or         $a3, $s3, $zero
    sw         $s2, 0x10($sp)
    sw         $s0, 0x14($sp)
    addiu      $t6, $sp, 0x48
    jal        osPiStartDma
     sw        $t6, 0x18($sp)
    addiu      $a0, $sp, 0x48
    addiu      $a1, $sp, 0x64
    jal        osRecvMesg
     addiu     $a2, $zero, 0x1
    subu       $s1, $s1, $s0
    addu       $s3, $s3, $s0
    bgtz       $s1, .Lfsr_loop
     addu      $s2, $s2, $s0
.Lfsr_done:
    lw         $ra, 0x2C($sp)
    lw         $s0, 0x1C($sp)
    lw         $s1, 0x20($sp)
    lw         $s2, 0x24($sp)
    lw         $s3, 0x28($sp)
    jr         $ra
     addiu     $sp, $sp, 0x70

# Fix: The save chip is recognised
# Where: DLL 31 `savegame`, savegameFlashReadId 0x7A0
# Bug: Before it reads the name of the save chip the game writes the buffer back to memory instead of marking it
#   as out of date. The processor can then see old bytes, take the wrong kind of chip and read saves from wrong places.
# Now: The buffer is marked as out of date.
# Seen: code
@dll 31 7A0-7A4
    lw     $t9, GOT_osInvalDCache($gp)

# Fix: No writing to the cartridge
# Where: core `mainWriteDevCart` 0x80014598
# Bug: The first thing the game does is to write to an address of the development cartridge.
# Now: It does not.
# Seen: game
@core 80014598-800145AC
    jr         $ra
     nop

# Fix: Numbers the console cannot calculate with
# Where: core exception handler, jump at 0x80080704; the new code lies in `__osRdbSend` 0x800826C0, which only a
#   development board needs
# Bug: The processor of the console stops at some calculations: with a number that is not valid or extremely small,
#   and when a number that is too large is turned into an integer. The game then shows its crash screen.
#   Most emulators go on.
# Now: The bad number is replaced and the calculation is done again: by zero, or for the change to an integer by
#   the smallest integer, which is what emulators on a PC give.
# Seen: accurate
@core 80080704-80080708
    bne        $t1, $t2, __osRdbSend
@core 800826C0-80082950
    addiu      $t2, $zero, 0x3C        # calculation error?
    bne        $t1, $t2, .Lfpx_fault
     lw        $t3, 0x11C($k0)
    bgez       $t0, .Lfpx_nodelay      # in the delay slot of a jump the instruction is the next one
     nop
    addiu      $t3, $t3, 0x4
.Lfpx_nodelay:
    lw         $t4, 0x0($t3)
    srl        $t5, $t4, 22
    addiu      $t6, $zero, 0x118       # COP1 with format S or D
    bne        $t5, $t6, .Lfpx_fault
     lui       $t6, 0xFFFC
    lw         $t5, 0x12C($k0)         # clear the causes, no more stops for invalid operations
    ori        $t6, $t6, 0x7F
    and        $t5, $t5, $t6
    sw         $t5, 0x12C($k0)
    andi       $t5, $t4, 0x38          # change to an integer: 08-0F, 24, 25
    xori       $t5, $t5, 0x8
    sltiu      $t9, $t5, 0x1
    andi       $t5, $t4, 0x3E
    xori       $t5, $t5, 0x24
    sltiu      $t5, $t5, 0x1
    or         $t9, $t9, $t5
    srl        $t5, $t4, 21
    andi       $t8, $t5, 0x1           # 1: format D
    andi       $t7, $t4, 0x3F          # 00-03 and 30-3F have a second operand
    addiu      $t7, $t7, -0x4
    sltiu      $t7, $t7, 0x2C
    xori       $t7, $t7, 0x1
    b          .Lfpx_operand
     srl       $t5, $t4, 11            # first operand
.Lfpx_second:
    srl        $t5, $t4, 16
    addiu      $t7, $zero, 0x0
.Lfpx_operand:
    andi       $t1, $t5, 0x1
    andi       $t5, $t5, 0x1E
    sll        $t5, $t5, 1
    beqz       $t1, .Lfpx_even
     sll       $t6, $t5, 1
    lw         $t6, 0xF4($k0)          # odd registers lie below the stack, see the next fix
    addiu      $t6, $t6, -0x174
    b          .Lfpx_place
     addu      $t5, $t5, $t6
.Lfpx_even:
    addu       $t5, $t6, $k0
.Lfpx_place:
    bnez       $t8, .Lfpx_double
     lw        $t6, 0x130($t5)
    lw         $t6, 0x134($t5)
    srl        $t6, $t6, 23
    andi       $t6, $t6, 0xFF
    beqz       $t6, .Lfpx_zero
     addiu     $t1, $zero, 0xFF
    beq        $t6, $t1, .Lfpx_bad
     sltiu     $t1, $t6, 0x9E
    beqz       $t1, .Lfpx_large
     nop
    b          .Lfpx_next
     nop
.Lfpx_double:
    srl        $t6, $t6, 20
    andi       $t6, $t6, 0x7FF
    beqz       $t6, .Lfpx_zero
     addiu     $t1, $zero, 0x7FF
    beq        $t6, $t1, .Lfpx_bad
     sltiu     $t1, $t6, 0x41E
    beqz       $t1, .Lfpx_large
     nop
    b          .Lfpx_next
     nop
.Lfpx_large:
    beqz       $t9, .Lfpx_next
     nop
.Lfpx_bad:
    beqz       $t9, .Lfpx_zero
     nop
    beqz       $t8, .Lfpx_store
     lui       $t6, 0xCF00             # -2147483648 as S
    lui        $t6, 0xC1E0             # and as D
    sw         $zero, 0x134($t5)
    b          .Lfpx_next
     sw        $t6, 0x130($t5)
.Lfpx_zero:
    beqz       $t8, .Lfpx_store
     or        $t6, $zero, $zero
    b          .Lfpx_next
     sd        $zero, 0x130($t5)
.Lfpx_store:
    sw         $t6, 0x134($t5)
.Lfpx_next:
    bnez       $t7, .Lfpx_second
     nop
    lui        $t9, 0x8008
    addiu      $t9, $t9, 0x09EC        # back into the thread
    jr         $t9
     nop
.Lfpx_fault:
    lui        $t9, 0x8008
    addiu      $t9, $t9, 0x0A04
    jr         $t9
     nop

# Fix: Magic walls without a sidekick
# Where: DLL 398 `CFMagicWall_control` 0xE4 (CloudRunner Fortress)
# Bug: The wall measures its distance to the sidekick also when there is none, and the game crashes.
# Now: Only the player counts then.
# Seen: accurate
@dll 398 E4-E8
    lw     $gp, 0x18($sp)
    beqz   $v0, .L160
    lwc1   $f2, 0x28($sp)

# Fix: The picture after the last boss
# Where: DLL 702 `KT_Rex_logicDead` 0x2E00
# Bug: The game goes back to the start map but does not ask for the start menu, as the game over screen does. The
#   picture stays black for ever.
# Now: The logos and the title follow.
# Seen: accurate, with a jump instead of the fight
@dll 702 2E00-2E08
    lw     $gp, 0x18($sp)
    lui    $t9, 0x8001                 # menuRequest
    addiu  $t9, $t9, -0xBFC
    jalr   $t9
    addiu  $a0, $zero, 0x2
    lw     $v0, 0x20($sp)
    lw     $a2, 0x24($sp)

# Fix: Two programs share the odd floating point registers
# Where: core exception handler 0x80080690 and `__osDispatchThread` 0x80080D9C; the new code lies in `osMotorInit`
#   0x8007E394, which is never used
# Bug: The game switches the processor to 32 floating point registers (osCreateThread, status 0x0400FF03), and the
#   hand-written functions for matrices, animation and distances use all of them. When a program is interrupted, only the 16
#   even ones are kept. The loading program and the sound program have a higher priority than the game and also use odd
#   ones, so a joint or a distance the game is just working on can get a wrong value for one picture.
# Now: The odd ones are kept too, below the stack of the interrupted program.
# Seen: code
@core 80080690-80080694
    j          osMotorInit
@core 80080D9C-80080DA0
    j          osMotorInit + 0x6C
@core 8007E394-8007E4F0
    sdc1       $f28, 0x1A0($k0)
    mfc0       $t0, $13
    andi       $t0, $t0, 0x7C
    beqz       $t0, .Lodd_save         # an interrupt
     addiu     $t1, $zero, 0x3C
    bne        $t0, $t1, .Lodd_back    # or a calculation error
     nop
.Lodd_save:
    lw         $t0, 0xF4($k0)
    swc1       $f1, -0x40($t0)
    swc1       $f3, -0x3C($t0)
    swc1       $f5, -0x38($t0)
    swc1       $f7, -0x34($t0)
    swc1       $f9, -0x30($t0)
    swc1       $f11, -0x2C($t0)
    swc1       $f13, -0x28($t0)
    swc1       $f15, -0x24($t0)
    swc1       $f17, -0x20($t0)
    swc1       $f19, -0x1C($t0)
    swc1       $f21, -0x18($t0)
    swc1       $f23, -0x14($t0)
    swc1       $f25, -0x10($t0)
    swc1       $f27, -0xC($t0)
    swc1       $f29, -0x8($t0)
    swc1       $f31, -0x4($t0)
.Lodd_back:
    j          0x80080698
     nop
    nop                                # osMotorInit + 0x6C
    ldc1       $f28, 0x1A0($k0)
    lwc1       $f1, -0x40($sp)
    lwc1       $f3, -0x3C($sp)
    lwc1       $f5, -0x38($sp)
    lwc1       $f7, -0x34($sp)
    lwc1       $f9, -0x30($sp)
    lwc1       $f11, -0x2C($sp)
    lwc1       $f13, -0x28($sp)
    lwc1       $f15, -0x24($sp)
    lwc1       $f17, -0x20($sp)
    lwc1       $f19, -0x1C($sp)
    lwc1       $f21, -0x18($sp)
    lwc1       $f23, -0x14($sp)
    lwc1       $f25, -0x10($sp)
    lwc1       $f27, -0xC($sp)
    lwc1       $f29, -0x8($sp)
    lwc1       $f31, -0x4($sp)
    j          0x80080DA4
     nop

# Fix: Too many collision faces at one place
# Where: core `hitTrackInit` 0x80053318, `hitTrackCollect` 0x80053804, end of a face in `hitTrackCollectBlocks`
#   0x8005464C and `hitTrackCollectModel` 0x80054D6C; the new code lies in `rdbPutString` 0x800813BC, which nothing
#   needs after the fix "A lost sound does not stop the game"
# Bug: The list of the faces near a character has room for 250. The end of the list is stored (0x800BB260) but never
#   looked at. Loading a saved game in Diamond Bay with Tricky stops the console: `Tricky_setup` does not call
#   `objcollideReset`, so in his first frame he is moved from the origin of the world to his place, and 274 faces are
#   found on the way. They are written over the list of the walls behind it, whose numbers are then not valid. Most
#   emulators do not notice that. Coming from another map through a warp without Tricky did not stop it.
# Now: Room for 500, and more than that are left out.
# Seen: accurate
@core 8005331C-80053320
     addiu     $a0, $zero, 0x6590
@core 80053804-80053808
    addiu      $t8, $s1, 0x6590
@core 8005464C-80054664
    addu       $t6, $t7, $s4
    lw         $t9, 0x4($t6)
    andi       $t8, $t9, 0x1
    or         $t7, $t8, $t0
    j          rdbPutString
     sb        $t7, 0x2F($s2)
@core 80054D6C-80054D7C
    addiu      $t8, $zero, 0x1
    sb         $t1, 0x30($s2)
    j          rdbPutString + 0x20
     sb        $t8, 0x2F($s2)
@core 800813BC-80081420
    lui        $at, %hi(D_800BB260)    # from the ground
    lw         $at, %lo(D_800BB260)($at)
    addiu      $s2, $s2, 0x34
    bne        $s2, $at, .Lfaces_room1
     nop
    addiu      $s2, $s2, -0x34         # full: the next face takes the place of this one
.Lfaces_room1:
    j          0x80054664
     nop
    lui        $at, %hi(D_800BB260)    # from an object
    lw         $at, %lo(D_800BB260)($at)
    addiu      $s2, $s2, 0x34
    bne        $s2, $at, .Lfaces_room2
     nop
    addiu      $s2, $s2, -0x34
.Lfaces_room2:
    j          0x80054D7C
     nop

# Fix: Objects whose own map is empty
# Where: core `mapScanRecords` 0x80046010
# Bug: Some objects carry a small map with objects. Two of these maps are empty (91, the flat rock of the boss Drakor, and
#   95, the column of the Kamerian). For an empty map the length of the list was not set, and the length of the object
#   before it was used: the game read whatever was in memory as a list of objects. The console stops there.
# Now: The length is 0.
# Seen: accurate
@core 80046010-80046014
    nop

# Fix: The wall crawler ends its leap, the lamps of the ship swing
# Where: DLL 219 `WallCrawler_statePounce` 0x1080; DLL 331 `CFTreasureChest_shared_control` 0x1BF8 (object SB_Lamp)
# Bug: These two places calculate with 64-bit numbers and put the upper half into an odd register. The game runs with 32
#   separate registers, so the number becomes 0: the speed of the leap is compared with 0 and not with 0.25, and the lamps
#   do not turn against the camera by 1.5 times its angle.
# Now: 32-bit numbers.
# Seen: code
@dll 219 1080-1094
    lui    $at, 0x3E80
    mtc1   $at, $f6
    nop
    c.lt.s $f2, $f6
    nop
@dll 331 1BF8-1C18
    lui    $at, 0x3FC0
    negu   $t4, $t1
    mtc1   $t4, $f10
    mtc1   $at, $f16
    cvt.s.w $f4, $f10
    mul.s  $f18, $f4, $f16
    nop
    trunc.w.s $f8, $f18
