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
