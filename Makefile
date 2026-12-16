# Reassembles the Cisco Heat disassembly with 64tass and checks every byte
# against the binaries in bin/.
#
#   make        assemble and check everything
#   make prg    also build runnable .prg files of the game and the loading picture
#   make clean

TASS   ?= 64tass
PYTHON ?= python3
BUILD  := build
CHECK  := $(PYTHON) -I tools/check_hex.py

# name: source, reference binary, address maps for check_hex.py
game_SRC        := game/cisco_run.asm
game_REF        := bin/cisco_run.bin
pic_viewer_SRC  := pic/pic_viewer.asm
pic_viewer_REF  := bin/pic_run.bin
pic_packed_SRC  := pic/pic_packed.asm
pic_packed_REF  := bin/1_CISCO_HEAT_PIC.prg
pic_depack_SRC  := pic/pic_depack.asm
pic_depack_REF  := bin/1_CISCO_HEAT_PIC.prg
pic_depack_MAP  := 00fa-01f9@082e 0334-03db@0920
depack1_SRC     := crack/depack1.asm
depack1_REF     := bin/0_CISCO_HEAT.prg
depack1_MAP     := 00fa-01b3@7440
intro_SRC       := crack/intro.asm
intro_REF       := bin/stage1.bin
mover_SRC       := crack/mover.asm
mover_REF       := bin/stage1.bin
mover_MAP       := 0200-025f@2d14

PARTS := game pic_viewer pic_packed pic_depack depack1 intro mover

all: $(PARTS:%=$(BUILD)/%.ok)

$(BUILD)/%.hex: | $(BUILD)
	cd $(dir $($*_SRC)) && $(TASS) -q --intel-hex -o $(CURDIR)/$@ $(notdir $($*_SRC))

$(BUILD)/%.ok: $(BUILD)/%.hex
	$(CHECK) $< $($*_REF) $($*_MAP)
	touch $@

# hex depends on the source and the files it includes
$(foreach p,$(PARTS),$(eval $(BUILD)/$(p).hex: $($(p)_SRC) $(wildcard $(dir $($(p)_SRC))*.bin)))

# Runnable files: the game (sys 4096 after loading) and the loading picture viewer.
prg: $(BUILD)/cisco_heat.prg $(BUILD)/pic_viewer.prg

$(BUILD)/cisco_heat.prg: $(game_SRC) $(wildcard game/*.bin) | $(BUILD)
	cd game && $(TASS) -q -o $(CURDIR)/$@ cisco_run.asm

$(BUILD)/pic_viewer.prg: $(pic_viewer_SRC) $(wildcard pic/*.bin) | $(BUILD)
	cd pic && $(TASS) -q -o $(CURDIR)/$@ pic_viewer.asm

$(BUILD):
	mkdir -p $@

clean:
	rm -rf $(BUILD)

.PHONY: all prg clean
