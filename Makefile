all: cisco_heat.prg pic_viewer.prg

cisco_heat.prg: game/*.asm game/*.bin
	cd game && 64tass -o ../$@ cisco_run.asm

pic_viewer.prg: pic/*.asm pic/*.bin
	cd pic && 64tass -o ../$@ pic_viewer.asm

run: cisco_heat.prg
	x64sc -autostartprgmode 1 -keybuf 'sys4096\n' $<

clean:
	rm -f *.prg

.PHONY: all run clean
