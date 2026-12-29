# Fix: The title screen comes after the logos
# Where: DLL 61 `menuLogoUpdate` 0x1B0
# Bug: After the logos came the game select screen, with nothing but the files. The title screen (DLL 62) has a page with
#   PRESS START that it only shows when the logos were the screen before it, but nothing led there.
# Now: The logos lead to the title screen, in the way the game select screen does: low resolution, and the place of a new
#   game is loaded as its background. START leads to the game select screen.
# Seen: game
@dll 61 1B0-1F4
    lw     $t7, GOT_bss($gp)
    lb     $t0, %lo(bss_2)($t7)
    beqz   $t0, .L1F4                   # still showing
    lb     $v1, %lo(bss_1)($t7)         # frames until the end of the fade
    slti   $at, $v1, 0xD
    beqz   $at, .L268
    addiu  $at, $zero, 0x1
    bne    $t0, $at, .Llogo_wait
    addiu  $t0, $zero, 0x2              # it is black: once
    sb     $t0, %lo(bss_2)($t7)
    lw     $t9, GOT_mainGetScheduler($gp)
    jalr   $t9
    nop
    lw     $gp, 0x18($sp)
    addiu  $a0, $zero, 0x1
    or     $a1, $v0, $zero
    lw     $t9, GOT_viInit($gp)
    jalr   $t9
    or     $a2, $zero, $zero
    lw     $gp, 0x18($sp)
    lw     $t9, GOT_trackSetDepthBuffer($gp)
    jalr   $t9
    addiu  $a0, $zero, 0x1
    lw     $gp, 0x18($sp)
    lw     $t9, GOT_trackSetSky($gp)
    jalr   $t9
    addiu  $a0, $zero, 0x1
    lw     $gp, 0x18($sp)
    b      .L268
    nop
.Llogo_wait:
    bgtz   $v1, .L268
    addiu  $a0, $zero, 0x44F
    lw     $t9, GOT_bitTableSet($gp)
    jalr   $t9
    or     $a1, $zero, $zero
    lw     $gp, 0x18($sp)
    lw     $t9, GOT_mainResetNewGameStage($gp)
    jalr   $t9
    nop
    lw     $gp, 0x18($sp)
    lui    $at, 0x4642                  # the same place as from the game select screen
    ori    $at, $at, 0xA466
    mtc1   $at, $f12
    lui    $at, 0xC4B8
    ori    $at, $at, 0x5C00
    mtc1   $at, $f14
    lui    $a2, 0xC5D1
    ori    $a2, $a2, 0x132F
    lw     $t9, GOT_mainStartNewGame($gp)
    jalr   $t9
    addiu  $a3, $zero, 0x1
    lw     $gp, 0x18($sp)
    lw     $t9, GOT_menuRequest($gp)
    jalr   $t9
    addiu  $a0, $zero, 0x4
    lw     $gp, 0x18($sp)
    b      .L268
    nop
@dll 61 append
got_import viInit
got_import mainGetScheduler
got_import trackSetDepthBuffer
got_import trackSetSky
got_import mainResetNewGameStage
got_import mainStartNewGame

# Fix: The title screen shows the logo of the game from the start
# Where: DLL 62 `menuStartpageDraw` 0x844
# Bug: The title screen loads the logo (texture 0xC5) but only draws it once the scenes behind it have been through all five
#   places, which takes minutes. It was also 6 pixels right of the middle.
# Now: The logo is there at once, in the middle and a little higher, so that it hides less of the scene.
# Seen: game
@dll 62 844-848
    nop
@dll 62 860-868
    addiu  $a2, $zero, 0x2C
    addiu  $a3, $zero, 0x28

# Fix: B on the game select screen goes to the title screen
# Where: DLL 63 `menuGameselectSlotsChosen` 0x1CB4
# Bug: The screen says B-CANCEL, and the way from there to the title screen (START, OPTIONS, language) is
#   complete, but nothing ever set the byte that starts it. The title screen and all settings could not be reached.
# Now: B sets it.
# Seen: game
@dll 63 1CB4-1CB8
    bnez   $a0, .Lsel_not_back
    lw     $at, GOT_bss($gp)
    addiu  $t6, $zero, 0x1
    sb     $t6, %lo(bss_4F)($at)
    addiu  $t6, $zero, 0x23
    sb     $t6, %lo(bss_38)($at)
    lw     $t6, GOT_gDLL_screenfade($gp)
    lw     $t6, 0x0($t6)
    lw     $t6, 0x0($t6)
    lw     $t9, 0x8($t6)
    addiu  $a0, $zero, 0x14
    jalr   $t9
    addiu  $a1, $zero, 0x1
    b      .L1DB0
    nop
.Lsel_not_back:
    addiu  $at, $zero, 0x3

