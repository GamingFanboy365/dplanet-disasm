# Fix: Sabre no longer falls out of the world after the first boss
# Where: DLL 325 `Trigger_updatePlane` 0x25E0
# Bug: In the scene after Galdon the avalanche throws Sabre through a doorway that switches to the layer of
#   the world above. There is no map there, so everything is unloaded and he falls to his death.
# Now: A doorway does nothing when the layer it leads to has no map at that place.
# Seen: game
@dll 325 25E0-25F8
    sw     $a0, 0x88($sp)
    sw     $a1, 0x8C($sp)
    sw     $a2, 0x90($sp)
    lw     $t9, GOT_text($gp)
    addiu  $t9, $t9, %lo(Trigger_hasLayer)
    jalr   $t9
    nop
    beqz   $v0, .L25FC
    lw     $gp, 0x18($sp)
    lw     $a0, 0x88($sp)
    lw     $a1, 0x8C($sp)
    lw     $a2, 0x90($sp)
    lwc1   $f8, 0x7C($sp)
    trunc.w.s $f10, $f8
    lw     $t9, GOT_text($gp)
    mfc1   $a3, $f10
    addiu  $t9, $t9, %lo(Trigger_runCommands)
    jalr   $t9
    nop
@dll 325 append

# does the layer exist that the doorway leads to? 1 also when it is no such doorway
glabel Trigger_hasLayer
    lw     $t0, 0x4C($a0)
    addiu  $t1, $zero, 0x8
    addiu  $t3, $zero, 0x1
    beq    $a2, $t3, .Llayer_next
    addiu  $t4, $zero, 0x1
    addiu  $t4, $zero, 0x2
.Llayer_next:
    lbu    $t2, 0x19($t0)
    addiu  $t3, $zero, 0x20
    bne    $t2, $t3, .Llayer_step
    lbu    $t5, 0x18($t0)
    and    $t5, $t5, $t4
    bnez   $t5, .Llayer_found
    nop
.Llayer_step:
    addiu  $t1, $t1, -0x1
    bnez   $t1, .Llayer_next
    addiu  $t0, $t0, 0x4
    jr     $ra
    addiu  $v0, $zero, 0x1
.Llayer_found:
    addiu  $sp, $sp, -0x20
    sw     $ra, 0x1C($sp)
    # place 2 in the core's list is one layer down, place 3 one up
    lbu    $t5, 0x1A($t0)
    bnez   $t5, .Llayer_down
    addiu  $a2, $zero, 0x2
    addiu  $a2, $zero, 0x3
.Llayer_down:
    lw     $t0, 0xB8($a0)
    lui    $at, 0x4420
    mtc1   $at, $f4
    lwc1   $f6, 0x2C($t0)
    div.s  $f6, $f6, $f4
    floor.w.s $f6, $f6
    mfc1   $a0, $f6
    lwc1   $f8, 0x34($t0)
    div.s  $f8, $f8, $f4
    floor.w.s $f8, $f8
    mfc1   $a1, $f8
    # core mapFindAt(cell x, cell z, place in the list): number of the map or -1
    lui    $t9, 0x8004
    ori    $t9, $t9, 0x5DC0
    jalr   $t9
    nop
    nor    $v0, $v0, $zero
    sltu   $v0, $zero, $v0
    lw     $ra, 0x1C($sp)
    jr     $ra
    addiu  $sp, $sp, 0x20


# Fix: The first boss gives the first spellstone
# Where: DLL 565 `DIM_Boss_seqCallback` 0x0EB0
# Bug: Nothing in the game sets bit 0x123, the first spellstone. The boss here clears a bit whose number is
#   always -1, so the call does nothing. Only a test aid in the Volcano Force Point gives the stone.
# Now: The boss sets bit 0x123.
# Seen: game
@dll 565 0EB0-0EB8
    addiu  $a0, $zero, 0x123
    addiu  $a1, $zero, 0x1

# Fix: The Volcano Force Point knows which visit it is
# Where: DLL 619 `VFP_LevelContro_setup` 0x005C
# Bug: The act of the temple is set to 1 on every visit, so the ways for the third and fifth stone
#   (acts 2 and 3) are never there.
# Now: The act is 1, plus one for each stone already placed there (bits 0x877 and 0x878).
# Seen: game
@dll 619 0058-0060
    addiu  $a0, $zero, 0x877
    lw     $t9, GOT_bitTableGet($gp)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    sw     $v0, 0x18($sp)
    addiu  $a0, $zero, 0x878
    lw     $t9, GOT_bitTableGet($gp)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    lw     $a1, 0x18($sp)
    sltu   $a1, $zero, $a1
    sltu   $v0, $zero, $v0
    addu   $a1, $a1, $v0
    addiu  $a1, $a1, 0x1
    lb     $a0, 0xAC($s0)

