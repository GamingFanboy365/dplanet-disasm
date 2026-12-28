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
