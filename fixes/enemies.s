# Fix: The swoop bird aims at its path
# Where: DLL 235 `Swoop_flyAlongCurve` 0x1520
# Bug: The distance on the ground was the root of dx * dx * dz * dz.
# Now: It is the root of dx * dx + dz * dz.
# Seen: code
@dll 235 1520-1538
    mul.s  $f10, $f0, $f0
    sb     $zero, 0x8B($s1)
    lw     $t9, GOT_sqrtf($gp)
    mul.s  $f16, $f14, $f14
    nop
    add.s  $f12, $f10, $f16

# Fix: The Kamerian dragon loses energy only from real hits
# Where: DLL 707 `KamerianBoss_control` 0x1B8C
# Bug: Hits on a part that is still closed ran on into the code that takes energy away, and the energy
#   could fall below nothing and become full again.
# Now: Such hits end there, and at nothing it stops.
# Seen: code
@dll 707 1B8C-1B90
    b      .L1BB8
    lw     $gp, 0x68($sp)
@dll 707 1B9C-1BA0
    beqz   $t4, .L1BB8
    addiu  $t3, $t4, -0x1

# Fix: No crash without a sidekick or before the player is there
# Where: DLL 243 `Lunaimar_updateActive` 0xD00 (Moon Mountain Pass); DLL 393 `CFSlideDoor1_setup` 0xB8 (CloudRunner
#   Fortress); DLL 223 `CannonClaw_control` 0x120
# Bug: Lunaimar measures the distance to the sidekick, and the gunner of the cannon in DarkIce Mines tells the
#   sidekick that he was hit, also when there is none. The sliding door measures the distance to the player while the map is loaded, when he is not made yet. Each
#   of them then reads from an address near 0: a crash.
# Now: Lunaimar goes for the player, nobody is told, and the door starts closed.
# Seen: game, the gunner in the code only
@dll 243 D00-D04
    beqz   $s1, .LDC4
    nop
    lwc1   $f4, 0x18($s0)
@dll 393 B8-BC
    lw     $a2, 0x28($sp)
    lw     $t3, 0x24($sp)
    beqz   $v0, .LF8
    sb     $zero, 0x0($t3)
# Rare's newer door does not look for the player while the map is loaded
@disc 393 none
@dll 223 120-128
    lw     $a0, 0x20($sp)
    beqz   $a0, .L148
    lw     $gp, 0x18($sp)