# Fix: Settings are loaded when the game starts
# Where: DLL 60 `menu_startup_ctor` 0x204; DLL 29 `gameplayLoadOptions` 0x7F8 and `gameplaySaveOptions` 0x90C
# Bug: The options menu saved the settings, but nothing ever loaded them again: the first screen called the
#   function that returns the settings in place of the one that loads them. The settings were then what
#   happened to lie in memory, for example music at 0, and the menu showed and saved that.
#   An empty save chip was not noticed either.
# Now: The first screen loads the settings and sets subtitles, instruments, Z button, speakers, volumes and picture
#   position. A word at the end of the saved settings tells them from an empty chip; without it
#   the values are those with which the game starts (subtitles on, full volume).
# Seen: game
@dll 60 204-214
    lw     $t9, 0x38($t7)
    jalr   $t9
    nop
    lw     $gp, 0x20($sp)
    beqz   $v0, .Lopt_done
    nop
    lw     $t6, GOT_gDLL_gameplay($gp)
    lw     $t6, 0x0($t6)
    lw     $t7, 0x0($t6)
    lw     $t9, 0x3C($t7)
    jalr   $t9
    nop
    sw     $v0, 0x18($sp)
    # subtitles
    lui    $t0, %hi(0x8008C9D4)
    lw     $t0, %lo(0x8008C9D4)($t0)
    lw     $t0, 0x0($t0)
    lw     $t9, 0x4($t0)
    jalr   $t9
    lbu    $a0, 0x1($v0)
    # instruments
    lui    $t0, %hi(0x8008C994)
    lw     $t0, %lo(0x8008C994)($t0)
    lw     $t1, 0x18($sp)
    lw     $t0, 0x0($t0)
    lw     $t9, 0x50($t0)
    jalr   $t9
    lbu    $a0, 0x2($t1)
    # Z button
    lui    $t0, %hi(0x8008C978)
    lw     $t0, %lo(0x8008C978)($t0)
    lw     $t1, 0x18($sp)
    lw     $t0, 0x0($t0)
    lw     $t9, 0x68($t0)
    jalr   $t9
    lbu    $a0, 0x3($t1)
    # speakers: 2, 4, 1, 3 for the four choices
    lw     $t1, 0x18($sp)
    lui    $t2, 0x301
    ori    $t2, $t2, 0x402
    lbu    $t0, 0x7($t1)
    andi   $t0, $t0, 0x3
    sll    $t0, $t0, 3
    srlv   $a0, $t2, $t0
    lui    $t9, %hi(0x80063AE0)
    addiu  $t9, $t9, %lo(0x80063AE0)
    jalr   $t9
    andi   $a0, $a0, 0xFF
    # music
    lui    $t0, %hi(0x8008C99C)
    lw     $t0, %lo(0x8008C99C)($t0)
    lw     $t1, 0x18($sp)
    lw     $t0, 0x0($t0)
    lw     $t9, 0x28($t0)
    jalr   $t9
    lbu    $a0, 0x8($t1)
    # effects
    lui    $t0, %hi(0x8008C9A4)
    lw     $t0, %lo(0x8008C9A4)($t0)
    lw     $t1, 0x18($sp)
    lw     $t0, 0x0($t0)
    lw     $t9, 0x10($t0)
    jalr   $t9
    lbu    $a0, 0x9($t1)
    # place of the picture; used when a video mode is set
    lw     $t1, 0x18($sp)
    lui    $t0, %hi(0x800BCE24)
    lb     $t2, 0xB($t1)
    lb     $t3, 0xC($t1)
    sb     $t2, %lo(0x800BCE24)($t0)
    sb     $t3, %lo(0x800BCE25)($t0)
.Lopt_done:
    lw     $gp, 0x20($sp)
@dll 29 7F8-840
    addiu  $v1, $v1, %lo(bss_8)
    beqz   $v0, .Lopt_none
    lw     $t1, 0x0($v1)
    lw     $t1, 0x7C($t1)
    lui    $t2, 0x4F50
    ori    $t2, $t2, 0x5431
    beq    $t1, $t2, .L840
    nop
.Lopt_none:
    lw     $t9, GOT_bzero($gp)
    lw     $a0, 0x0($v1)
    jalr   $t9
    addiu  $a1, $zero, 0x80
    lw     $gp, 0x18($sp)
    or     $t0, $zero, $zero
    lw     $v1, GOT_bss($gp)
    addiu  $v1, $v1, %lo(bss_8)
    lw     $t8, 0x0($v1)
    addiu  $t1, $zero, 0x1
    sb     $t1, 0x1($t8)
    sb     $t1, 0x7($t8)
    addiu  $t1, $zero, 0xFF
    sb     $t1, 0x8($t8)
    addiu  $t1, $zero, 0x7F
    sb     $t1, 0x9($t8)
    sb     $t1, 0xA($t8)
@dll 29 90C-910
    lw     $a0, %lo(bss_8)($a0)
    lui    $t0, 0x4F50
    ori    $t0, $t0, 0x5431
    sw     $t0, 0x7C($a0)