# Fix: The game goes on after the T. rex
# Where: DLL 702 `KT_Rex_logicDead` 0x2DCC
# Bug: When the T. rex is beaten the game goes back to the title screen. The scene in which Sabre takes the
#   third spellstone is in the ROM, but nothing starts it.
# Now: The boss sets bit 0x820, which starts that scene (a change to the data goes with this), and gives the
#   stone, bit 0x83B.
# Seen: game
@dll 702 2DCC-2E00
    sw     $a2, 0x24($sp)
    addiu  $a0, $zero, 0x820
    lw     $t9, GOT_bitTableSet($gp)
    jalr   $t9
    addiu  $a1, $zero, 0x1
    lw     $gp, 0x18($sp)
    addiu  $a0, $zero, 0x83B
    lw     $t9, GOT_bitTableSet($gp)
    jalr   $t9
    addiu  $a1, $zero, 0x1

# Fix: The second visit to the Walled City
# Where: DLL 779 `WCLevelControl_setup` 0x0070
# Bug: Act 2 of the city, with the sun stone and the moon stone, is never set, and nothing sets the bits of
#   the two gates to the temples (0x814 and 0x815).
# Now: When the third spirit is home (bit 0x317) the city is in act 2 and both gates open.
# Seen: game
@dll 779 0070-0074
    lw     $gp, 0x18($sp)
    addiu  $a0, $zero, 0x317
    lw     $t9, GOT_bitTableGet($gp)
    jalr   $t9
    nop
    lw     $gp, 0x18($sp)
    beqz   $v0, .Lstory_act1
    addiu  $a0, $zero, 0x814
    lw     $t9, GOT_bitTableSet($gp)
    jalr   $t9
    addiu  $a1, $zero, 0x1
    lw     $gp, 0x18($sp)
    addiu  $a0, $zero, 0x815
    lw     $t9, GOT_bitTableSet($gp)
    jalr   $t9
    addiu  $a1, $zero, 0x1
    lw     $gp, 0x18($sp)
    lw     $t0, 0x20($sp)
    addiu  $a1, $zero, 0x2
    lb     $a0, 0xAC($t0)
    lw     $t6, GOT_gDLL_gameplay($gp)
    lw     $t6, 0x0($t6)
    lw     $t7, 0x0($t6)
    lw     $t9, 0x44($t7)
    jalr   $t9
    nop
    lw     $gp, 0x18($sp)
.Lstory_act1:

# Fix: The Kamerian Dragon can be beaten
# Where: DLL 707 `KamerianBoss_control` 0x1BB4, 0x1BC4
# Bug: Each hit takes one from its strength (10 at the start), but nobody asks if it is 0. The next hit makes
#   it 255.
# Now: At 0 the dragon stops its attacks and bit 0x4D7 starts the talk with Drakor, which is in the ROM.
# Seen: game
@dll 707 1BB4-1BB8
    sw     $t0, 0x0($s4)
    sll    $t1, $t0, 15
    srl    $t1, $t1, 24
    bnez   $t1, .L1BB8
    addiu  $a0, $zero, 0x4D7
    # core bitTableSet
    lui    $t9, 0x8001
    ori    $t9, $t9, 0x4670
    jalr   $t9
    addiu  $a1, $zero, 0x1
    lw     $gp, 0x68($sp)
@dll 707 1BC4-1BC8
    lw     $v0, 0x0($s4)
    sll    $t1, $v0, 15
    srl    $t1, $t1, 24
    beqz   $t1, .L1C5C
    nop

# Fix: The end of the game
# Where: DLL 692 `BossDrakorLevel_control` 0x0140, DLL 78 `menuCreditsUpdate` 0x0550
# Bug: After Drakor's last words nothing happens. The credits (menu 15) are complete, but nothing shows them,
#   and after the last page they stay for ever.
# Now: Drakor's end scene leads to the credits, with Warlock Mountain behind them, and these to the first
#   screen.
# Seen: game
@dll 692 00BC-00C0
    lw     $s1, 0xB8($s0)
    # core bitTableGet
    lui    $t9, 0x8001
    ori    $t9, $t9, 0x47EC
    jalr   $t9
    addiu  $a0, $zero, 0x7AF
    beqz   $v0, .Lstory_fight
    lw     $gp, 0x20($sp)
    addiu  $a0, $zero, 0x7AF
    lw     $t9, GOT_bitTableSet($gp)
    jalr   $t9
    or     $a1, $zero, $zero
    # core menuRequest
    lui    $t9, 0x8001
    addiu  $t9, $t9, -0xBFC
    jalr   $t9
    addiu  $a0, $zero, 0xF
    # core mapWarp: Warlock Mountain, so that the fight does not start again behind the credits
    addiu  $a0, $zero, 0x48
    lui    $t9, 0x8005
    addiu  $t9, $t9, -0x2E2C
    jalr   $t9
    addiu  $a1, $zero, 0x1
    lw     $gp, 0x20($sp)
