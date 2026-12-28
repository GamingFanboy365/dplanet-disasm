# Fix: No free scarabs on the D-pad
# Where: DLL 210 `Sabre_control` 0x9B4
# Bug: Holding up on the D-pad gives the hero a scarab in every picture. This was a help for testing.
# Now: The button does nothing.
# Seen: code
@dll 210 9B4-9E8

# Fix: Hurting ground works at one speed
# Where: DLL 210 `Sabre_updateStep` 0x150C, 0x15B0
# Bug: The time until ground of types 6 and 26 hurts again was counted twice when the game was slow:
#   at two frames per picture it hurt after half the time, at three after a third.
# Now: Every step takes off one, because the function already runs once per frame.
# Seen: code
@dll 210 150C-1510
    addiu  $t2, $zero, 0x1
@dll 210 15B0-15B4
    addiu  $t0, $zero, 0x1

# Fix: The first look at an item waits for the dark screen
# Where: DLL 210 `Sabre_stateCollectFirst` 0x163FC
# Bug: The code looked at the address of the function that says whether a fade is over and never
#   called it, so the scene could start while the screen was still fading.
# Now: The function is called.
# Seen: code
@dll 210 163FC-16404
    lw     $t9, 0x14($t7)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    beql   $v0, $zero, .L164C8

# Fix: Tricky's food is used up
# Where: DLL 211 `Tricky_stateFollow` 0x1BF4
# Bug: There are two food bags. Feeding Tricky from the second one never used it up and wrote its
#   count into the first.
# Now: The count goes back to the bag it came from.
# Seen: code
@dll 211 1BF4-1BF8
    lh     $a0, 0x2A($sp)

# Fix: Tricky starts where he stands
# Where: DLL 211 `Tricky_setup` 0x330
# Bug: The setup of Tricky does not call `objcollideReset`, as that of the other animals does. The old places of his feet and
#   body stay at 0, 0, 0, so his first step goes from the origin of the world to where he stands. Every face on the way is
#   collected, too many for the list in Diamond Bay (see "Too many collision faces at one place").
# Now: The call is there, and the old places are where he stands.
# Seen: accurate
@dll 211 330-334
    lw     $gp, 0x38($sp)
    lw     $t2, GOT_gDLL_objcollide($gp)
    lw     $a0, 0x70($sp)
    or     $a1, $s0, $zero
    lw     $t2, 0x0($t2)
    lw     $t3, 0x0($t2)
    lw     $t9, 0x20($t3)
    jalr   $t9
    nop
    lw     $gp, 0x38($sp)
