# Cisco Heat C64 Slop Edition

## "Almost feels like a game"

A reworked version of the Commodore 64 conversion of Cisco Heat (Jaleco, 1991), built from a
full disassembly of the tape release. The source is restored to symbolic, relocatable 64tass
assembly, so it can be changed and rebuilt freely. The original redrew the screen about 3 times per second;
this edition does it about 6 times per second.

**[Download cisco_heat.prg](https://github.com/laamella-gad/cisco_heat_c64_slop_edition/raw/master/cisco_heat.prg)**
and load it as any program: `LOAD"CISCO_HEAT",8,1` and `RUN`, or autostart it in an emulator.

Build with `make` (needs 64tass and pucrunch), start in VICE with `make run`. `NOTES.md` has the
technical notes: memory map, engine, timing and the bugs found.

![The loading picture](gfx/loading_picture.png)

| | |
|---|---|
| ![Title screen](gfx/screens/title.png) | ![Start of stage 1](gfx/screens/start.png) |
| ![The city, with traffic](gfx/screens/city.png) | ![Skidding off the road](gfx/screens/skid.png) |

![The player's car: straight, steering, side-on and crash frames](gfx/objects/player_car.png)

`gfx/` also has the graphics as PNGs: every object as the game draws it, the character sets, the
sprites and the end picture, made with `tools/gfx_png.py`.

## Improvements

- **Clean build**: unused developer leftovers are removed.
- **Readable source**: no literal addresses left, generated cross-reference comments removed.
- **Sprite sorting**: `build_sprites` sorted objects by distance with a repeated full scan; a
  bucket sort by distance cuts it from about 87k to 21k cycles per frame.
- **Road unpacked once per frame**: the main loop unpacked the whole RLE road twice per frame and
  threw the first one away.
- **One game step per drawn frame**: the road and the objects were stepped twice for every frame
  drawn, so half of all movement and collision checks happened at positions never shown on screen.
  Now every step is drawn, and collisions only happen where you can see them.
- **Curves fixed**: the curve pull now reads the road before cars and scenery are drawn over it.
- **Faster screen copy**: `copy_playfield` uses its own unrolled copy instead of the general
  blitter (22k to 10k cycles per frame).
- **Faster road fill**: the RLE run fill uses an absolute indexed store (33k to 29k cycles per frame).
- **Faster backdrop**: the skyline above the horizon is copied by its own loop, chars and colours
  together, instead of twice through the general blitter (18k to 11k cycles per frame).
- **Faster HUD numbers**: score, time and speed are converted to decimal by subtracting powers of
  ten instead of a 24 bit division per digit (HUD 10k to 3.5k cycles per frame).

Measured in play, video frames per drawn frame: 15.1 originally, 7.98 now. Because the game now
takes one step per drawn frame instead of two, the world moves about 5% slower in real time than
in the original, but smoother.