.Lstory_fight:
@dll 078 0550-0554
    lw     $a3, GOT_bss($gp)
    addiu  $a3, $a3, %lo(bss_4)
    lbu    $v1, 0x0($a3)
    addiu  $at, $zero, 0xA
    bne    $v1, $at, .Lstory_done
    addiu  $v1, $v1, 0x1
    sb     $v1, 0x0($a3)
    addiu  $sp, $sp, -0x18
    sw     $ra, 0x14($sp)
    # core mainReturnToTitle
    lui    $t9, 0x8001
    ori    $t9, $t9, 0x3FB4
    jalr   $t9
    nop
    # core menuRequest: the first screen, as after "game over"
    lui    $t9, 0x8001
    addiu  $t9, $t9, -0xBFC
    jalr   $t9
    addiu  $a0, $zero, 0x2
    lw     $ra, 0x14($sp)
    addiu  $sp, $sp, 0x18
.Lstory_done:
    or     $v0, $zero, $zero

# Fix: Picking up a key item does not crash the game
# Where: DLL 272 `CFPrisonKey_control` 0x93C
# Bug: The first time an item is picked up a scene shows it. The object to show stands in the item's definition,
#   but only the alpine root, Tricky's ball and the meat have one. For all others it is 0, and object 0 is Sabre
#   himself: the scene tries to make a second player, does not get it and the game crashes. So the keys, gears and
#   roots of the DarkIce Mines, the gold of Cape Claw, the tyrannosaur teeth, sun and moon stone, ... could
#   not be picked up.
# Now: An item without an object for the scene is picked up at once, as the game does with items seen before
#   (bit 0x95 is always set).
# Seen: game
@dll 272 0938-0940
    lh     $a0, 0x6($t2)
    bnez   $a0, .LpickScene
    sw     $a3, 0x40($sp)
    blez   $a3, .LpickPlain
    addiu  $t0, $zero, 0x95
    # the item has a bit of its own for this, that others wait for: set it here, then it is no longer the first time
    lw     $t9, GOT_bitTableSet($gp)
    or     $a0, $a3, $zero
    jalr   $t9
    addiu  $a1, $zero, 0x1
    lw     $gp, 0x28($sp)
    b      .LpickReady
    nop
.LpickPlain:
    sw     $t0, 0x40($sp)
.LpickReady:
    lw     $t3, GOT_gDLL_animseq($gp)
    or     $a0, $zero, $zero
    or     $a1, $zero, $zero
    lw     $t3, 0x0($t3)
.LpickScene:
# Rare's newer key item is the same but for one line that is lost: the number of its bit for the player is never set
@disc 272 rom

# Fix: The SwapStone takes the third and fourth spirit to their places
# Where: DLL 515 `SHswapstone_seqCallback` 0x082C, 0x0890
# Bug: Whoever comes with a spirit is always sent to act 2 (Krystal) or 3 (Sabre) of Warlock Mountain. There only
#   the places of the first and second spirit are open. The shrine had already set the right act, 4 or 5; after the
#   way through the SwapStone the third or fourth spirit can not be given back any more.
# Now: Spirit 4 goes to act 4, spirit 8 to act 5.
# Seen: game
@dll 515 082C-0838
    lw     $gp, 0x28($sp)
    lw     $t9, GOT_text($gp)
    addiu  $t9, $t9, %lo(SHswapstone_getSpirit)
    jalr   $t9
    nop
    lw     $gp, 0x28($sp)
    addiu  $a1, $zero, 0x3
    addiu  $at, $zero, 0x8
    bne    $v0, $at, .LsabreAct
    nop
    addiu  $a1, $zero, 0x5
.LsabreAct:
    lw     $t0, 0x0($s0)
    addiu  $a0, $zero, 0xB
@dll 515 083C-0840
    nop
@dll 515 0890-089C
    lw     $gp, 0x28($sp)
    lw     $t9, GOT_text($gp)
    addiu  $t9, $t9, %lo(SHswapstone_getSpirit)
    jalr   $t9
    nop
    lw     $gp, 0x28($sp)
    addiu  $a1, $zero, 0x2
    addiu  $at, $zero, 0x4
    bne    $v0, $at, .LkrystalAct
    nop
    addiu  $a1, $zero, 0x4
.LkrystalAct:
    lw     $t6, 0x0($s0)
    addiu  $a0, $zero, 0xB
@dll 515 08A0-08A4
    nop