@disc 29 7F4-848
    beqz   $v0, .Lopt_none
    lw     $t0, 0x24($sp)
    lw     $t1, 0x0($s0)
    lw     $t1, 0x7C($t1)
    lui    $t2, 0x4F50
    ori    $t2, $t2, 0x5431
    beq    $t1, $t2, .L848
    nop
.Lopt_none:
    lw     $t9, GOT_bzero($gp)
    lw     $a0, 0x0($s0)
    jalr   $t9
    addiu  $a1, $zero, 0x80
    lw     $gp, 0x18($sp)
    or     $t0, $zero, $zero
    lw     $t8, 0x0($s0)
    addiu  $t1, $zero, 0x1
    sb     $t1, 0x1($t8)
    sb     $t1, 0x7($t8)
    addiu  $t1, $zero, 0xFF
    sb     $t1, 0x8($t8)
    addiu  $t1, $zero, 0x7F
    sb     $t1, 0x9($t8)
    sb     $t1, 0xA($t8)
@disc 29 918-91C
    lw     $a0, %lo(bss_8)($a0)
    lui    $t0, 0x4F50
    ori    $t0, $t0, 0x5431
    sw     $t0, 0x7C($a0)

# Fix: Saving takes a third of the time, and a failed try is repeated
# Where: DLL 31 `savegameWrite` 0x2C0
# Bug: Erasing and writing are tried up to three times, but the loop never ended early: every save was
#   written three times, and one bad try of the three made the whole save count as failed.
# Now: It ends after the first good try. A bad try is followed by the next.
# Seen: game
@dll 31 2C0-2E4
    addiu  $t6, $zero, 0x1
    sh     $t6, 0x48($sp)
    lw     $t9, GOT_text($gp)
    lw     $a0, 0x40($sp)
    addiu  $t9, $t9, %lo(savegameFlashErase)
    jalr   $t9
    nop
    bne    $v0, $s2, .L2E4
    lw     $gp, 0x34($sp)
    b      .L3B8
    sh     $zero, 0x48($sp)
@dll 31 3B8-3BC
    lh     $t6, 0x48($sp)
    bnez   $t6, .L3D0
    addiu  $fp, $fp, 0x1

# Fix: The setting of the Z button is kept, and can be changed back
# Where: DLL 2 `camcontrolInit` 0x118 and 0x144, `camcontrolSetTargetButton` 0x15B4
# Bug: The choice (hold or press Z to keep a target) lies in the record of the camera, which every start of a map
#   clears. The new value was also added to the old one bit by bit, so after a change to the second choice the
#   first one did not come back.
# Now: Its two bits live on when the record is cleared, and the old value is cleared before a new one is set.
# Seen: game, by the value in memory
@dll 2 118-11C
    lw     $a0, 0x0($v0)
    lbu    $t0, 0x11B($a0)
    andi   $t0, $t0, 0x18
    sw     $t0, 0x10($sp)
@dll 2 144-148
    lw     $t6, 0x0($v0)
    lw     $t0, 0x10($sp)
    sb     $t0, 0x11B($t6)
@dll 2 15B4-15B8
    andi   $t6, $t6, 0xE7
    or     $t9, $t6, $t8

# Fix: No crash when the snow bike of CloudRunner disappears
# Where: DLL 1 `hudBarFree` 0x7570; called by DLL 732 `CRSnow_free` 0x187C (object 908, map 43)
# Bug: When the player's snow bike is removed it always takes the bar of the race away, also when the bar was never
#   shown or is gone already. The game then writes to address 0x14 and crashes.
# Now: Without a bar nothing happens.
# Seen: game
@dll 1 7570-7574
    beqz   $v0, .Lhud_no_bar
    nop
    sb     $zero, 0x14($v0)
@dll 1 75B4-75BC
    lw     $gp, 0x18($sp)
.Lhud_no_bar:
    lw     $ra, 0x1C($sp)

# Fix: No crash when START is pressed on an empty slot of the pages ERASE and COPY
# Where: core `mainRunFrame` 0x80013E34, new code in `mainLinkUnused` 0x80014558
# Bug: The list of the menu ignores START on a grey entry, and then the general code takes it: it pauses a game that
#   does not run. The background of the pause menu is copied to a place that is not set yet (address 0),
#   and the console stops.
# Now: No pause in the menus 2 to 7 (first screen, logos, title, game select, name, options).
# Seen: game
@core 80013E34-80013E38
    jal    mainLinkUnused
@core 80014558-80014598
    lui    $v1, %hi(0x800A7D84)     # number of the open menu
    lw     $v1, %lo(0x800A7D84)($v1)
    lui    $v0, %hi(0x8008C940)     # set by mainBlockPause
    lb     $v0, %lo(0x8008C940)($v0)
    addiu  $v1, $v1, -0x2
    sltiu  $v1, $v1, 0x6
    jr     $ra
    or     $v0, $v0, $v1
    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
