all: cisco_heat.prg pic_viewer.prg

# the game as assembled: $0800-$f2ba, through the I/O area, so it can't be LOADed as it is
cisco_heat_raw.prg: game/*.asm game/*.bin
	cd game && 64tass -o ../$@ cisco_run.asm

# packed with pucrunch: loads at $0801, RUN unpacks it and starts the game at $1000
cisco_heat.prg: cisco_heat_raw.prg
	pucrunch -c64 -x4096 -g55 -i1 $< $@

pic_viewer.prg: pic/*.asm pic/*.bin
	cd pic && 64tass -o ../$@ pic_viewer.asm

run: cisco_heat.prg
	x64sc -autostart $<

clean:
	rm -f *.prg

.PHONY: all run clean
