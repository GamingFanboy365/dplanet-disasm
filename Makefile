# Dinosaur Planet disassembly
#   make setup   split baserom.z64 (assets always; asm/ from config/)
#   make         rebuild the ROM and check it against the original
#   make assets  export models, textures, sound, maps, texts to extracted/ (docs/extracting.md)
#   make fixed   the version with bug fixes and Sabre: build/fixed/dino.z64 and its BPS patch (docs/fixed_version.md)
#   make run     play it in an emulator (docs/emulator.md)
#   make kiosk-rom DISC=image.iso   mix in the newer data of the E3 2002 disc (docs/kiosk_rom.md)
#   make fixed-disc DISC=image.iso  the same with all fixes, as a ROM and a patch (docs/fixed_version.md)
#   make gamecube  the fixed version for the GameCube, needs devkitPPC (gamecube/README.md)
#   make progress / make docs / make check / make test-boot / make clean
CROSS  ?= mips-linux-gnu-
PYTHON ?= python3
export CROSS

AS      := $(CROSS)as
LD      := $(CROSS)ld
ASFLAGS := -EB -march=vr4300 -mabi=32 -G0 -I include -I .

CORE_S := $(wildcard asm/core/*.s) $(wildcard asm/core/data/*.s)
CORE_O := $(CORE_S:%.s=build/%.o)
DLL_S  := $(wildcard asm/dlls/*.s)

all: build/dino.z64

setup: extract split

extract:
	$(PYTHON) tools/extract_assets.py

# Everything in common formats (obj, png, wav, mid, mp3, json)
assets:
	$(PYTHON) tools/extract.py baserom.z64

split: extract
	$(PYTHON) tools/split_core.py
	$(PYTHON) tools/split_dlls.py

build/dino.z64: build/core.elf build/DLLS.bin tools/build_rom.py $(wildcard bin/assets/*)
	@$(PYTHON) tools/build_rom.py

build/core.elf: $(CORE_O) tools/core.ld asm/core/undefined_syms.ld asm/core/undefined_funcs.ld
	@echo "LD $@"
	@$(LD) -EB -T tools/core.ld -T tools/hardware_regs.ld -T asm/core/undefined_syms.ld -T asm/core/undefined_funcs.ld \
		--no-warn-mismatch -o $@ $(sort $(CORE_O))

build/%.o: %.s include/macro.inc
	@mkdir -p $(@D)
	@$(AS) $(ASFLAGS) -o $@ $<

build/DLLS.bin: $(DLL_S) include/dll.inc include/imports.inc tools/dll.ld tools/build_dlls.py
	@$(PYTHON) tools/build_dlls.py

progress:
	$(PYTHON) tools/progress.py

docs:
	$(PYTHON) tools/gen_docs.py
	$(PYTHON) tools/md2mediawiki.py

fixed: build/dino.z64
	$(PYTHON) tools/fix_rom.py

gamecube: fixed
	$(PYTHON) gamecube/tools/build.py

# The same from the ROM of fixed-disc: make gamecube-disc DISC=image.iso
gamecube-disc: fixed-disc
	$(PYTHON) gamecube/tools/build.py --e3

run: build/dino.z64
	$(PYTHON) tools/emulator.py

# The fixed version with the newer files of the E3 2002 disc (docs/fixed_version.md): make fixed-disc DISC=image.iso
fixed-disc: build/dino.z64
	$(PYTHON) tools/fix_rom.py --disc "$(DISC)"

run-fixed: fixed
	$(PYTHON) tools/emulator.py --rom build/fixed/dino.z64 --original

# Boots the game without a screen and fails if it crashes or stays blank
test-boot: build/dino.z64
	$(PYTHON) tools/emulator.py --test

# BUILD=disc takes the code modules of the disc too
kiosk-rom:
	$(PYTHON) tools/kiosk_rom.py "$(DISC)" --build $(or $(BUILD),update)

clean:
	rm -rf build

.PHONY: all setup extract assets split progress docs fixed fixed-disc gamecube gamecube-disc run run-fixed test-boot kiosk-rom clean
.SECONDARY:

check:
	$(PYTHON) tools/check_repo.py
	$(PYTHON) tools/md2mediawiki.py --check
	$(PYTHON) tools/progress.py --check

hooks:
	printf '#!/bin/sh\nexec python3 tools/check_repo.py\n' > .git/hooks/pre-push && chmod +x .git/hooks/pre-push
.PHONY: check hooks
