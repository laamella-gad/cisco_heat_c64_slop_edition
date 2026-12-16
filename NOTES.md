# Cisco Heat (C64) — disassembly notes

Source: `CISCOHEA_01494_01/` T64, a cracked release. The game is in `game/`:
`cisco.flo` describes `cisco_run.bin` (the 64K after the crack's depackers ran, made with flower).
`~/IdeaProjects/deflower/bin/deflower --verify cisco.flo` in `game/` gives
**0 differ, 0 gaps**; output in `game/cisco_out/` (`cisco_run.asm`, `.map`, `.vs`, exported graphics).
Every routine, table and variable has a name. The only labels left automatic are branch
targets inside routines (`lXXXX`).

Two warnings are expected:
- `$1d4c: jmp $c900 goes into data`: dead reset handler from the original loader (see Bugs).
- `$3512: jmp $0200 goes into memory the image doesn't load`: the crack's copier, which runs at `$0200`.

`game/c64_io_names.flo` replaces the built-in `c64_io.flo` (single-address names only) so that the
RAM under the I/O area, which holds the end picture, can be declared as data (Deflower issue 0197).
Deflower issue 0198 was filed for a label at an export's start breaking reassembly.

## This directory

- `game/cisco_run.asm`: the game ($0800-$ffff, entry `start` $1000), with its exported graphics and data.
- `pic/`: the loading picture: `pic_packed.asm` (file as loaded), `pic_depack.asm` (its depacker),
  `pic_viewer.asm` (depacked viewer and Koala picture).
- `bin/`: the tape files and the memory images the sources come from (made with flower).
- `game/level_data.asm`: the level scripts, road segments and RLE road rows, as source with
  symbolic pointers (it was the binary `$9000-$b0ff`).
- `make` builds `cisco_heat.prg` and `pic_viewer.prg` with 64tass; `make run` starts the game in VICE (`sys 4096`).

`game/cisco_run.asm` no longer reassembles to the original bytes. Every address in it is symbolic:
register pointer pairs (`ldx #<text / ldy #>text`), self-modified operands, split lo/hi tables
(row tables as `range()` expressions, music patterns and tunes), the KERNAL vectors and the end
picture copier (code under `.logical $0200`). The unused regions are removed, so the code and its
tables from `start` ($1000) up float and now end around `$3c80`. Fixed addresses are only where
the hardware or the code needs them:
- `$0800`: `playfield_buffer` and the HUD templates, padded up to `start` at `$1000`.
- `$4000`: VIC bank 1 (charsets, screens, sprites); sprite pointer numbers count from here.
- `end_picture`: page aligned for its copier, under the I/O (asserted), with `colour_buffer` and
  the music after it.
- `$fffa`: the CPU vectors, now virtual (set by `video_init`), so the PRG ends with the music.
The memory map below gives the original's addresses.

The Deflower `.flo` files (`cisco.flo`, `pic_viewer.flo`, ...) are in the parent workspace
(`../game`, `../pic`). They describe the original bytes and no longer match these sources, which are
now edited by hand.

## Files on the tape image

| file | what |
|---|---|
| `0_CISCO_HEAT` | the game, packed, with the crack intro and trainer |
| `1_CISCO_HEAT_PIC` | separate packed loading picture (`SYS 2059`), not part of the game; disassembled in `pic/` |
| `2_CISCO_HEAT_NOTE` | BASIC note from the cracker: black screen, "press ← to skip the levels" (not kept) |

## Load stages (`stages/`)

1. **Depacker 1** (`depack1.flo`): moves itself to `$00fa`, unpacks, `jmp $2800`.
2. **Crack intro** at `$2800` .
3. **Mover** at `$0200` (`mover.flo`): copies `$3000-$ffff` down to `$0801`, `jmp $080d`.
4. **RLE depacker** (`s3.flo`): runs at `$0100`, escape byte `$b7`, ends with `jmp $3700`.
   The result is `stage3.bin` = `game/cisco_run.bin`.
5. **Trainer** at `$3700` (crack): three Y/N questions printed from `trainer_text` ($3600):
   - see end sequence → `jmp end_sequence` ($2281)
   - unlimited time → `$2b2b ← $ea` (nop in `time_tick`)
   - unlimited credits → `$20a5 ← $ad` (the credit `dec` becomes an `lda`)
   then `jmp $1000` (`start`).

Crack additions inside the game (left out of a rewrite):
- `$3500 show_end_picture` + `$3515-$3532` copier (runs at `$0200` with `$01=$34`): copies the
  end picture from `$b100-$dfff` to `$8000-$aeff`. Stands in for the original's tape load of the
  end picture; `end_sequence` calls it. The original's loader parameters at `$2373-$23b4` are zeroed.
- `$3532 crack_level_skip`: called from the keyboard scan; `←` (`$dc01=$fd`) jumps to `level_complete`.
- `$3600-$3642` trainer text, `$3700-$374e` trainer: removed from `game/cisco_run.asm`;
  `bin/cisco_run.bin` still has them.

## Memory map (game)

| range | contents |
|---|---|
| `$0002-$00ab` | zero page variables (named in `cisco.flo`) |
| `$0800-$0cc0` | `playfield_buffer`: 19 rows × 64 chars of decoded road |
| `$0cc0-$0ce4` | unused (developer leftover text, zeroed) |
| `$0d02-$0df2` / `$0df2-$0ee2` | HUD screen / colour templates (6 rows × 40), status line at `$0dd3`/`$0ec3` |
| `$1000-$3036` | game code and its tables |
| `$3036-$30b1` | object shapes for ramp/checkpoint/bonus marker, screen row tables |
| `$30b1-$3359` | object slots: 17 arrays of 40 (`obj_type`, `obj_x`, `obj_row`, `obj_distance`, ...) |
| `$335b-$3471` | message texts (place names, credits, CHECK POINT, bonuses) |
| `$3472-$3496` | game variables (level, credits, score, time, position, speed, ...) |
| `$3500-$3800` | crack: end picture copier, level skip (trainer removed) |
| `$3800-$39ff` | print driver with control codes |
| `$39ff-$3c3d` | keyboard/joystick driver and its tables |
| `$3d00-$3d78` | `level_shape` (copied from `$8a58` level 1, `$89f4` levels 2-5) |
| `$3e00`, `$3f00` | level characters (`$70` bytes each), copied to `$4780` |
| `$4000-$47ff` | playfield charset (VIC bank 1) |
| `$4800-$4fff` | HUD charset |
| `$5000`, `$5400` | two screens (double-buffered playfield), sprite pointers at `$53f8`/`$57f8` |
| `$5800-$7fff` | sprites (`$6000` digits, car shapes from pointer `$8c`) |
| `$8000-$8fff` | object shapes (char blocks) |
| `$9000-$b0ff` | level data (`level_data.asm`): script pointer table at `$9000`, 6-byte script records, road segments, RLE rows; an unused script, segment and row |
| `$b100-$dfff` | crack: end picture (bitmap, screen, colours) stored under the I/O |
| `$e000-$e4ff` | `colour_buffer`: 64 × 19 colours, copied to colour RAM |
| `$e500-$f2bd` | music and sound effects player + data |
| `$f2be-$fff9` | unused (unreferenced bytes and a stale copy of `$5800-$5ff9`, zeroed) |
| `$fffa-$ffff` | NMI/IRQ vectors, set at run time (NMI `$1d1d` = `rti`, IRQ `$1d4f`) |

The game runs with `$01=$35`. The end sequence switches to `$01=$37` and the KERNAL IRQ.

## Engine

### Frame and IRQ
`irq` ($1d4f) jumps through `irq_vector`. `irq_main` runs a chain of raster phases (`irq_phase`):
- **phase 0 `irq_hud`** (top): border black, HUD charset (`$d018=$42`), HUD colours, HUD sprite block,
  copies the back sprite block to the playfield block when `back_sprites_ready`, scans the keyboard,
  draws skid marks, recomputes colour bands when `splits_dirty`, plays the music, sets `frame_done`.
- **phase 1 `irq_playfield`** at raster `$4b`: playfield screen `$5000`/`$5400` by `screen_buffer`,
  playfield colours, playfield sprite block.
- **phase ≥2 `irq_band`**: background colour bands (`$0b`/`$0c`) at the lines in `band_lines`,
  ended by `$fe`. `compute_bands` derives them from `band_positions` through `perspective_table`;
  `animate_bands` moves them toward the player.

Sprite blocks are 50 bytes (mc1, mc2, 8 colours, 8 pointers, 8 x lo/hi pairs, 8 y, 8 expand);
`load_sprite_block` writes one to the VIC.

### Main loop ($1017)
`read_keys`, `update_hud`, `fill_colour_buffer`, `road_advance` ×2, `draw_backdrop`, `build_sprites`,
`copy_playfield`, `copy_colours`, `run_object_handlers` ×2, `message_tick`, `check_level_end`,
`bonus_message`, `out_of_time`.

**Timing**: the only sync is in `copy_colours`, which busy-waits for raster `$b0` before copying
`colour_buffer` to colour RAM, so a pass always takes a whole number of frames. A pass is far
more than one frame (PAL frame = 19656 cycles, ~17k left after badlines and IRQs).

Measured in VICE with an instrumented build: CIA2 timer B counting timer A underflows (256-cycle
ticks) around each `jsr` of the main loop, summed over the first 48 passes after `restart_level`.
The key wait was skipped and the joystick held up in top gear (speed reached 30 of `$aa`, no
steering). The times are wall clock, so they include the raster IRQ's share. Cycles per pass:

| step | cycles |
|---|---|
| `read_keys` | 85 |
| `update_hud` | 13509 |
| `fill_colour_buffer` | 5440 |
| `road_advance` (1st) | 37936 |
| `road_advance` (2nd) | 32992 |
| `draw_backdrop` | 18032 |
| `build_sprites` | 86896 |
| `copy_playfield` | 22107 |
| `copy_colours` (incl. raster wait) | 19792 |
| `run_object_handlers` (1st) | 50480 |
| `run_object_handlers` (2nd) | 5216 |
| `message_tick` | 1733 |
| `check_level_end`, `bonus_message`, `out_of_time` | 181 |

About 294k cycles a pass. The IRQ frame counter agrees: 724 frames in 48 passes, ~15 frames a pass,
or ~3.3 fps at 50 Hz. The first `run_object_handlers` probably includes the start lights
(`light_sequence` waits for frames), so its share in normal driving is lower.
Why:
- `build_sprites` sorts objects by distance by brute force: for each distance from `sprite_limit`
  (`$37`) down to 0 it walks all `$23` slots, 56 × 35 = 1960 slot checks a pass, whatever the
  number of live objects. Distances `$37`-`$2d` can't match at all (it skips `>= $2d`).
- `decode_road_row` expands the whole 19-row RLE road into `playfield_buffer` each time the road
  steps, and `road_advance` runs twice per pass.
- The playfield is redrawn in software every pass: `copy_playfield` (32×19 chars, with an `adc`
  per char), `fill_colour_buffer` + `copy_colours` (colours), `draw_backdrop` (skyline blitted
  as chars and colours).
- The raster wait in `copy_colours` rounds each pass up to the next frame.
The game steps the road and the object handlers twice per pass to keep the speed, so it looks
choppy rather than slow.

### Road
The level script (`$9000` table, per level) is a list of 6-byte records read by
`next_script_record`: road segment pointer, repeat count, event flags, message, colours.
`decode_road_row` expands one RLE row into `playfield_buffer`; `copy_playfield` copies a 40-wide
window at `scroll_x` (0-`$20`) of it into the hidden screen and flips `screen_buffer`.
`fill_colour_buffer`/`colour_row` build the colours the same way.

### Objects
Up to `$23` slots. `create_object` (A type, X flags, `new_obj_distance`) finds a free slot,
sets its shape from `obj_shape_table` and handler from `obj_handler_table`. Each frame
`move_objects` brings them closer by speed, `update_object_frame` picks the scaled frame from the
lane tables, `draw_object` draws as sprites (cars) or blits chars into the back screen and
`colour_buffer` (obstacles, backdrop). Types:

| type | handler | what |
|---|---|---|
| 1-4, 11-13 | `obj_car` | traffic cars (sprites), crash in range 6 |
| 5-10 | `obj_char_obstacle` | char obstacles |
| 14 | `obj_slow_patch` | slows the player |
| 15 | `obj_hazard` | sound + crash |
| 16 | `obj_checkpoint` | counts `checkpoints_left` down |
| 17 | `obj_bonus_marker` | triggers a bonus message |
| 18 | `obj_barrier` | 4 lanes (5/15/25/35) |
| 19 | `obj_ramp` | jump when speed ≥ `$32` |
| 20 | `obj_player` | the player's car (slot in `player_slot`) |
| 21 | `obj_rival` | rival police cars, counted for `position` |
| 22 | backdrop | the skyline |
| 23 | `obj_start_lights` | start lights |
| 25 | `obj_traffic` | moving car |

Events (`event_handler_table`, by number) come from the script and from 4 `event_timers`;
most spawn one object type (`event_spawn_*`).

### Player
`player_control`: joystick (or keys `2`,`7`,`/`,`,`,`5` via `joy_keys`) steers, accelerates,
brakes; fire toggles gear (LOW/HIGH, `toggle_gear`). Speed 0-`$aa`, high gear from `$64`.
Crashes play `crash_anim_frames`; ramps play `jump_anim_table`.

### Scoring and time
Score: 24-bit binary, +10 per frame while moving, shown via `to_decimal`.
Time per level from `level_time_table` (`$0352,$02e4,$0190,$0186,$017c`), checkpoints add
`level_bonus_table`. Position bonus = from `position` × 1000 (`multiply_16x8`).
Out of time: "continue Y/N" while `credits` last (3), else game over. After level 5, `end_sequence`.

### Print driver ($3800)
`print_string` (X lo, Y hi, `$00` ended) with control codes from `$39db` (handler, parameter count):
0 nop, 1 colour, 2 cursor x,y, 3 left, 4 column, 5 newline, 6 window x,y,w,h, 7/8 nop,
9 repeat char, 10 clear window, 11 print substring n. ASCII becomes screen codes in `put_char`.

### Keyboard ($39ff)
Full matrix scan in the IRQ (64 keys + 8 joystick bits), key buffer of 8 with repeat,
`get_key`/`wait_key`/`flush_keys`. `read_joystick` merges joystick port 2 with the 5 joystick keys
and cancels opposite directions.

### Music ($e500)
Jump table: `music_init` (A tune), `music_stop`, `music_sfx`, `music_play` (per frame from the IRQ).
Tunes: 6-byte records in `tune_table`; 3 voices, or 2 voices + sound effects on voice 3 for tune 2
(in-game). `M` toggles music.

## Bugs and quirks

- **`find_free_object` ($16d9)**: when no slot is free it loops forever flashing the border (`$16e8`).
- The original had unused developer code and data, removed from `game/cisco_run.asm` (`bin/cisco_run.bin`
  still has them): a border flash loop ($18dc), a reset handler jumping to the old loader at `$c900`
  ($1d1e), a hex dump of debug counters with its table ($28d5-$2951, $295c-$2966), `screen_on`
  ($2a95), an unreachable `jmp` ($e913), developer text ($0cc0), and $f2be-$fff9.
  `obj_barrier` still increments `debug_barrier_count`, which nothing reads.
- `$e8d6 bit $11a9`: a BIT skip hiding `lda #$11`, not a reference.
- `band_raster_line` adds `#$32` after three `asl` without `clc`: the carry from the last shift
  can push a band one raster line down.
- `copy_colours` spins on the raster: CPU time is wasted waiting each frame.

## Loading picture (`pic/`)

`1_CISCO_HEAT_PIC` is a separate program, run before the game. Three `.flo` files describe it; each one
verifies with **0 differ, 0 gaps**, and its map lists no unnamed routine or data:
- `pic_packed.flo`: the file as loaded. A `SYS 2059` line, `depack_start` ($080b) copies the depacker
  to `$00fa-$01f9` and `$0334-$03db`, `jmp $03ae`.
- `pic_depack.flo`: the depacker. `depack_entry` ($03ae) moves the packed data up a page at a time,
  then `depack_main` ($0100) unpacks backwards: a bit stream (`get_bit`/`get_bits`, refilled from
  `src_ptr`) of literal runs and back references (`copy_match`/`copy_bytes`). Every byte it writes
  is also stored at `$0400+y`, so the screen flickers while it unpacks. At the end of the data it sets `$01=$37`, does `cli` and runs `jmp $0813`.
  Quirks: `refill_bits` changes its own `jmp` target, and `get_bit` jumps into the operand of a
  `bit` (a hidden `ldy #$78`). `$01f0` is an unused copy of `get_bits`, which would run on into the
  stack. Flower ran it to `pic/pic_run.bin`.
- `pic_viewer.flo`: the viewer at `$1000` (credit text "coded by Stealth/TSM"). It returns into
  `viewer_main` through a pushed address and copies the Koala picture's screen (`$3f40`) to `$0400`
  and its colours (`$4328`) to colour RAM. The bitmap stays at `$2000` (VIC bank 0, `$d018=$19`). A
  raster IRQ from line `$32` writes one `$d011` value per line from `d011_table` (200 lines). The
  main loop turns the table's entries to `$3b` (bitmap on) a column at a time, two frames per column,
  so the picture opens up. It then loops forever (`wait_forever`); the user loads the game next.
  Bitmap, screen and colours are exported as `pic_bitmap.bin`, `pic_screen.bin`, `pic_colours.bin`.
  In `pic/pic_viewer.asm` the pushed return address and the IRQ pointer are symbolic and the unused
  memory around it is dropped: the viewer starts at `$1000`, the bitmap is padded to `$2000` (fixed by
  `$d018`), screen and colours follow it. `pic_packed.asm` and `pic_depack.asm` stay byte-exact: they
  describe the tape file as loaded, which runs at fixed addresses (stack, tape buffer).
