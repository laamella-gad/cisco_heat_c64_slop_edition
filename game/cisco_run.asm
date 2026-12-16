; KERNAL IRQ handler, used while the end sequence runs with $01=$37
kernal_irq = $ea31
kernal_irq_vector = $0314
kernal_nmi_vector = $0318
kernal_chrout_vector = $0326


.virtual $0001
; ---------------------------------------------------------------- zero page (rest)
cpu_port:		.byte	?
; current level script record
script_ptr:		.addr	?
segment_ptr:		.addr	?
; ---------------------------------------------------------------- zero page
; destination row while decoding a road row
row_dest_ptr:		.addr	?
.endv

.virtual $000a
; read pointer into the level's road segment data
road_data_ptr:		.addr	?
script_offset:		.byte	?
.endv

.virtual $000e
irq_frames:		.byte	?
.endv

.virtual $0011
; 0 low, 1 high
gear:		.byte	?
digit_count:		.byte	?
.endv

.virtual $0014
; set by the IRQ at the top of every frame
frame_done:		.byte	?
.endv

.virtual $0016
raster_temp:		.byte	?
sprite_limit:		.byte	?
back_sprites_ready:		.byte	?
; distance given to create_object
new_obj_distance:		.byte	?
.endv

.virtual $001b
new_obj_type:		.byte	?
new_obj_flags:		.byte	?
.endv

.virtual $001e
blit_width:		.byte	?
blit_rows:		.byte	?
.endv

.virtual $0022
obj_index:		.byte	?
; target of jmp_vector
jump_vector:		.addr	?
draw_distance:		.byte	?
temp:		.byte	?
temp_hi:		.byte	?
.endv

.virtual $0030
script_flags:		.byte	?
script_message:		.byte	?
script_param:		.byte	?
blit_dest_step:		.byte	?
blit_src:		.addr	?
blit_dest:		.addr	?
obj_frame_ptr:		.addr	?
.endv

.virtual $003c
unused_003c:		.addr	?
fill_pages:		.byte	?
blit_src_step:		.byte	?
; 24 bit number to convert
number_lo:		.byte	?
number_mid:		.byte	?
number_hi:		.byte	?
.endv

.virtual $0044
; to_decimal: the digit being counted, and the low byte of a trial subtraction
decimal_digit:		.byte	?
decimal_trial_lo:		.byte	?
print_screen_ptr:		.addr	?
print_colour_ptr:		.addr	?
window_row_ptr:		.addr	?
sprite_block_ptr:		.addr	?
sprite_x_msb:		.byte	?
joy_bits:		.byte	?
; object slot of the player's car
player_slot:		.byte	?
player_created:		.byte	?
player_x:		.byte	?
player_y:		.byte	?
collide_dx:		.byte	?
collide_dy:		.byte	?
checkpoints_left:		.byte	?
mul_operand:		.word	?
mul_result:		.long	?
paused:		.byte	?
skid_ptr:		.addr	?
; bit 7: playfield shown from $5400, else $5000
screen_buffer:		.byte	?
splits_dirty:		.byte	?
road_rows:		.byte	?
music_off:		.byte	?
continue_timer:		.byte	?
.endv

.virtual $00a7
music_ptr_1:		.addr	?
music_ptr_2:		.addr	?
music_ptr_3:		.addr	?
.endv

.virtual $00f0
wander_mask:		.byte	?
.endv
end_copier_ram = $0200
*=$0800

; ---------------------------------------------------------------- $0800-$1000
; 19 rows of 64 characters: the road as decoded from the level data, before scrolling
playfield_buffer:
		.fill	80, $20
		.byte	$e5, $e5, $e5, $e5, $e5, $e6, $e6, $e6, $e6, $e6, $e5, $e5, $e5, $e5, $e5, $e5
		.byte	$e7, $e7, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5
		.fill	32, $20
		.byte	$e5, $e5, $e5, $e5, $e5, $e6, $e6, $e6, $e6, $e6, $e5, $e5, $e8, $e6, $e6, $e5
		.byte	$e7, $e7, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e5, $e9, $e9, $e5, $e5, $e5
		.fill	32, $20
		.byte	$e5, $e5, $e5, $ea, $ea, $e6, $e6, $e6, $e6, $e6, $e5, $e5, $e8, $e6, $e6, $e5
		.byte	$e7, $e7, $e5, $e5, $e5, $e5, $eb, $eb, $e5, $e6, $e6, $e9, $e9, $e5, $e9, $e5
		.fill	32, $20
		.byte	$e5, $e5, $e5, $ea, $ea, $e6, $e6, $e6, $e6, $e6, $e5, $ec, $ec, $ec, $ec, $ec
		.byte	$ec, $e7, $e5, $e5, $e5, $eb, $eb, $eb, $eb, $e6, $e6, $e9, $e9, $e5, $e9, $e5
		.fill	32, $20
		.byte	$e5, $e5, $e5, $ea, $ea, $e6, $e6, $e6, $e6, $e6, $eb, $ec, $ec, $ec, $ec, $ec
		.byte	$ec, $e7, $e5, $e5, $ed, $eb, $eb, $eb, $eb, $e6, $e6, $e9, $e9, $e5, $e9, $e5
		.fill	32, $20
		.byte	$ee, $ee, $e5, $ea, $ea, $e6, $e6, $e6, $e6, $e6, $eb, $ec, $ec, $ec, $ec, $ec
		.byte	$ec, $e7, $e5, $ed, $ed, $ed, $eb, $eb, $eb, $e6, $e6, $e9, $e9, $ee, $e9, $ee
		.fill	32, $20
		.byte	$e8, $e8, $e5, $ea, $ea, $e6, $e6, $e6, $e6, $e6, $eb, $ec, $ec, $ec, $ec, $ec
		.byte	$ec, $e7, $ed, $ed, $ed, $ed, $ed, $eb, $eb, $e6, $e6, $e9, $e9, $ea, $e9, $e8
		.fill	32, $20
		.byte	$ef, $ef, $e5, $ea, $ea, $e6, $e6, $e6, $e6, $e6, $eb, $ec, $ec, $ec, $ec, $ec
		.byte	$ec, $e7, $ed, $ed, $ed, $ed, $ed, $eb, $eb, $e6, $e6, $e9, $e9, $ef, $e9, $ef
		.fill	16, $20
		.fill	26, $21
		.byte	$04, $16, $17, $20, $20, $20, $20, $20, $20, $1b, $1a, $0d
		.fill	50, $21
		.byte	$04, $05, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $0e, $0d
		.fill	46, $21
		.byte	$04, $05, $20, $20, $20, $20, $20, $c7, $c8, $c9, $ca, $cb, $cc, $20, $20, $20
		.byte	$20, $20, $0e, $0d
		.fill	42, $21
		.byte	$04, $05, $c7, $c8, $c9, $ca, $cb, $cc, $20, $cd, $ce, $cf, $d0, $d1, $d2, $20
		.byte	$20, $20, $20, $20, $20, $20, $0e, $0d
		.fill	38, $21
		.byte	$04, $05, $20, $20, $cd, $ce, $cf, $d0, $d1, $d2, $20, $d3, $d4, $32, $d5, $d6
		.byte	$d7, $20, $c7, $c8, $c9, $ca, $cb, $cc, $20, $20, $0e, $0d
		.fill	34, $21
		.byte	$04, $05, $20, $20, $20, $20, $d3, $d4, $32, $d5, $d6, $d7, $20, $20, $20, $20
		.byte	$20, $20, $20, $20, $cd, $ce, $cf, $d0, $d1, $d2, $20, $20, $20, $20, $0e, $0d
		.fill	30, $21
		.byte	$04, $05, $c7, $c8, $c9, $ca, $cb, $cc, $20, $c7, $c8, $c9, $ca, $cb, $cc, $24
		.byte	$25, $26, $27, $28, $29, $20, $d3, $d4, $32, $d5, $d6, $d7, $c7, $c8, $c9, $ca
		.byte	$cb, $cc, $0e, $0d
		.fill	26, $21
		.byte	$04, $05, $20, $20, $cd, $ce, $cf, $d0, $d1, $d2, $20, $cd, $ce, $cf, $d0, $d1
		.byte	$d2, $2a, $2b, $2c, $2d, $2e, $2f, $20, $20, $20, $20, $20, $20, $20, $cd, $ce
		.byte	$cf, $d0, $d1, $d2, $20, $20, $0e, $0d
		.fill	22, $21
		.byte	$04, $05, $20, $20, $20, $20, $d3, $d4, $32, $d5, $d6, $d7, $20, $d3, $d4, $32
		.byte	$d5, $d6, $d7, $30, $31, $32, $32, $33, $34, $20, $20, $20, $20, $20, $20, $20
		.byte	$d3, $d4, $32, $d5, $d6, $d7, $20, $20, $20, $20, $0e, $0d
		.fill	18, $21
		.byte	$04, $05
		.fill	44, $20
		.byte	$0e, $0d, $21, $21, $21, $21, $21, $21, $21, $21

unused_0cc0:
		.fill	$24, $00

unused_0ce4:
		.fill	28, $00
		.byte	$28, $06
; HUD: the 6 bottom rows of the screen (40x6) and their colours, copied on every restart
hud_screen_template:
		.byte	$00, $01, $01, $02, $03, $04, $05, $06, $01, $01, $01, $01, $01, $01, $01, $01
		.byte	$07, $08, $09, $0a, $0b, $0a, $08, $0c, $01, $01, $01, $01, $01, $01, $0d, $0e
		.byte	$0f, $0f, $10, $01, $01, $01, $01, $11, $12
		.fill	38, $13
		.byte	$14, $15
		.fill	35, $13
		.byte	$16, $17, $18, $19, $1a, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $1c, $1d
		.byte	$1e, $1f, $20, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $1b, $21, $22, $23
		.byte	$24, $25, $1b, $1b, $1b, $1b, $1b, $1b, $26, $27, $28, $29, $2a, $2b, $2c, $2d
		.byte	$2e, $2f, $30, $31, $32, $33, $34, $35, $36, $37, $38, $39, $3a, $3b, $3c, $3d
		.byte	$3d, $3e, $3f, $40, $41, $42, $37, $43, $44, $45, $46, $47, $30, $48, $49, $4a
		.byte	$4b, $4c, $4d, $4e, $4f, $50, $51, $52, $53, $13, $13, $54, $55, $56, $57, $58
		.byte	$59, $5a, $5b, $5c, $5d, $5e, $5f, $60, $61, $62, $63, $64, $65, $66, $67, $68
		.byte	$69, $4f, $6a, $6b, $6c, $53, $13, $13, $13, $13, $13, $13
; 25 characters, where messages are printed
status_line = hud_screen_template + $d1

hud_colour_template:
		.fill	16, $0b
		.byte	$0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a
		.fill	86, $0b
		.fill	45, $0a
		.fill	48, $0b
		.fill	31, $0b
status_line_colour = hud_colour_template + $d1

; $cc fill
unused_0ee2:
		.fill	285, $cc
		.byte	$00

; ---------------------------------------------------------------- main
start:
		jsr new_game
restart_level:
		sei 
		ldx #$ff
		txs 
		cli 
		jsr game_init
		jsr level_init
		jsr next_script_record
		jsr decode_road_row
		jsr build_sprites
		jsr flush_keys
main_loop:
		jsr read_keys
		lda paused
		bne l1048
		jsr update_hud
		jsr fill_colour_buffer
		jsr road_advance
		jsr decode_road_row
		jsr draw_backdrop
		jsr build_sprites
		jsr copy_playfield
		jsr copy_colours
		jsr run_object_handlers
		jsr message_tick
		jsr check_level_end
		jsr bonus_message
		jsr out_of_time
l1048:
		jmp main_loop

wait_any_key_to_start:
		ldx #<any_key_text
		ldy #>any_key_text
		jsr print_with_prefix
		lda title_shown
		bne l1060
		inc title_shown
		jsr title_screen
		jmp restart_level

l1060:
		jsr wait_key
		jmp restore_status_line

any_key_text:
		.null	$01, $07, " ANY KEY TO START "

; M music, space fire (sfx), P pause
read_keys:
		lda #$00
		sta fire_pressed
		jsr get_key
		beq l1097
		cmp #$4d
		beq l10A6
		cmp #$20
		beq l1098
		cmp #$50
		bne l1097
		lda paused
		eor #$ff
		sta paused
l1097:
		rts 

l1098:
		inc fire_pressed
		lda time_lo
		and #$01
		clc 
		adc #$1b
		jmp music_sfx

l10A6:
		lda music_off
		beq l10B5
		lda music_off
		eor #$ff
		sta music_off
		lda #$02
		jmp music_init

l10B5:
		lda music_off
		eor #$ff
		sta music_off
		jmp music_stop

road_advance:
		lda speed
		beq next_segment_row
		dec road_rle_state
		bpl next_segment_row
		inc road_rle_state
		lda #$aa
		sec 
		sbc speed
		asl 
		rol road_rle_state
		jsr skid_tick
		jsr move_objects
		jsr run_event_timers
l10DE:
		lda segment_state
		beq next_script_record
		cmp #$01
		beq l1134
		dec segment_count
		bmi l10EF
; the road is unpacked once a pass by the main loop, after road_advance
next_segment_row:
		rts 

l10EF:
		lda #$00
		sta segment_state
		beq l10DE
		rts 

next_script_record:
		ldy #$00
		sty var_3486
		lda (script_ptr), y
		sta segment_ptr
		iny 
		lda (script_ptr), y
		bne l110A
		dec checkpoints_left
		jmp start_level_script

l110A:
		sta segment_ptr + $1
		iny 
		lda (script_ptr), y
		sta segment_count
		iny 
		lda (script_ptr), y
		sta script_flags
		iny 
		lda (script_ptr), y
		sta script_message
		iny 
		lda (script_ptr), y
		sta script_param
		jsr script_event_flags
		inc segment_state
		iny 
		tya 
		clc 
		adc script_ptr
		sta script_ptr
		lda script_ptr + $1
		adc #$00
		sta script_ptr + $1
l1134:
		ldy #$01
		lda (segment_ptr), y
		bne l113E
		inc segment_state
		rts 

l113E:
		sta road_data_ptr + $1
		dey 
		lda (segment_ptr), y
		sta road_data_ptr
		jsr next_segment_row
		lda segment_ptr
		clc 
		adc #$02
		sta segment_ptr
		lda segment_ptr + $1
		adc #$00
		sta segment_ptr + $1
		rts 

road_rle_state:
		.byte	$00

; RLE row into playfield_buffer, counts road_rows
decode_road_row:
		lda #<playfield_buffer
		sta row_dest_ptr
		lda #>playfield_buffer
		sta row_dest_ptr + $1
		lda road_data_ptr
		pha 
		lda road_data_ptr + $1
		pha 
l1165:
		ldy #$00
		lda (road_data_ptr), y
		cmp #$ff
		bne l119D
		pla 
		sta road_data_ptr + $1
		pla 
		sta road_data_ptr
		lda #<playfield_buffer
		sta road_scan_ptr
		lda #>playfield_buffer
		sta road_scan_ptr_hi
		ldy #$00
l117F:
; self-modified operand of the lda at $117f
road_scan_ptr = * + 1
; ---------------------------------------------------------------- remaining names
road_scan_ptr_hi = * + 2
		lda playfield_buffer + $240	; operand set by decode_road_row
		cmp #$20
		bne l119A
		lda road_scan_ptr
		clc 
		adc #$40
		sta road_scan_ptr
		lda road_scan_ptr_hi
		adc #$00
		sta road_scan_ptr_hi
		iny 
		bne l117F
l119A:
		sty road_rows
		lda curve_char_pos
		sta curve_char
		rts 

; the road under the player's line, before anything is drawn over it: skid_tick pulls the car
; right on $19 and left on any other code below $1a
curve_char_pos = playfield_buffer + 8 * $40 + $20
curve_char:
		.byte	$20

l119D:
		pha 
		iny 
		lda (road_data_ptr), y
		tax 
		iny 
		tya 
		clc 
		adc road_data_ptr
		sta road_data_ptr
		lda road_data_ptr + $1
		adc #$00
		sta road_data_ptr + $1
		lda row_dest_ptr
		sec 
		sbc #$01
		sta road_fill_operand
		lda row_dest_ptr + $1
		sbc #$00
		sta road_fill_operand + $1
		txa 
		clc 
		adc row_dest_ptr
		sta row_dest_ptr
		bcc l11B0
		inc row_dest_ptr + $1
l11B0:
		pla 
; fills the run backwards from its last byte; a run length of 0 is not in the road data
l11B2:
road_fill_operand = * + 1
		sta $ffff, x	; operand set to row_dest_ptr - 1 above
		dex 
		bne l11B2
		jmp l1165

; the backdrop object (type $16: 32 x 8 chars, then their colours) on the 8 rows above the
; horizon, at scroll_x; rows above the playfield are left out
backdrop_chars = shapes + $a85
backdrop_colours = backdrop_chars + $100

draw_backdrop:
		ldx backdrop_slot
		beq backdrop_done
		stx obj_index
		lda road_rows
		sta obj_row, x
		lda scroll_x
		sta obj_x, x
		lda #<backdrop_chars
		sta backdrop_char_src
		sta backdrop_colour_src
		lda #>backdrop_chars
		sta backdrop_char_src + $1
		lda #>backdrop_colours
		sta backdrop_colour_src + $1
		lda road_rows
		sec 
		sbc #$08
		sta backdrop_row
backdrop_row_loop:
		ldy backdrop_row
		bmi backdrop_next_row
		lda row_ptr_lo, y
		clc 
		adc scroll_x
		sta backdrop_char_dest
		sta backdrop_colour_dest
		lda row_ptr_hi, y
		adc #$00
		sta backdrop_char_dest + $1
		adc #>(colour_buffer - playfield_buffer)
		sta backdrop_colour_dest + $1
		ldx #$1f
		clc 
backdrop_column:
backdrop_char_src = * + 1
		lda $ffff, x
		adc #$24		; char codes $c1-$cb: never carries
backdrop_char_dest = * + 1
		sta $ffff, x
backdrop_colour_src = * + 1
		lda $ffff, x
backdrop_colour_dest = * + 1
		sta $ffff, x
		dex 
		bpl backdrop_column
backdrop_next_row:
		lda backdrop_char_src
		clc 
		adc #$20
		sta backdrop_char_src
		sta backdrop_colour_src
		bcc backdrop_same_page
		inc backdrop_char_src + $1
		inc backdrop_colour_src + $1
backdrop_same_page:
		inc backdrop_row
		lda backdrop_row
		cmp road_rows
		bne backdrop_row_loop
backdrop_done:
		rts 

backdrop_row:
		.byte	$00

; the 32 visible columns of the 19 playfield rows, from scroll_x on, to rows 6-24 of a screen
copy_playfield_rows .macro screen
-
.for copy_row in range($13)
		lda playfield_buffer + copy_row * $40, x
		sta \screen + $f4 + copy_row * $28, y
.endfor
		inx 
		iny 
		cpy #$20
		bne -
.endmacro

; back buffer screen, then flip screen_buffer
copy_playfield:
		ldx scroll_x
		ldy #$00
		lda screen_buffer
		pha 
		bmi copy_to_screen_0
		#copy_playfield_rows screen_1
		beq copy_playfield_done

copy_to_screen_0:
		#copy_playfield_rows screen_0
copy_playfield_done:
		pla 
		eor #$ff
		sta screen_buffer
		inc splits_dirty
		rts 

; colour_buffer to colour RAM
copy_colours:
		lda vic_raster
		cmp #$b0
		bne copy_colours
		ldx scroll_x
		ldy #$00
l1229:
		lda colour_buffer, x
		sta color_ram + $f4, y
		lda colour_buffer + $40, x
		sta color_ram + $11c, y
		lda colour_buffer + $80, x
		sta color_ram + $144, y
		lda colour_buffer + $c0, x
		sta color_ram + $16c, y
		lda colour_buffer + $100, x
		sta color_ram + $194, y
		lda colour_buffer + $140, x
		sta color_ram + $1bc, y
		lda colour_buffer + $180, x
		sta color_ram + $1e4, y
		lda colour_buffer + $1c0, x
		sta color_ram + $20c, y
		lda colour_buffer + $200, x
		sta color_ram + $234, y
		lda colour_buffer + $240, x
		sta color_ram + $25c, y
		lda colour_buffer + $280, x
		sta color_ram + $284, y
		lda colour_buffer + $2c0, x
		sta color_ram + $2ac, y
		lda colour_buffer + $300, x
		sta color_ram + $2d4, y
		lda colour_buffer + $340, x
		sta color_ram + $2fc, y
		lda colour_buffer + $380, x
		sta color_ram + $324, y
		lda colour_buffer + $3c0, x
		sta color_ram + $34c, y
		lda colour_buffer + $400, x
		sta color_ram + $374, y
		lda colour_buffer + $440, x
		sta color_ram + $39c, y
		lda colour_buffer + $480, x
		sta color_ram + $3c4, y
		inx 
		iny 
		cpy #$20
		bne l1229
		rts 

move_objects:
		ldx #$23
l12A4:
		stx obj_index
		lda obj_type, x
		beq l12E6
		cmp #$14
		beq l12E6
		lda obj_flags, x
		and #$04
		bne l12E6
		lda obj_type, x
		cmp #$15
		bne l12D1
		lda obj_distance, x
		sec 
		sbc #$05
		sta obj_distance, x
		lda obj_distance_hi, x
		sbc #$00
		sta obj_distance_hi, x
		jmp l12E3

l12D1:
		lda obj_distance, x
		sec 
		sbc #$05
		sta obj_distance, x
		bpl l12E3
		lda #$00
		sta obj_type, x
		beq l12E6
l12E3:
		jsr update_object_frame
l12E6:
		dex 
		bne l12A4
		jsr animate_bands
		jsr animate_bands
animate_bands:
		ldx #$ff
l12F1:
		inx 
		lda band_positions, x
		cmp #$fe
		beq l1305
		sec 
		sbc #$01
l12FC:
		sta band_positions, x
		bpl l12F1
		lda #$00
		beq l12FC

l1305:
		lda band_positions
		cmp #$19
		bne l132F
		lda #$23
		sta band_positions
		lda #$1e
		sta band_positions + $1
		lda #$19
		sta band_positions + $2
		lda #$14
		sta band_positions + $3
		lda #$0f
		sta band_positions + $4
		lda #$0a
		sta band_positions + $5
		lda #$05
		sta band_positions + $6
l132F:
		rts 

clear_back_sprites:
		ldy #$07
l1332:
		lda #$8b
		sta back_sprites + $a, y
		lda #$00
		sta back_sprites + $2a, y
		dey 
		bpl l1332
		rts 

; Draws the objects far to near: by distance from sprite_limit down to 0, and within one
; distance by slot from $23 down to 1, as the original's scan of every slot for every distance
; did. One pass over the slots puts each drawable object in a linked list per distance; adding
; the slots in rising order leaves each list highest slot first.
DRAW_DISTANCES = $2d		; objects at this distance or further are not drawn

build_sprites:
		jsr clear_back_sprites
		lda #$00
		ldx #DRAW_DISTANCES - 1
clear_distance_heads:
		sta distance_head, x
		dex 
		bpl clear_distance_heads
		ldx #$01
bucket_slot:
		lda obj_type, x
		beq next_bucket_slot
		lda obj_flags, x
		and #$04
		bne next_bucket_slot
		ldy obj_distance, x
		cpy #DRAW_DISTANCES
		bcs next_bucket_slot
		cpy sprite_limit
		beq add_to_bucket
		bcs next_bucket_slot
add_to_bucket:
		lda distance_head, y
		sta slot_next, x
		txa 
		sta distance_head, y
next_bucket_slot:
		inx 
		cpx #$24
		bne bucket_slot
		ldy #DRAW_DISTANCES - 1
draw_distance_list:
		ldx distance_head, y
		beq next_draw_distance
		sty draw_distance
draw_list_slot:
		stx obj_index
		jsr draw_object
		ldx obj_index
		lda slot_next, x
		tax 
		bne draw_list_slot
		ldy draw_distance
next_draw_distance:
		dey 
		bpl draw_distance_list
		inc back_sprites_ready
l136E:
		rts 

; first slot at each distance, 0 for none
distance_head:
		.fill	DRAW_DISTANCES, $00
; next slot at the same distance, 0 for none
slot_next:
		.fill	$24, $00

draw_object:
		lda obj_type, x
		cmp #$14
		beq l1396
		cmp #$17
		beq l1396
		cmp #$18
		beq l1396
		cmp #$11
		beq l1396
		cmp #$10
		beq l1396
		cmp #$13
		beq l1396
		cmp #$1a
		beq l136E
		jsr set_object_row
		jsr set_object_x
		beq l136E
l1396:
		jmp draw_object_shape

draw_object_shape:
		lda obj_flags, x
		and #$80
		bne l13A3
		jmp l14C6

l13A3:
		lda obj_frame_lo, x
		sta obj_frame_ptr
		lda obj_frame_hi, x
		sta obj_frame_ptr + $1
		lda #$15
		sta draw_width
		lda #$15
		sta draw_height
		lda #$00
		sta draw_sprite_count
		lda obj_x, x
		sec 
		sbc scroll_x
		clc 
		adc #$03
		ldy #$20
		jsr scale_position
		sta draw_x_lo
		sty draw_x_hi
		sta draw_x0_lo
		sty draw_x0_hi
		lda obj_row, x
		sec 
		sbc obj_height, x
		ldy obj_frame, x
		cpy #$04
		bcs l1413
		sec 
		sbc obj_height, x
		ldy #$2a
		sty draw_width
		ldy #$30
		sty draw_height
		pha 
		lda obj_width, x
		asl 
		asl 
		sta temp
		lda draw_x0_lo
		sec 
		sbc temp
		sta draw_x0_lo
		sta draw_x_lo
		lda draw_x0_hi
		sbc #$00
		sta draw_x0_hi
		sta draw_x_hi
		pla 
l1413:
		clc 
		adc #$06
		ldy #$38
		jsr scale_position
		sta draw_y
		sty draw_y_hi
		lda obj_width, x
		sta blit_width
		lda obj_height, x
		sta blit_rows
l142B:
		ldy blit_width
l142D:
		sty script_offset
		jsr find_free_sprite
		bmi l148B
		lda draw_y
		sta back_sprites + $22, y
		lda obj_colour, x
		bmi l1442
		sta back_sprites + $2, y
l1442:
		lda draw_width
		cmp #$15
		beq l144C
		sta back_sprites + $2a, y
l144C:
		sty temp
		ldy draw_sprite_count
		inc draw_sprite_count
		lda (obj_frame_ptr), y
		ldy temp
		clc 
		adc #$8c
		sta back_sprites + $a, y
		lda draw_x_hi
		bne l146C
		lda draw_x_lo
		cmp #$40
		bcc l1477
		bcs l147C

l146C:
		cmp #$02
		bcs l1477
		lda draw_x_lo
		cmp #$20
		bcc l147C
l1477:
		lda #$8b
		sta back_sprites + $a, y
l147C:
		tya 
		asl 
		tay 
		lda draw_x_lo
		sta back_sprites + $12, y
		lda draw_x_hi
		sta back_sprites + $13, y
l148B:
		ldy script_offset
		lda draw_x_lo
		clc 
		adc draw_height
		sta draw_x_lo
		lda draw_x_hi
		adc #$00
		sta draw_x_hi
		dey 
		dey 
		dey 
		bne l142D
		lda draw_y
		clc 
		adc draw_width
		sta draw_y
		lda draw_x0_lo
		sta draw_x_lo
		lda draw_x0_hi
		sta draw_x_hi
		dec blit_rows
		dec blit_rows
		dec blit_rows
		beq l14C5
		jmp l142B

l14C5:
		rts 

l14C6:
		lda obj_x, x
		bmi l14C5
		cmp #$3f
		bcs l14C5
		lda #$40
		sec 
		sbc obj_x, x
		cmp obj_width, x
		bcc l14DD
		lda obj_width, x
l14DD:
		sta blit_width
		lda obj_row, x
		sec 
		sbc obj_height, x
		bpl l1516
		eor #$ff
		clc 
		adc #$01
		cmp obj_height, x
		bcs l14C5
		sta temp
		tay 
		lda #$00
		clc 
l14F8:
		adc obj_width, x
		dey 
		bne l14F8
		adc obj_frame_lo, x
		sta blit_src
		lda obj_frame_hi, x
		adc #$00
		sta blit_src + $1
		lda obj_height, x
		sec 
		sbc temp
		sta blit_rows
		lda #$00
		beq l1527

l1516:
		pha 
		lda obj_frame_lo, x
		sta blit_src
		lda obj_frame_hi, x
		sta blit_src + $1
		lda obj_height, x
		sta blit_rows
		pla 
l1527:
		tay 
		lda row_ptr_lo, y
		clc 
		adc obj_x, x
		sta blit_dest
		lda row_ptr_hi, y
		adc #$00
		sta blit_dest + $1
		lda #$40
		sta blit_dest_step
		lda obj_width, x
		sta blit_src_step
		jsr blit_object
		ldx obj_index
l1546:
		rts 

find_free_sprite:
		ldy #$07
l1549:
		lda back_sprites + $a, y
		cmp #$8b
		beq l1546
		dey 
		bpl l1549
		rts 

draw_x_lo:
		.byte	$88
draw_x_hi:		.byte	$00
draw_y:		.byte	$a5
draw_y_hi:		.byte	$00
draw_x0_lo:		.byte	$88
draw_x0_hi:		.byte	$00
draw_width:		.byte	$15
draw_height:		.byte	$15
draw_sprite_count:		.byte	$04

; A * Y (8x8 multiply), result in A/Y
scale_position:
		pha 
		lda #$00
		sta temp_hi
		pla 
		asl 
		rol temp_hi
		asl 
		rol temp_hi
		asl 
		rol temp_hi
		sta temp
		tya 
		adc temp
		sta temp
		lda temp_hi
		adc #$00
		tay 
		lda temp
l157A:
		rts 

update_object_frame:
		lda obj_distance, x
		cmp sprite_limit
		bcs l157A
		lda obj_shape_lo, x
		sta obj_frame_ptr
		lda obj_shape_hi, x
		sta obj_frame_ptr + $1
		lda obj_type, x
		cmp #$16
		bne l15B2
		ldy #$00
		lda (obj_frame_ptr), y
		sta obj_width, x
		iny 
		lda (obj_frame_ptr), y
		sta obj_height, x
		lda obj_shape_lo, x
		clc 
		adc #$02
		sta obj_frame_lo, x
		lda obj_shape_hi, x
		adc #$00
		sta obj_frame_hi, x
		rts 

l15B2:
		lda obj_flags, x
		and #$80
		beq l15BD
		ldy #$0e
		bne l15C3

l15BD:
		ldy #$04
		lda (obj_frame_ptr), y
		asl 
		tay 
l15C3:
		lda lane_table_ptrs, y
		sta lane_table_operand
		lda lane_table_ptrs + $1, y
		sta lane_table_operand + $1
		ldy obj_distance, x
lane_table_operand = * + 1
		lda lane_table_0, y	; operand set by update_object_frame
		sta obj_frame, x
		pha 
		lda obj_flags, x
		and #$80
		beq l15E4
		pla 
		and #$03
		pha 
l15E4:
		pla 
		sta temp
		asl 
		asl 
		adc temp
		tay 
		lda (obj_frame_ptr), y
		sta obj_width, x
		iny 
		lda (obj_frame_ptr), y
		sta obj_height, x
		iny 
		lda obj_shape_lo, x
		clc 
		adc (obj_frame_ptr), y
		sta obj_frame_lo, x
		iny 
		lda (obj_frame_ptr), y
		adc obj_shape_hi, x
		sta obj_frame_hi, x
		lda obj_flags, x
		and #$80
		beq l162D
		iny 
		lda (obj_frame_ptr), y
		sta obj_colour, x
		lda obj_width, x
		asl 
		clc 
		adc obj_width, x
		sta obj_width, x
		lda obj_height, x
		asl 
		clc 
		adc obj_height, x
		sta obj_height, x
l162D:
		rts 

set_object_row:
		ldy obj_distance, x
		lda road_rows
		cmp #$08
		bcc l1639
		lda #$07
l1639:
		clc 
		adc perspective_table, y
		cmp #$12
		bcc l1643
		lda #$12
l1643:
		sta obj_row, x
		rts 

l1647:
		lda #$00
		rts 

; x from the road edges on the object's row
set_object_x:
		lda obj_row, x
		jsr object_row_ptr
		lda obj_flags, x
		and #$03
		beq l1685
		cmp #$01
		beq l16A6
		ldy #$3f
		lda (row_dest_ptr), y
		cmp #$22
		bcs l1647
l1663:
		lda (row_dest_ptr), y
		dey 
		cmp #$20
		bne l1663
		lda obj_flags, x
		and #$80
		bne l167D
		lda obj_row, x
		lsr 
		sta temp
		tya 
		clc 
		adc temp
		bne l1681
l167D:
		tya 
		clc 
		adc #$02
l1681:
		sta obj_x, x
		rts 

l1685:
		jsr find_road_edge
		cpy #$01
		bne l168F
		lda #$00
		rts 

l168F:
		sty temp
		ldy obj_row, x
		lda obj_lane, x
		sec 
		sbc width_table, y
		bpl l169F
		lda #$00
l169F:
		clc 
		adc temp
		sta obj_x, x
		rts 

l16A6:
		jsr find_road_edge
		dey 
		dey 
		lda (row_dest_ptr), y
		cmp #$22
		beq l1647
		iny 
		iny 
		lda obj_flags, x
		and #$80
		bne l16C6
		lda obj_row, x
		lsr 
		sta temp
		tya 
		sec 
		sbc temp
		bne l16C7
l16C6:
		tya 
l16C7:
		sec 
		sbc obj_width, x
		sta obj_x, x
l16CE:
		rts 

find_road_edge:
		ldy #$00
l16D1:
		lda (row_dest_ptr), y
		iny 
		cmp #$20
		bne l16D1
		rts 

; BUG: flashes the border forever when all slots are taken
find_free_object:
		ldx #$23
l16DB:
		lda obj_type, x
		beq l16E3
		dex 
		bne l16DB
l16E3:
		txa 
		sta obj_index
		bne l16EE
l16E8:
		inc border_color
		jmp l16E8

l16EE:
		rts 

; A type, X flags, new_obj_distance
create_object:
		stx new_obj_flags
		sta new_obj_type
		jsr find_free_object
		beq l16CE
		lda new_obj_type
		sta obj_type, x
		sta obj_handler, x
		lda new_obj_distance
		bne l1706
		lda #$38
l1706:
		sta obj_distance, x
		jsr set_object_shape
		lda new_obj_flags
		and #$87
		sta obj_flags, x
		jmp update_object_frame

set_object_shape:
		lda obj_type, x
		asl 
		tay 
		lda obj_shape_table, y
		sta obj_shape_lo, x
		lda obj_shape_table + $1, y
		sta obj_shape_hi, x
		rts 

script_event_flags:
		sty script_offset
		lda script_flags
		beq l1747
		and #$40
		beq l1735
		jsr script_timer_event
l1735:
		lda script_flags
		and #$08
		beq l173E
		jsr show_message
l173E:
		lda script_flags
		and #$04
		beq l1747
		jsr script_run_event
l1747:
		lda script_flags
		and #$10
		beq l1750
		jsr script_event_176d
l1750:
		lda script_flags
		and #$80
		beq l1759
		jsr script_set_colours
l1759:
		ldy script_offset
		rts 

script_set_colours:
		lda script_param
		pha 
		and #$0f
		sta road_colour_2
		pla 
		lsr 
		lsr 
		lsr 
		lsr 
		sta road_colour_1
		rts 

script_event_176d:
		lda script_param
		pha 
		and #$0f
		ora #$80
		sta event_timers + $4
		pla 
		lsr 
		lsr 
		lsr 
		lsr 
		sta event_timers + $6
		rts 

script_run_event:
		lda script_message
		jsr get_event_handler
		jmp (jump_vector)

script_timer_event:
		bit script_flags
		bvc l17A1
		lda script_param
		and #$0f
		sta event_timers
		lda script_param
		lsr 
		lsr 
		lsr 
		lsr 
		beq l17A0
		ora #$80
		sta event_timers + $2
l17A0:
		rts 

l17A1:
		lda script_flags
		and #$01
		beq l17AC
		lda #$00
		sta event_timers
l17AC:
		lda script_flags
		and #$02
		beq l17A0
		lda #$00
		sta event_timers + $2
		rts 

show_message:
		lda #$14
		sta message_time_left
		ldx #<message_prefix
		ldy #>message_prefix
		jsr print_string
		lda script_message
		sta message_index
		ldx #<message_texts
		ldy #>message_texts
		jmp print_nth_string

message_tick:
		lda message_time_left
		bmi l1803
		beq l17EF
		dec message_time_left
		and #$02
		beq restore_status_line
		ldx #<message_prefix
		ldy #>message_prefix
		jsr print_string
		lda message_index
		ldx #<message_texts
		ldy #>message_texts
		jmp print_nth_string

l17EF:
		dec message_time_left
restore_status_line:
		ldx #$18
l17F4:
		lda status_line, x
		sta screen_0 + $d1, x
		lda status_line_colour, x
		sta color_ram + $d1, x
		dex 
		bpl l17F4
l1803:
		rts 

get_event_handler:
		asl 
		tay 
		lda event_handler_table, y
		sta jump_vector
		lda event_handler_table + $1, y
		sta jump_vector + $1
		rts 

run_event_timers:
		lda #$00
		sta new_obj_distance
		ldy #$06
l1817:
		lda event_timers, y
		beq l1836
		ldx event_timers + $1, y
		bne l1831
		tya 
		pha 
		lda event_timers, y
		jsr get_event_handler
		jsr jmp_vector
		jsr event_timer_reset
		pla 
		tay 
l1831:
		dex 
		txa 
		sta event_timers + $1, y
l1836:
		dey 
		dey 
		bpl l1817
		rts 

event_timer_reset:
		lda obj_flags, x
		and #$80
		beq l1860
		lda obj_type, x
		cmp #$04
		beq l185D
		cmp #$0c
		beq l185D
		cmp #$0d
		beq l185D
		cmp #$02
		beq l1860
		cmp #$03
		beq l1860
		cmp #$01
		beq l1863
l185D:
		ldx #$14
		rts 

l1860:
		ldx #$03
		rts 

l1863:
		ldx #$0a
		rts 

object_row_ptr:
		tay 
		lda row_ptr_lo, y
		sta row_dest_ptr
		lda row_ptr_hi, y
		sta row_dest_ptr + $1
		rts 

; 19 rows of playfield_buffer
row_ptr_lo:
		.byte	<(playfield_buffer + range(19) * $40)
row_ptr_hi:
		.byte	>(playfield_buffer + range(19) * $40)

run_object_handlers:
		lda #$01
		sta handler_index
		ldx #$23
l189F:
		stx obj_index
		lda obj_type, x
		beq l18CE
		lda obj_flags, x
		and #$04
		bne l18CE
		lda obj_handler, x
		asl 
		tay 
		lda obj_handler_table, y
		sta jump_vector
		lda obj_handler_table + $1, y
		sta jump_vector + $1
		lda obj_type, x
		cmp #$15
		bne l18CB
		lda obj_distance_hi, x
		bmi l18CB
		inc handler_index
l18CB:
		jsr jmp_vector
l18CE:
		dex 
		bne l189F
		lda handler_index
		sta position
		rts 

handler_index:
		.byte	$07

jmp_vector:
		jmp (jump_vector)


game_init:
		sei 
		jsr screen_off
		jsr clear_variables
		jsr keyboard_init
		jsr clear_objects
		jsr print_init
		jsr print_window
		jsr clear_screens
		jsr video_init
		sei 
		jsr draw_hud
		jsr flush_keys
		ldx #$04
l1904:
		lda joy_keys_default, x
		sta joy_keys, x
		dex 
		bpl l1904
		lda #$10
		sta scroll_x
		lda #$09
		sta road_rows
		sta raster_temp
		lda #$37
		sta sprite_limit
		jsr compute_bands
		clc 
		jsr event_spawn_player
		jsr create_rivals
		jsr music_stop
		lda #$00
		jsr music_init
		cli 
		rts 

clear_variables:
		ldx #$1e
		ldy #$00
		lda #<event_timers
		sta blit_dest
		lda #>event_timers
		sta blit_dest + $1
		lda #$00
		jsr fill_memory
		ldx #$f0
		lda #$00
l1945:
		sta cpu_port, x
		dex 
		bne l1945
		rts 

level_init:
		sei 
		lda #$00
		jsr music_init
		lda #$0d
		sta road_colour_2
		sta road_colour_1
		jsr fill_colour_buffer
		jsr start_level_script
		lda #$00
		sta speed
		sta gear_delay_count
		sta gear
		lda #$00
		sta checkpoints_left
		sta frames
		lda seconds
		sta minutes
		sta event_timers
		sta event_timers + $1
		sta event_timers + $2
		sta event_timers + $3
		sta event_timers + $4
		sta event_timers + $5
		sta event_timers + $6
		sta event_timers + $7
		ldy level
		dey 
		tya 
		asl 
		tay 
		lda level_time_table, y
		sta time_lo
		lda level_time_table + $1, y
		sta time_hi
		ldy #$16
		jsr create_backdrop
		jsr create_lights
		jsr load_level_graphics
		jsr restore_status_line
		cli 
		rts 

; per level: time to reach the end
level_time_table:
		.word	$0352, $02e4, $0190, $0186, $017c

road_colour_1:
		.byte	$0b
road_colour_2:		.byte	$0b

new_game:
		lda #$01
		sta level
		lda #$03
		sta credits
		lda #$00
		sta score
		sta score + $1
		sta score + $2
		sta title_shown
		rts 

load_level_graphics:
		ldy level
		dey 
		tya 
		asl 
		tay 
		pha 
		lda level_shape_table, y
		sta blit_src
		lda level_shape_table + $1, y
		sta blit_src + $1
		lda #<level_shape
		sta blit_dest
		lda #>level_shape
		sta blit_dest + $1
		ldx #$78
		ldy #$00
		jsr copy_memory
		pla 
		tay 
		lda level_chars_table, y
		sta blit_src
		lda level_chars_table + $1, y
		sta blit_src + $1
		lda #<level_chars
		sta blit_dest
		lda #>level_chars
		sta blit_dest + $1
		ldx #$70
		ldy #$00
		jmp copy_memory

; per level: shape copied to level_shape
level_shape_table:
		.addr	shapes + $a58, shapes + $9f4, shapes + $9f4, shapes + $9f4, shapes + $9f4
; per level: characters copied to $4780
level_chars_table:
		.addr	level1_chars, level2_chars, level2_chars, level2_chars, level2_chars

fill_colour_buffer:
		lda scroll_x
		clc 
		adc #$20
		sec 
		sbc #$20
		sta colour_row_operand
		beq l1A37
		jsr colour_row
l1A37:
		ldx scroll_x
		cpx #$20
		beq l1A7F
		lda road_colour_1
l1A41:
		sta colour_buffer, x
		sta colour_buffer + $40, x
		sta colour_buffer + $80, x
		sta colour_buffer + $c0, x
		sta colour_buffer + $100, x
		sta colour_buffer + $140, x
		sta colour_buffer + $180, x
		sta colour_buffer + $1c0, x
		sta colour_buffer + $200, x
		sta colour_buffer + $240, x
		sta colour_buffer + $280, x
		sta colour_buffer + $2c0, x
		sta colour_buffer + $300, x
		sta colour_buffer + $340, x
		sta colour_buffer + $380, x
		sta colour_buffer + $3c0, x
		sta colour_buffer + $400, x
		sta colour_buffer + $440, x
		sta colour_buffer + $480, x
		inx 
		cpx #$21
		bne l1A41
l1A7F:
		rts 

colour_row:
		ldx #$00
		lda road_colour_2
l1A85:
		sta colour_buffer + $21, x
		sta colour_buffer + $61, x
		sta colour_buffer + $a1, x
		sta colour_buffer + $e1, x
		sta colour_buffer + $121, x
		sta colour_buffer + $161, x
		sta colour_buffer + $1a1, x
		sta colour_buffer + $1e1, x
		sta colour_buffer + $221, x
		sta colour_buffer + $261, x
		sta colour_buffer + $2a1, x
		sta colour_buffer + $2e1, x
		sta colour_buffer + $321, x
		sta colour_buffer + $361, x
		sta colour_buffer + $3a1, x
		sta colour_buffer + $3e1, x
		sta colour_buffer + $421, x
		sta colour_buffer + $461, x
		sta colour_buffer + $4a1, x
		inx 
; set by fill_colour_buffer
colour_row_operand = * + 1
		cpx #$10	; operand set by fill_colour_buffer
		bne l1A85
		rts 

clear_objects:
		ldx #$a7
		ldy #$02
		lda #<obj_type
		sta blit_dest
		lda #>obj_type
		sta blit_dest + $1
		lda #$00
		jmp fill_memory

create_rivals:
		ldy #$05
l1AD7:
		tya 
		pha 
		ldx rival_distance, y
		lda rival_lane, y
		pha 
		lda rival_speed, y
		tay 
		pla 
		jsr event_spawn_rival
		pla 
		tay 
		dey 
		bpl l1AD7
		rts 

rival_distance:
		.byte	$0d, $08, $0f, $14, $22, $1c
rival_lane:
		.byte	$0c, $04, $02, $0e, $05, $0a
rival_speed:
		.byte	$04, $03, $04, $03, $04, $03, $03

print_window:
		ldx #<status_window
		ldy #>status_window
		jmp print_string

start_level_script:
		ldy level
		dey 
		tya 
		asl 
		tay 
		lda level_data, y
		clc 
		adc #$00
		sta script_ptr
		lda level_data + $1, y
		adc #$00
		sta script_ptr + $1
		lda #$00
		sta segment_state
		rts 

clear_screens:
		ldx #$00
l1B26:
		lda #$21
		sta screen_0, x
		sta screen_0 + $100, x
		sta screen_0 + $200, x
		sta screen_0 + $300, x
		sta screen_1, x
		sta screen_1 + $100, x
		sta screen_1 + $200, x
		sta screen_1 + $300, x
		lda #$08
		sta color_ram, x
		sta color_ram + $100, x
		sta color_ram + $200, x
		sta color_ram + $300, x
		dex 
		bne l1B26
		rts 

; keys that act as joystick: up, down, left, right, fire
joy_keys_default:
		.text	"27/,5"

draw_hud:
		lda #<hud_screen_template
		sta blit_src
		lda #>hud_screen_template
		sta blit_src + $1
		lda #<screen_0
		sta blit_dest
		lda #>screen_0
		sta blit_dest + $1
		ldx #$f0
		ldy #$00
		jsr copy_memory
		lda #<hud_colour_template
		sta blit_src
		lda #>hud_colour_template
		sta blit_src + $1
		lda #<color_ram
		sta blit_dest
		lda #>color_ram
		sta blit_dest + $1
		ldx #$f0
		ldy #$00
		jsr copy_memory
		lda #$07
		sta position
		jsr show_gear
		ldx #<level_text
		ldy #>level_text
		jsr print_string
		lda #$00
		tax 
		ldy level
		jsr print_number
		ldx #<gear_text
		ldy #>gear_text
		jmp print_string

gear_text:
		.null	$02, $0b, $01, $01, $03, "LOW", $05, $04, $0b, "HIGH"
level_text:
		.null	$02, $06, $05, $01, $05

; X hi, Y lo of a 50 byte block
load_sprite_block:
		lda #$ff
		sta vic_sprite_enable
		sta vic_sprite_multicolor
		sty sprite_block_ptr
		stx sprite_block_ptr + $1
		ldy #$00
		lda (sprite_block_ptr), y
		sta sprite_multicolor_1
		iny 
		lda (sprite_block_ptr), y
		sta sprite_multicolor_2
		iny 
		ldx #$00
l1BD6:
		lda (sprite_block_ptr), y
		sta vic_sprite_colors, x
		iny 
		inx 
		cpx #$08
		bne l1BD6
		ldx #$00
l1BE3:
		lda (sprite_block_ptr), y
		sta screen_0 + $3f8, x
		sta screen_1 + $3f8, x
		iny 
		inx 
		cpx #$08
		bne l1BE3
		ldx #$00
		stx sprite_x_msb
l1BF5:
		lda (sprite_block_ptr), y
		sta vic_sprite_coords, x
		iny 
		clc 
		lda (sprite_block_ptr), y
		beq l1C01
		sec 
l1C01:
		ror sprite_x_msb
		iny 
		inx 
		inx 
		cpx #$10
		bne l1BF5
		lda sprite_x_msb
		sta vic_sprite_x_high_bits
		ldx #$00
l1C11:
		lda (sprite_block_ptr), y
; operands in colour RAM and I/O register arrays, which would otherwise print as offsets into end_picture
		sta vic_sprite_coords + $1, x
		iny 
		inx 
		inx 
		cpx #$10
		bne l1C11
		ldx #$00
		stx sprite_x_msb
l1C21:
		clc 
		lda (sprite_block_ptr), y
		beq l1C27
		sec 
l1C27:
		ror sprite_x_msb
		iny 
		inx 
		cpx #$08
		bne l1C21
		lda sprite_x_msb
		sta vic_sprite_double_height
		sta vic_sprite_double_width
		rts 

; sprite blocks: mc1, mc2, colours[8], pointers[8], x lo/hi[16], y[8], expand[8]
hud_sprites:
		.byte	$01, $02, $07, $07, $07, $05, $03, $03, $03, $07, $88, $84, $89, $87, $80, $8b
		.byte	$8b, $8a, $21, $00, $39, $00, $51, $00, $ac, $00, $f6, $00, $0e, $01, $26, $01
		.byte	$43, $00, $3d, $3d, $3d, $3d, $3d, $3d, $3d, $3d, $00, $00, $00, $00, $00, $00
		.byte	$00, $00
hud_time_ptrs = hud_sprites + $a
hud_position_ptr = hud_sprites + $d
hud_speed_ptrs = hud_sprites + $e

; shown in the playfield
play_sprites:
		.byte	$01, $00, $0b, $0b, $0b, $0b, $00, $00, $00, $00, $8b, $8b, $8b, $8b, $ba, $ba
		.byte	$ba, $ba, $00, $00, $00, $00, $00, $00, $00, $00, $c7, $00, $b2, $00, $9d, $00
		.byte	$88, $00, $00, $00, $00, $00, $90, $90, $90, $90, $00, $00, $00, $00, $00, $00
		.byte	$00, $00
; built by build_sprites, copied to play_sprites by the IRQ
back_sprites:
		.byte	$01, $00, $0b, $0b, $0b, $0b, $00, $00, $00, $00, $8b, $8b, $8b, $8b, $ba, $ba
		.byte	$ba, $ba, $00, $00, $00, $00, $00, $00, $00, $00, $c7, $00, $b2, $00, $9d, $00
		.byte	$88, $00, $00, $00, $00, $00, $90, $90, $90, $90, $00, $00, $00, $00, $00, $00
		.byte	$00, $00

video_init:
		cli 
		sei 
		lda cia2_direction_a
		ora #$03
		sta cia2_direction_a
		lda cia2_port_a
		and #$fc
		ora #$02
		sta cia2_port_a
		lda #$18
		sta vic_control_2
		lda #$42
		sta vic_memory_setup
		lda #$1b
		sta vic_control_1
		lda #$35
		sta cpu_port
		lda #$01
		sta vic_irq_status
		sta vic_irq_enable
		lda #$7f
		sta cia1_irq_control
		lda #<irq
		sta cpu_vectors + $4
		lda #>irq
		sta cpu_vectors + $5
		lda #<nmi
		sta cpu_vectors
		lda #>nmi
		sta cpu_vectors + $1
		lda #$00
		jsr set_irq_chain
		cli 
		rts 

nmi:
		rti 


irq:
		pha 
		txa 
		pha 
		tya 
		pha 
		lda #$01
		sta vic_irq_status
		jmp (irq_vector)

irq_return:
		pla 
		tay 
		pla 
		tax 
		pla 
		rti 

set_irq_chain:
		sei 
		asl 
		tay 
		lda irq_chain_table, y
		sta irq_vector
		lda irq_chain_table + $1, y
		sta irq_vector + $1
		cli 
		rts 

set_raster:
		sta vic_raster
		lda vic_control_1
		and #$7f
		sta vic_control_1
		rts 

irq_vector:
		.addr	irq_main

irq_phase:
		.byte	$01

irq_chain_table:
		.addr	irq_main, irq_chain_1, irq_chain_2

irq_chain_1:
		lda irq_phase
		beq irq_hud
		jmp l1EA7

irq_chain_2:
		jmp l1D93

l1D93:
		lda #$fe
		jsr set_raster
		pla 
		pla 
		pla 
		jmp kernal_irq

irq_main:
		lda irq_phase
		beq irq_hud
		cmp #$01
		beq irq_playfield
		jmp irq_band

; top of the screen: HUD, keyboard, music
irq_hud:
		lda #$00
		sta border_color
		lda #$4b
		jsr set_raster
		inc irq_phase
		inc irq_frames
		lda #$42
		sta vic_memory_setup
		lda hud_bg_colours
		sta background_color
		lda hud_bg_colours + $1
		sta background_color_1
		lda hud_bg_colours + $2
		sta background_color_2
		lda #$01
		sta frame_done
		ldx #>hud_sprites
		ldy #<hud_sprites
		jsr load_sprite_block
		lda back_sprites_ready
		beq l1DED
		ldx #$31
l1DE1:
		lda back_sprites, x
		sta play_sprites, x
		dex 
		bpl l1DE1
		inx 
		stx back_sprites_ready
l1DED:
		jsr scan_keyboard
		jsr draw_skid_marks
		lda splits_dirty
		beq l1E02
		lda #$00
		sta splits_dirty
		lda road_rows
		sta raster_temp
		jsr compute_bands
l1E02:
		jsr music_play
		jmp irq_return

irq_playfield:
		inc irq_phase
		lda #$03
		jsr band_raster_line
		jsr set_raster
		lda #$00
		sta band_colour_toggle
		ldx #>play_sprites
		ldy #<play_sprites
		jsr load_sprite_block
		lda screen_buffer
		bmi l1E27
		lda #$40
		bne l1E29

l1E27:
		lda #$50
l1E29:
		nop 
		nop 
		nop 
		nop 
		sta vic_memory_setup
		lda play_bg_colours
		sta background_color
		lda play_bg_colours + $1
		sta background_color_1
		lda play_bg_colours + $2
		sta background_color_2
		jmp irq_return

; background colour bands
irq_band:
		lda band_colour_toggle
		bmi l1E50
		lda #$0b
		ldy #$ff
		bmi l1E54

l1E50:
		lda #$0c
		ldy #$00
l1E54:
		sty band_colour_toggle
		sta background_color
		ldy irq_phase
		dey 
		lda band_lines, y
		cmp #$fe
		beq l1E6E
		jsr set_raster
		inc irq_phase
		jmp irq_return

l1E6E:
		jsr set_raster
		lda #$00
		sta irq_phase
		jmp irq_return

band_colour_toggle:
		.byte	$ff

compute_bands:
		ldx #$00
l1E7C:
		ldy band_positions, x
		bmi l1E8D
		lda perspective_table, y
		jsr band_raster_line
		sta band_lines, x
		inx 
		bne l1E7C
l1E8D:
		tya 
		sta band_lines, x
		rts 

band_raster_line:
		clc 
		adc #$03
		adc raster_temp
		asl 
		asl 
		asl 
		adc #$32
		cmp #$62
		bcc l1EA4
		cmp #$fe
		bcc l1EA6
l1EA4:
		lda #$fe
l1EA6:
		rts 

l1EA7:
		lda #$fe
		jsr set_raster
		lda #$00
		sta irq_phase
		jmp irq_return

obj_none:
		rts 

obj_checkpoint:
		lda obj_distance, x
		cmp #$1e
		bcs obj_none
		dec checkpoints_left
		lda #$00
		sta obj_type, x
		rts 

obj_bonus_marker:
		lda obj_distance, x
		cmp #$08
		bcs obj_none
		dec bonus_trigger
		rts 

obj_car:
		lda crash_state
		bne l1EE8
		lda #$06
		sta collision_range
		jsr test_collision
		beq l1F1F
		lda #$01
		sta crash_state
		lda #$00
		sta anim_index
l1EE8:
		rts 

obj_hazard:
		lda vic_raster
		and #$03
		bne obj_char_obstacle
		lda #$1a
		jsr play_sfx
obj_char_obstacle:
		lda crash_state
		bne l1F1F
		lda #$06
		sta collision_range
		bne l1F06
obj_barrier:
		lda #$0a
		sta collision_range
l1F06:
		jsr test_collision
		beq l1F1F
		inc debug_barrier_count
		ldy speed
		cpy #$32
		bcs l1F17
		lda #$01
l1F17:
		sta crash_state
		lda #$00
		sta anim_index
l1F1F:
		rts 

obj_ramp:
		lda #$0a
		sta collision_range
		jsr test_collision
		beq l1F1F
		lda speed
		cmp #$32
		bcc l1F3A
		lda #$ff
		sta crash_state
		lda #$00
		beq l1F3C

l1F3A:
		lda #$01
l1F3C:
		sta speed
		rts 

obj_slow_patch:
		lda vic_raster
		and #$07
		bne l1F4C
		lda #$19
		jsr play_sfx
l1F4C:
		lda crash_state
		bne l1F1F
		lda #$0a
		sta collision_range
		jsr test_collision
		beq l1F1F
		lda #$14
		jmp slow_down

slow_down:
		sta temp
		lda speed
		sec 
		sbc temp
		cmp #$af
		bcc l1F6E
		lda #$00
l1F6E:
		sta speed
		rts 

check_level_end:
		lda checkpoints_left
		bpl l1F1F
		lda speed
		bne l1F1F
level_complete:
		jsr update_hud
		jsr checkpoint_screen
		jsr long_delay
		jsr restore_status_line
		jsr short_delay
		jsr time_bonus_screen
		jsr long_delay
		jsr restore_status_line
		jsr short_delay
		jsr position_bonus_screen
		jsr long_delay
		jsr restore_status_line
		inc level
		lda level
		cmp #$06
		bne l1FAC
		jmp game_finished

l1FAC:
		jmp restart_level

bonus_message:
		lda bonus_trigger
		beq l1FD4
		jsr position_bonus
		lda message_time_left
		bpl l1FD4
		ldy bonus_index
		lda bonus_messages, y
		beq l1FCC
		sta script_message
		inc bonus_index
		jmp show_message

l1FCC:
		lda #$00
		sta bonus_trigger
		sta bonus_index
l1FD4:
		rts 

position_bonus:
		lda bonus_index
		bne l1FD4
		lda #$64
		sta mul_result + $2
		lda position
		sta mul_result
		lda #$00
		sta mul_result + $1
		jsr multiply_16x8
		lda #$0a
		sta mul_result + $2
		lda mul_operand
		sta mul_result
		lda mul_operand + $1
		sta mul_result + $1
		jsr multiply_16x8
		lda #$28
		sec 
		sbc mul_operand
		sta temp
		lda #$23
		sbc mul_operand + $1
		sta temp_hi
		lda score
		clc 
		adc temp
		sta score
		lda score + $1
		adc temp_hi
		sta score + $1
		lda score + $2
		adc #$00
		sta score + $2
		jsr time_bonus
		rts 

time_bonus:
		ldy level
		dey 
		tya 
		asl 
		tay 
		lda level_bonus_table, y
		clc 
		adc time_lo
		sta time_lo
		lda level_bonus_table + $1, y
		adc time_hi
		sta time_hi
		rts 

bonus_index:
		.byte	$00
bonus_trigger:		.byte	$00
bonus_messages:
		.byte	$10, $11, $12, $00

level_bonus_table:
		.word	$0000, $012c, $0064, $00b4, $005a

out_of_time:
		lda continue_timer
		beq l2092
		lda #$00
		sta continue_timer
		ldx #<out_of_time_text
		ldy #>out_of_time_text
		jsr print_with_prefix
		jsr long_delay
		ldx #<credits_text
		ldy #>credits_text
		jsr print_with_prefix
		lda #$00
		tax 
		ldy credits
		jsr print_number
		jsr long_delay
		jsr restore_status_line
		lda credits
		beq l20A2
		ldx #<continue_text
		ldy #>continue_text
		jsr print_with_prefix
l2082:
		jsr get_key
		beq l2082
		cmp #$59
		beq use_credit
		cmp #$4e
		beq l20A2
		jmp l2082

l2092:
		lda time_lo
		and #$07
		bne l20A1
		lda time_flash
		eor #$ff
		sta time_flash
l20A1:
		rts 

l20A2:
		jmp game_over

use_credit:
		dec credits
		lda #$00
		sta score
		sta score + $1
		sta score + $2
		jmp restart_level

game_over:
		ldx #<game_over_text
		ldy #>game_over_text
		jsr print_with_prefix
		jsr long_delay
		jsr long_delay
		jsr show_title
		jsr wait_key
		jmp start

show_title:
		jsr clear_window
		ldx #<(failed_text + $7)
		ldy #>(failed_text + $7)
		jsr print_string
		jsr long_delay
		jmp wait_key

title_screen:
		jsr clear_window
		jsr failed_screen
		ldx #<title_text
		ldy #>title_text
		jsr print_string
		jsr long_delay
		jsr long_delay
		jmp long_delay

title_text:
		.text	$02, $0d, $01, $01, $06, "CISCO HEAT TM", $05, $05, $01, $07, $04, $0c, "FROM IMA"
		.text	"GEWORKS", $05, $01, $02, $05, $05, "WRITTEN BY ICE SOFTW"
		.text	"ARE", $05, $01, $02, "PROGRAMMED BY JAMES MACDON"
		.text	"ALD", $05, "PRODUCED BY IAN MORRISON", $05, "GRA"
		.text	"PHICS ALAN GRIER", $05, $05, $01, $01, "C 1991  JALE"
		.text	"CO LTD", $05, $01, $06, $05, "THIS GAME HAS BEEN MAN"
		.text	"UFACTURED UNDER", $05, "LICENCE FROM JAL"
		.text	"ECO LTD   JAPAN", $05, "IMAGEWORKS IS A "
		.null	"BRAND NAME OF", $05, "MIRRORSOFT LTD"

clear_window:
		sei 
		lda #$01
		jsr set_irq_chain
		lda #$00
		sta player_active
		cli 
		ldx #<failed_text
		ldy #>failed_text
		jsr print_string
failed_screen:
		lda #<screen_0_play
		sta blit_dest
		lda #>screen_0_play
		sta blit_dest + $1
		ldx #$f8
		ldy #$02
		lda #$13
		jmp fill_memory

failed_text:
		.text	$06, $00, $06, "(", $13, $0a, $00, $02, $07, $07, $01, $07, "YOU HAVE FAILED TO F"
		.text	"INISH", $02, $08, $0d, $01, $06, "PRESS A KEY TO TRY AGA"
		.text	"IN ", $00

game_finished:
		jsr clear_window
		ldx #<end_window
		ldy #>end_window
		jsr print_string
end_sequence:
		sei 
		lda #$37
		sta cpu_port
		lda #$00
		sta vic_irq_enable
		lda #$81
		sta cia1_irq_control
		lda #<irq
		sta kernal_irq_vector
		lda #>irq
		sta kernal_irq_vector + $1
		lda #<nmi
		sta kernal_nmi_vector
		lda #>nmi
		sta kernal_nmi_vector + $1
		lda #$00
		sta vic_sprite_enable
		lda #<return
		sta kernal_chrout_vector	; KERNAL output goes nowhere
		lda #>return
		sta kernal_chrout_vector + $1
		lda #$02
		jsr set_irq_chain
		cli 
		lda #<(wiped_loader + $3b)
		sta end_loader_param
		lda #>(wiped_loader + $3b)
		sta wiped_loader + $39
		lda #$06
		sta wiped_loader + $3a
		lda #<shapes
		sta wiped_loader + $36
		lda #>shapes
		sta wiped_loader + $37
		jsr show_end_picture
		sei 
		lda #$35
		sta cpu_port
		lda #<end_bitmap
		sta blit_dest
		lda #>end_bitmap
		sta blit_dest + $1
		lda #<shapes
		sta blit_src
		lda #>shapes
		sta blit_src + $1
		ldx #$40
		ldy #$1f
		jsr copy_memory
		lda #<charset_play
		sta blit_dest
		lda #>charset_play
		sta blit_dest + $1
		lda #<end_screen_src
		sta blit_src
		lda #>end_screen_src
		sta blit_src + $1
		ldx #$e8
		ldy #$03
		jsr copy_memory
		lda #<color_ram
		sta blit_dest
		lda #>color_ram
		sta blit_dest + $1
		lda #<end_colour_src
		sta blit_src
		lda #>end_colour_src
		sta blit_src + $1
		ldx #$e8
		ldy #$03
		jsr copy_memory
		lda #$00
		sta border_color
		sta background_color
		lda #$01
		sta vic_irq_status
		sta vic_irq_enable
		lda #$7f
		sta cia1_irq_control
		lda cia2_direction_a
		ora #$03
		sta cia2_direction_a
		lda cia2_port_a
		and #$fc
		ora #$02
		sta cia2_port_a
		lda #$18
		sta vic_control_2
		lda vic_control_1
		ora #$20
		sta vic_control_1
		lda #$08
		sta vic_memory_setup
		jsr music_stop
		lda #$01
		jsr music_init
end_wait:
		lda vic_raster
		cmp #$f9
		bne end_wait
		jsr music_play
		jmp end_wait

end_window:
		.null	$01, $07, $02, $09, $0a

; zeros: parameters of the tape loader that used to load the end picture
wiped_loader:
		.fill	56, $00
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00
end_loader_param = wiped_loader + $38

continue_text:
		.null	$01, $07, "  CONTINUE Y OR N  "
out_of_time_text:
		.null	$01, $01, "    OUT OF TIME    "
game_over_text:
		.null	$01, $01, "    GAME OVER      "
credits_text:
		.null	$01, $05, "      CREDITS  "

checkpoint_screen:
		ldx #<position_text
		ldy #>position_text
		jsr print_with_prefix
		lda #$00
		tax 
		ldy position
		jsr print_number
		lda #$20
		jmp print_char

time_bonus_screen:
		ldx #<lap_text
		ldy #>lap_text
		jsr print_with_prefix
		lda #$00
		tax 
		ldy minutes
		jsr print_number
		ldx #<min_text
		ldy #>min_text
		jsr print_string
		lda #$00
		tax 
		ldy seconds
		jsr print_number
		ldx #<sec_text
		ldy #>sec_text
		jmp print_string

position_bonus_screen:
		lda #$64
		sta mul_result + $2
		lda time_lo
		sta mul_result
		lda time_hi
		sta mul_result + $1
		jsr multiply_16x8
		lda score
		clc 
		adc mul_operand
		sta score
		lda score + $1
		adc mul_operand + $1
		sta score + $1
		lda score + $2
		adc #$00
		sta score + $2
		ldx #<time_x_text
		ldy #>time_x_text
		jsr print_with_prefix
		lda #$00
		ldx mul_operand + $1
		ldy mul_operand
		jsr print_number
		lda #$20
		jmp print_char

print_with_prefix:
		txa 
		pha 
		tya 
		pha 
		ldx #<message_prefix
		ldy #>message_prefix
		jsr print_string
		pla 
		tay 
		pla 
		tax 
		jmp print_string

long_delay:
		ldx #$fa
		jsr wait_frames
short_delay:
		ldx #$fa
		jmp wait_frames

position_text:
		.null	$01, $05, "    POSITION "
lap_text:
		.null	$01, $07, " LAP ", $01, $01
min_text:
		.null	$01, $03, "MIN ", $01, $01
sec_text:
		.null	$01, $03, "SEC ", $01, $01
time_x_text:
		.null	$01, $07, " TIME X 1000 ", $01, $05

set_player_frame:
		lda obj_shape_lo, x
		sta obj_frame_ptr
		lda obj_shape_hi, x
		sta obj_frame_ptr + $1
		lda obj_frame, x
		sta temp
		asl 
		asl 
		adc temp
		tay 
		lda (obj_frame_ptr), y
		sta obj_width, x
		iny 
		lda (obj_frame_ptr), y
		sta obj_height, x
		iny 
		lda obj_shape_lo, x
		clc 
		adc (obj_frame_ptr), y
		sta obj_frame_lo, x
		iny 
		lda (obj_frame_ptr), y
		adc obj_shape_hi, x
		sta obj_frame_hi, x
		iny 
		lda (obj_frame_ptr), y
		sta obj_colour, x
return:
		rts 

l2516:
		lda speed
		beq return
		jsr player_move
		lda #$fd
		jsr player_control
		lda #$fd
		jsr player_control
		jmp player_reset

player_move:
		ldy #$00
		lda obj_x, x
		sec 
		sbc #$1d
		beq l2543
		bmi l253B
		ldy #$fb
		bne l253D

l253B:
		ldy #$f7
l253D:
		tya 
		jsr player_control
		lda #$ff
l2543:
		eor #$ff
		rts 

l2546:
		lda crash_state
		bmi l2574
		lda #$02
		jsr slow_down
		ldy anim_index
		bne l255D
		lda #$00
		jsr play_sfx
		ldy anim_index
l255D:
		lda jump_anim_table, y
		bmi l256B
		sta obj_frame, x
		inc anim_index
		jmp set_player_frame

l256B:
		lda #$00
		sta anim_index
		sta crash_state
		rts 

l2574:
		ldy anim_index
		bne l2581
		lda #$07
		jsr play_sfx
		ldy anim_index
l2581:
		lda crash_anim_frames, y
		bmi l259B
		sta obj_frame, x
		lda crash_anim_offsets, y
		sta obj_row, x
		jsr set_player_frame
		inc anim_index
		lda #$04
		jsr slow_down
		rts 

l259B:
		lda #$00
		sta obj_frame, x
		jsr set_player_frame
		lda #$12
		sta obj_row, x
		lda #$00
		sta crash_state
		sta anim_index
		rts 

obj_player:
		lda checkpoints_left
		bpl l25B8
		jmp l2516

l25B8:
		lda crash_state
		bne l2546
		lda gear_delay_count
		beq l25C5
		dec gear_delay_count
l25C5:
		lda time_lo
		ora time_hi
		bne l25CF
		dec continue_timer
l25CF:
		jsr player_handler
player_reset:
		lda obj_x, x
		sta player_x
		clc 
		adc obj_width, x
		sta player_y
		rts 

player_handler:
		lda joy_state
player_control:
		asl 
		asl 
		asl 
		sta joy_bits
		and #$30
		beq l25FC
		lda crash_state
		bne l25FC
		lda #$12
		sta obj_row, x
		lda #$00
		sta obj_frame, x
		jsr set_player_frame
l25FC:
		asl joy_bits
		bcs l2603
		jsr toggle_gear
l2603:
		asl joy_bits
		bcs l260A
		jsr steer_right
l260A:
		asl joy_bits
		bcs l2611
		jsr steer_left
l2611:
		asl joy_bits
		bcs l2618
		jsr gear_delay
l2618:
		asl joy_bits
		bcc l2624
		lda #$03
		jsr slow_down
		ldx obj_index
		rts 

l2624:
		lda gear
		bmi l264B
		lda speed
		cmp #$64
		bcs l2641
		lda speed
		clc 
		adc #$03
		cmp #$64
		bcc l263B
		lda #$64
l263B:
		sta speed
		jmp l264B

l2641:
		cmp #$64
		beq l2686
		dec speed
		jmp l2686

l264B:
		lda speed
		cmp #$64
		bcc l2669
		lda speed
		clc 
		adc #$05
		sta speed
		lda speed
		cmp #$ab
		bcc l2686
		lda #$aa
		sta speed
		bne l2686
l2669:
		dec accel_count
		bpl l2686
		inc accel_count
		lda #$65
		sec 
		sbc speed
		asl 
		rol accel_count
		asl 
		rol accel_count
		asl 
		rol accel_count
		inc speed
l2686:
		rts 

gear_delay:
		lda speed
		sec 
		sbc #$0a
		cmp #$aa
		bcc l2693
		lda #$00
l2693:
		sta speed
		rts 

toggle_gear:
		lda gear_delay_count
		bne l26C1
		lda #$02
		sta gear_delay_count
		lda gear
		eor #$ff
		sta gear
		bmi l26AF
show_gear:
		lda #$91
		ldy #$92
		bne l26B3

l26AF:
		lda #$92
		ldy #$91
l26B3:
		sta screen_0 + $32
		sty screen_0 + $5a
		lda #$0a
		sta color_ram + $32
		sta color_ram + $5a
l26C1:
		rts 

steer_left:
		lda #$01
		sta obj_frame, x
		jsr set_player_frame
l26CA:
		lda obj_x, x
		cmp #$2c
		bcc l26DA
		beq l26DA
		dec obj_x, x
		dec obj_x, x
		rts 

l26DA:
		dec obj_x, x
		bpl l26E5
		lda #$00
		sta obj_x, x
		rts 

l26E5:
		dec scroll_x
		bpl l26EF
		lda #$00
		sta scroll_x
l26EF:
		rts 

steer_right:
		lda #$02
		sta obj_frame, x
		jsr set_player_frame
l26F8:
		lda obj_x, x
		cmp #$0c
		bcs l2706
		inc obj_x, x
		inc obj_x, x
		rts 

l2706:
		inc obj_x, x
		lda obj_x, x
		cmp #$38
		bcc l2716
		lda #$38
		sta obj_x, x
		rts 

l2716:
		inc scroll_x
		lda scroll_x
		cmp #$20
		bcc l2725
		lda #$20
		sta scroll_x
l2725:
		rts 

skid_tick:
		dec skid_delay
		bpl l2749
		lda #$01
		sta skid_delay
		ldx player_slot
		lda curve_char
		cmp #$1a
		bcs l2725
		cmp #$19
		bne l2746
		jmp l26F8

l2746:
		jmp l26CA

l2749:
		rts 

skid_delay:
		.byte	$00

obj_rival:
		lda obj_distance_hi, x
		bpl l2764
		lda obj_distance, x
		cmp #$d0
		bcs l2779
		lda vic_raster
		and #$01
		clc 
		adc #$05
		sta obj_speed, x
		bne l2779
l2764:
		lda obj_distance, x
		cmp #$3c
		bcc l2779
		lda obj_colour, x
		bmi l2774
		lda #$04
		bne l2776

l2774:
		lda #$03
l2776:
		sta obj_speed, x
l2779:
		lda obj_distance, x
		clc 
		adc obj_speed, x
		sta obj_distance, x
		lda obj_distance_hi, x
		adc #$00
		sta obj_distance_hi, x
		jsr rival_wander
		lda fire_pressed
		beq l2797
		txa 
		jsr car_follow_road
l2797:
		jsr update_object_frame
		lda crash_state
		bne l2749
		lda obj_speed, x
		cmp #$04
		bcs l2749
		lda #$06
		sta collision_range
		jsr test_collision
		beq l2749
		lda #$01
		sta crash_state
		rts 

car_follow_road:
		and #$01
		beq l27BE
		lda #$01
		bne l27C0

l27BE:
		lda #$ff
l27C0:
		clc 
		adc obj_lane, x
		bpl l27CA
		lda #$00
		beq l27D0

l27CA:
		cmp #$1e
		bcc l27D0
		lda #$1e
l27D0:
		sta obj_lane, x
		rts 

crash_anim_frames:
		.byte	$01, $01, $03, $03, $05, $05, $03, $03, $05, $05, $03, $03, $01, $01, $00, $00
		.byte	$ff
crash_anim_offsets:
		.byte	$12, $12, $10, $10, $0f, $0f, $0e, $0e, $0f, $0f, $10, $10, $12, $12, $11, $11
		.byte	$12, $12
anim_index:		.byte	$00
jump_anim_table:
		.byte	$01, $01, $00, $00, $02, $02, $00, $00, $01, $01, $00, $00, $ff

draw_skid_marks:
		lda player_active
		beq l285B
		lda crash_state
		bne l285B
		dec skid_timer
		bpl l285B
		lda #$03
		sta skid_timer
		ldx player_slot
		beq l285B
		lda obj_row, x
		cmp #$13
		bcs l285B
		clc 
		adc #$03
		tay 
		lda screen_row_lo, y
		sta skid_ptr
		lda screen_row_hi, y
		ora #$d8
		sta skid_ptr + $1
		lda player_x
		sec 
		sbc scroll_x
		clc 
		adc #$05
		tay 
l283E:
		ldx skid_x
		lda skid_colours, x
		bne l284D
		lda #$00
		sta skid_x
		beq l283E
l284D:
		sta (skid_ptr), y
		iny 
		sta (skid_ptr), y
		iny 
		sta (skid_ptr), y
		iny 
		sta (skid_ptr), y
		inc skid_x
l285B:
		rts 

skid_colours:
		.byte	$08, $0c, $0a, $0f, $09, $0f, $0a, $0c, $00
skid_x:		.byte	$04
skid_timer:		.byte	$01

obj_traffic:
		lda obj_distance, x
		clc 
		adc obj_speed, x
		sta obj_distance, x
		jsr rival_wander
		lda fire_pressed
		beq l287D
		txa 
		jsr car_follow_road
l287D:
		lda crash_state
		bne l2891
		lda #$06
		sta collision_range
		jsr test_collision
		beq l2891
		lda #$01
		sta crash_state
l2891:
		rts 

rival_wander:
		dec obj_colour, x
		lda obj_colour, x
		and #$0f
		bpl l28B1
		lda obj_colour, x
		eor #$ff
		and wander_mask
		sta obj_colour, x
		lda vic_raster
		and #$0f
		ora obj_colour, x
		sta obj_colour, x
l28B1:
		lda obj_colour, x
		bpl l28BB
		inc obj_lane, x
		bne l28BE
l28BB:
		dec obj_lane, x
l28BE:
		lda obj_lane, x
		bpl l28C7
		lda #$00
		beq l28CD

l28C7:
		cmp #$1e
		bcc l28CD
		lda #$1e
l28CD:
		sta obj_lane, x
		rts 

time_flash:
		.byte	$00

obj_none_2:
		rts 


; debug counter: incremented by obj_barrier, never read
debug_barrier_count:		.byte	$00
debug_counters:
		.byte	$00, $00

fill_memory:
		cpx #$00
		beq l296C
		iny 
l296C:
		sty fill_pages
		ldy #$00
l2970:
		sta (blit_dest), y
		iny 
		bne l2977
		inc blit_dest + $1
l2977:
		dex 
		bne l2970
		dec fill_pages
		bne l2970
		rts 

copy_memory:
		txa 
		beq l2983
		iny 
l2983:
		sty fill_pages
		ldy #$00
l2987:
		lda (blit_src), y
		sta (blit_dest), y
		iny 
		bne l2992
		inc blit_src + $1
		inc blit_dest + $1
l2992:
		dex 
		bne l2987
		dec fill_pages
		bne l2987
		rts 

blit_object:
		lda #$24
		sta blit_add
		jsr blit_rect
		lda #$00
		sta blit_add
		lda l29D6 + 1
		sta blit_src
		lda l29D6 + 2
		sta blit_src + $1
		lda blit_dest + $1
		and #$07
		ora #$e0
		sta blit_dest + $1
		jmp blit_rect

blit_add:
		.byte	$00

blit_rect:
		ldy blit_rows
		lda blit_src
		sta l29D6 + 1
		lda blit_src + $1
		sta l29D6 + 2
		lda blit_dest
		sta blit_dest_operand
		lda blit_dest + $1
		sta blit_dest_operand_hi
l29D3:
		ldx blit_width
		dex 
l29D6:
		lda $0cd0, x	; operand set by blit_rect
		clc 
		adc blit_add
blit_dest_operand = * + 1
blit_dest_operand_hi = * + 2
		sta $57ec, x	; operand set by blit_rect
		dex 
		bpl l29D6
		lda blit_src_step
		clc 
		adc l29D6 + 1
		sta l29D6 + 1
		lda l29D6 + 2
		adc #$00
		sta l29D6 + 2
		lda blit_dest_step
		clc 
		adc blit_dest_operand
		sta blit_dest_operand
		lda blit_dest_operand_hi
		adc #$00
		sta blit_dest_operand_hi
		dey 
		bne l29D3
		rts 

; A:X:Y (hi, mid, lo) to decimal_digits as PETSCII digits without leading zeros,
; null-terminated; returns the length in Y. Counts how often each power of ten can be subtracted.
to_decimal:
		sty number_lo
		stx number_mid
		sta number_hi
		ldy #$00
		sty digit_count
		ldx #len(POW10) - 1
		tay 
		bne decimal_power
		ldx #3			; below 65536: start at 10000
		lda number_mid
		bne decimal_power
		ldx #1			; below 256: start at 100
decimal_power:
		lda #"0"
		sta decimal_digit
		sec 
decimal_try:
		lda number_lo
		sbc pow10_lo, x
		sta decimal_trial_lo
		lda number_mid
		sbc pow10_mid, x
		tay 
		lda number_hi
		sbc pow10_hi, x
		bcc decimal_put
		sta number_hi
		sty number_mid
		lda decimal_trial_lo
		sta number_lo
		inc decimal_digit
		bcs decimal_try

decimal_put:
		lda decimal_digit
		ldy digit_count
		bne decimal_store
		cmp #"0"
		beq decimal_next	; leading zero
decimal_store:
		sta decimal_digits, y
		inc digit_count
decimal_next:
		dex 
		bpl decimal_power
		ldy digit_count
		lda number_lo
		ora #"0"
		sta decimal_digits, y
		iny 
		lda #$00
		sta decimal_digits, y
		rts 

POW10 = [10, 100, 1000, 10000, 100000, 1000000, 10000000]
pow10_lo:
		.byte	<(POW10)
pow10_mid:
		.byte	>(POW10)
pow10_hi:
		.byte	`(POW10)

print_number:
		jsr to_decimal
		ldx #<decimal_digits
		ldy #>decimal_digits
		jmp print_string

multiply_16x8:
		lda #$00
		sta mul_operand
		sta mul_operand + $1
l2A7B:
		lsr mul_result + $2
		bcc l2A8C
		lda mul_operand
		clc 
		adc mul_result
		sta mul_operand
		lda mul_operand + $1
		adc mul_result + $1
		sta mul_operand + $1
l2A8C:
		asl mul_result
		rol mul_result + $1
		lda mul_result + $2
		bne l2A7B
		rts 


screen_off:
		lda vic_control_1
		and #$ef
		sta vic_control_1
		rts 

l2AA7:
		rts 

decimal_digits:
		.byte	$30, $00, $39, $00, $00, $00, $00, $00, $00, $00

update_hud:
		jsr update_score
		jsr time_tick
		jsr show_speed
		jmp show_position

update_score:
		lda road_rle_state
		bne l2AA7
		ldx #<score_cursor
		ldy #>score_cursor
		jsr print_string
		lda speed
		beq l2AD5
		lda #$0a
l2AD5:
		clc 
		adc score
		sta score
		tay 
		lda score + $1
		adc #$00
		sta score + $1
		tax 
		lda score + $2
		adc #$00
		sta score + $2
		jmp print_number

score_cursor:
		.null	$02, "#", $05, $01, $07

show_speed:
		lda #$00
		tax 
		ldy speed
		jsr to_decimal
		dey 
		lda #$8b
		sta hud_speed_ptrs
		sta hud_sprites + $f
		sta hud_sprites + $10
l2B0E:
		lda decimal_digits, y
		sec 
		sbc #$30
		clc 
		adc #$80
		sta hud_speed_ptrs, y
		dey 
		bpl l2B0E
		rts 

show_position:
		lda position
		clc 
		adc #$80
		sta hud_position_ptr
		rts 

time_tick:
		ldx time_lo
time_count:
		dex 
		stx time_lo
		cpx #$ff
		bne l2B44
		ldx time_hi
		dex 
		stx time_hi
		bpl l2B44
		lda #$00
		sta time_lo
		sta time_hi
l2B44:
		lda frames
		clc 
		adc #$01
		cmp #$0a
		sta frames
		bcc l2B71
		lda #$00
		sta frames
		lda seconds
		clc 
		adc #$01
		sta seconds
		cmp #$3c
		bcc l2B71
		lda #$00
		sta seconds
		lda minutes
		clc 
		adc #$01
		sta minutes
l2B71:
		lda #$00
		ldx time_hi
		ldy time_lo
		jsr to_decimal
		dey 
		lda #$8b
		sta hud_time_ptrs
		sta hud_sprites + $b
		sta hud_sprites + $c
		cpy #$03
		lda table_346e, y
		bcc l2B93
		ldy #$02
l2B93:
		sta hud_sprites + $20
		lda #$3d
		sta hud_sprites + $29
		lda #$00
		sta hud_sprites + $21
l2BA0:
		lda decimal_digits, y
		sec 
		sbc #$30
		clc 
		adc #$80
		sta hud_time_ptrs, y
		dey 
		bpl l2BA0
		rts 

obj_start_lights:
		jsr wait_any_key_to_start
		lda #$02
		jsr music_init
		lda #$07
		ldy #$00
		jsr light_sequence
		lda #$06
		ldy #$00
		jsr light_sequence
		lda #$05
		jsr light_sequence
		lda #$04
		jsr light_sequence
		ldx obj_index
		lda #$00
		sta obj_type, x
		rts 

light_sequence:
		pha 
		tya 
		pha 
		txa 
		pha 
		lda #$06
		jsr play_sfx
		pla 
		tax 
		pla 
		tay 
		pla 
		sta temp
l2BE9:
		lda light_colours, y
		bmi l2BFB
		ldx temp
		sta play_sprites + $2, x
		ldx #$0a
		jsr wait_frames
		iny 
		bne l2BE9
l2BFB:
		iny 
		rts 

; three sequences, each ended by $ff
light_colours:
		.byte	$08, $09, $0a, $02, $02, $0a, $09, $08, $00, $ff, $09, $08, $07, $07, $07, $08
		.byte	$09, $00, $ff, $03, $0e, $0d, $05, $05, $0d, $0e, $03, $00, $ff

create_lights:
		lda #$28
		sta new_obj_distance
		lda #$17
		ldx #$80
		jsr create_object
		lda #$1a
		sta obj_x, x
		lda #$08
		sta obj_row, x
		lda #$00
		sta obj_colour, x
		rts 

wait_frames:
		lda vic_raster
		cmp #$f9
		bne wait_frames
		nop 
		nop 
		nop 
		dex 
		bne wait_frames
		rts 

test_collision:
		lda speed
		beq l2C80
		lda obj_distance_hi, x
		bne l2C80
		lda obj_distance, x
		sec 
		sbc player_created
		cmp collision_range
		bcs l2C80
		lda obj_type, x
		cmp #$15
		beq l2C63
		cmp #$19
		bne l2C68
l2C63:
		lda #$04
		jsr play_sfx
l2C68:
		lda obj_x, x
		sta collide_dx
		clc 
		adc obj_width, x
		sta collide_dy
		cmp player_x
		bcc l2C80
		lda collide_dx
		cmp player_y
		bcs l2C80
		lda #$ff
		rts 

l2C80:
		lda #$00
		rts 

collision_range:
		.byte	$06

event_none:
		rts 

event_spawn_car_4:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2C8F
		eor #$03
l2C8F:
		ora #$80
		tax 
		lda #$04
		jmp create_object

event_spawn_car_12:
		lda #$00
		sta new_obj_distance
		ldx #$82
		lda #$0c
		jmp create_object

event_spawn_car_13:
		lda #$00
		sta new_obj_distance
		ldx #$81
		lda #$0d
		jmp create_object

event_spawn_car_3:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2CB7
		eor #$03
l2CB7:
		ora #$80
		tax 
		lda #$03
		jmp create_object

event_spawn_obstacle_5:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2CC9
		eor #$03
l2CC9:
		tax 
		lda #$05
		jmp create_object

event_spawn_obstacle_6:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2CD9
		eor #$03
l2CD9:
		tax 
		lda #$06
		jmp create_object

event_spawn_obstacle_7:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2CE9
		eor #$03
l2CE9:
		tax 
		lda #$07
		jmp create_object

event_spawn_obstacle_8:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2CF9
		eor #$03
l2CF9:
		tax 
		lda #$08
		jmp create_object

event_spawn_obstacle_9:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2D09
		eor #$03
l2D09:
		tax 
		lda #$09
		jmp create_object

event_spawn_obstacle_10:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2D19
		eor #$03
l2D19:
		tax 
		lda #$0a
		jmp create_object

event_spawn_car_1:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2D29
		eor #$03
l2D29:
		ora #$80
		tax 
		lda #$01
		jmp create_object

event_spawn_car_11:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2D3B
		eor #$03
l2D3B:
		ora #$80
		tax 
		lda #$0b
		jmp create_object

event_spawn_car_2:
		lda #$00
		sta new_obj_distance
		lda #$01
		bcc l2D4D
		eor #$03
l2D4D:
		ora #$80
		tax 
		lda #$02
		jmp create_object

event_spawn_player:
		lda #$02
		sta new_obj_distance
		sta player_created
		ldx #$00
		lda #$14
		jsr create_object
		lda #$1d
		sta obj_x, x
		lda #$12
		sta obj_row, x
		stx player_slot
		jsr player_reset
		dec player_active
		rts 

event_spawn_rival:
		sta new_obj_distance
		txa 
		pha 
		tya 
		pha 
		ldx #$00
		lda #$15
		jsr create_object
		pla 
		sta obj_speed, x
		pla 
		sta obj_lane, x
		lda vic_raster
		sta obj_colour, x
		rts 

event_spawn_bonus_marker:
		lda #$00
		sta new_obj_distance
		ldx #$80
		lda #$11
		jsr create_object
		lda #$08
		sta obj_row, x
		lda #$1a
		sta obj_x, x
		lda #$00
		sta obj_lane, x
		rts 

event_spawn_checkpoint:
		lda #$00
		sta new_obj_distance
		ldx #$80
		lda #$10
		jsr create_object
		lda #$08
		sta obj_row, x
		lda #$1a
		sta obj_x, x
		lda #$00
		sta obj_lane, x
		rts 

event_spawn_ramp:
		lda #$3c
		sta new_obj_distance
		ldx #$80
		lda #$13
		jsr create_object
		lda #$0a
		sta obj_row, x
		lda #$1a
		sta obj_x, x
		lda #$00
		sta obj_lane, x
		rts 

event_spawn_slow_patch:
		ldx #$00
		stx new_obj_distance
		lda #$0e
		jsr create_object
		lda #$14
		sta obj_lane, x
		rts 

event_spawn_hazard:
		ldx #$00
		stx new_obj_distance
		lda #$0f
		jsr create_object
		lda vic_raster
		and #$1f
		sta obj_lane, x
		rts 

event_spawn_barrier:
		lda #$28
		sta new_obj_distance
		ldx #$00
		lda #$12
		jsr create_object
		lda #$05
		sta obj_lane, x
		lda #$28
		sta new_obj_distance
		ldx #$00
		lda #$12
		jsr create_object
		lda #$0f
		sta obj_lane, x
		lda #$28
		sta new_obj_distance
		ldx #$00
		lda #$12
		jsr create_object
		lda #$19
		sta obj_lane, x
		lda #$28
		sta new_obj_distance
		ldx #$00
		lda #$12
		jsr create_object
		lda #$23
		sta obj_lane, x
		rts 

create_backdrop:
		ldx backdrop_slot
		beq l2E4E
		lda #$00
		sta obj_type, x
l2E4E:
		lda #$01
		sta new_obj_distance
		tya 
		ldx #$04
		jsr create_object
		stx backdrop_slot
		rts 

event_spawn_traffic:
		lda #$1e
		sta new_obj_distance
		ldx #$00
		lda #$19
		jsr create_object
		lda #$0f
		sta obj_lane, x
		lda #$01
		sta obj_speed, x
		lda #$10
		sta obj_colour, x
		rts 

play_sfx:
		jsr music_sfx
		ldx obj_index
		rts 

play_bg_colours:
		.byte	$03, $01, $00
hud_bg_colours:
		.byte	$00, $0e, $01
perspective_table:
		.byte	$12, $11, $10, $0f, $0d, $0c, $0b, $0a, $09, $09, $09, $08, $08, $07, $07, $07
		.byte	$06, $06, $06, $06, $06, $05, $05, $05, $05, $05, $04, $04, $04, $04, $04, $03
		.byte	$03, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02, $01, $01, $01, $01
		.byte	$01, $01, $00, $00, $00, $00, $00, $00
width_table:
		.byte	$1e, $1e, $1e, $1e, $1e, $1e, $1b, $1b, $1b, $1b, $19, $13, $0f, $0c, $0a, $08
		.byte	$07, $05, $03, $00

lane_table_ptrs:
		.addr	lane_table_0, lane_table_0, lane_table_0, lane_table_1, lane_table_2, lane_table_2, lane_table_2, lane_table_2

lane_table_0:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
		.fill	23, $01
		.fill	17, $02
lane_table_1:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01
		.byte	$01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $02, $02, $02, $02, $02, $02
		.byte	$02, $02, $02, $02, $02, $02
		.fill	17, $03
lane_table_2:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $01, $01, $01, $01, $02
		.byte	$02, $02, $02, $02, $02, $03, $03, $03, $03, $03, $04, $04, $04, $04, $04, $05
		.byte	$05, $05, $05, $05, $05, $05, $06, $06, $06, $06, $06, $06, $06, $06, $07, $07
		.byte	$07, $07, $07, $07, $07, $07, $07
; ended by $fe
band_positions:
		.byte	$23, $1e, $19, $14, $0f, $0a, $05, $fe
; raster lines, ended by $fe
band_lines:
		.byte	$aa, $b2, $ba, $c2, $ca, $da, $f2, $fe

; object type handlers, indexed by the type in obj_handler ($32b9)
obj_handler_table:
		.addr	obj_none, obj_none_2, obj_car, obj_car, obj_car, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_car, obj_car, obj_car, obj_slow_patch, obj_hazard
		.addr	obj_checkpoint, obj_bonus_marker, obj_barrier, obj_ramp, obj_player, obj_rival, obj_none, obj_start_lights, obj_none, obj_traffic, obj_none
; event handlers, indexed by an event number (level script, timers)
event_handler_table:
		.addr	event_none, event_spawn_car_1, event_spawn_car_2, event_spawn_car_3, event_spawn_car_4, event_spawn_obstacle_5, event_spawn_obstacle_6, event_spawn_obstacle_7, event_spawn_obstacle_8, event_spawn_obstacle_9, event_spawn_obstacle_10, event_spawn_car_11, event_spawn_car_12, event_spawn_car_13, event_spawn_slow_patch, event_spawn_hazard
		.addr	event_spawn_checkpoint, event_spawn_bonus_marker, event_spawn_barrier, event_spawn_ramp, event_spawn_player, event_spawn_rival, event_none, event_none, event_none, event_spawn_traffic, event_none
; object type -> shape data
obj_shape_table:
		.addr	$0000, shapes + $e19, shapes + $e36, shapes + $e00, shapes + $e4f, shapes + $1b6, shapes + $450, shapes + $450, shapes + $156, shapes + $181, shapes, shapes + $e00, shapes + $e6c, shapes + $e8f, level_shape, shapes + $90b
		.addr	shape_checkpoint, shape_bonus_marker, level_shape, shape_ramp, shapes, shapes + $9a7, shapes + $a83, shapes + $eb2, $0000, shapes + $9a7, $0000

; ---------------------------------------------------------------- objects
shape_ramp:
		.byte	$04, $01, $14, $00, $02, $04, $01, $14, $00, $02, $04, $01, $14, $00, $02, $04
		.byte	$01, $14, $00, $02, $40, $41, $42, $43
shape_checkpoint:
		.byte	$04, $01, $14, $00, $02, $04, $01, $14, $00, $02, $04, $01, $14, $00, $02, $04
		.byte	$01, $14, $00, $02, $3c, $3d, $3e, $3f
shape_bonus_marker:
		.byte	$05, $01, $14, $00, $03, $05, $01, $14, $00, $03, $05, $01, $14, $00, $03, $05
		.byte	$01, $14, $00, $03, $37, $38, $39, $3a, $3b
screen_row_lo:
		.byte	<(screen_0 + range(25) * 40)
screen_row_hi:
		.byte	>(screen_0 + range(25) * 40)
; object slots 1..$23, one array per field
obj_type:
		.fill	27, $00
		.byte	$17, $16, $15, $15, $15, $15, $15, $15, $14, $00, $00, $00, $00
obj_x:
		.fill	27, $00
		.byte	$1a, $10, $16, $10, $17, $1d, $2a, $24, $1d, $00, $00, $00, $00
obj_row:
		.fill	27, $00
		.byte	$08, $09, $0f, $12, $12, $0e, $12, $10, $12, $00, $00, $00, $00
obj_distance:
		.fill	27, $00
		.byte	$28, $01, $10, $07, $06, $11, $09, $0d, $02, $00, $00, $00, $00
obj_frame:
		.fill	27, $00
		.byte	$06, $00, $01, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00
; $80 sprite, $04 inactive, $03 side
obj_flags:
		.fill	27, $00
		.byte	$80, $04, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
obj_shape_lo:
		.fill	27, $00
		.byte	$b2, $83, $a7, $a7, $a7, $a7, $a7, $a7, $00, $00, $00, $00, $00
obj_shape_hi:
		.fill	27, $00
		.byte	$8e, $8a, $89, $89, $89, $89, $89, $89, $80, $00, $00, $00, $00
obj_frame_lo:
		.fill	27, $00
		.byte	$cf, $85, $da, $b6, $b6, $da, $b6, $b6, $1e, $00, $00, $00, $00
obj_frame_hi:
		.fill	27, $00
		.byte	$8e, $8a, $89, $89, $89, $89, $89, $89, $80, $00, $00, $00, $00
obj_lane:
		.fill	29, $00
		.byte	$0e, $09, $10, $15, $1e, $1d, $00, $00, $00, $00, $00
obj_distance_hi:
		.fill	40, $00
obj_speed:
		.fill	29, $00
		.byte	$04, $03, $04, $03, $04, $03, $00, $00, $00, $00, $00
obj_handler:
		.fill	27, $00
		.byte	$17, $16, $15, $15, $15, $15, $15, $15, $14, $00, $00, $00, $00
obj_width:
		.fill	27, $00
		.byte	$0c, $20, $05, $06, $06, $05, $06, $06, $06, $00, $00, $00, $00
obj_height:
		.fill	27, $00
		.byte	$03, $08, $02, $03, $03, $02, $03, $03, $03, $00, $00, $00, $00
obj_colour:
		.fill	29, $00
		.byte	$c4, $bc, $b4, $ad, $a5, $9e, $05, $00, $00, $00, $00

message_prefix:
		.null	$02, $0a, $05, $07
; status line messages, numbered, each ended by $00
message_texts:
		.text	"GOLDEN GATE BRIDGE", $00, "     PRESIDIO"
		.text	"     ", $00, "    BAY STREET    ", $00, "    HYD"
		.text	"E STREET   ", $00, " FISHERMANS WHARF ", $00, " "
		.text	"   CISCO HEAT    ", $00, "   ICE SOFTWAR"
		.text	"E   ", $00, "    IMAGEWORKS    ", $00, "     MIR"
		.text	"RORSOF    ", $00, "  JAMES MACDONALD ", $00, " ", $00
		.text	" ", $00, " ", $00, " ", $00, "  ", $00, " ", $00
checkpoint_text:
		.text	$01, $07, "    CHECK POINT   ", $00, $01, $05, "   PO"
position_bonus_text:
		.text	"SITION BONUS ", $00, "     TI"
time_bonus_text:
		.text	"ME BONUS   ", $00

status_window:
		.byte	$06, $00, $00, $28, $06, $00
table_346e:
		.byte	$00, $2b, $43
var_3471:		.byte	$00
level:		.byte	$01
credits:		.byte	$03
; 24 bits, low first
score:
		.byte	$00, $00, $00
title_shown:		.byte	$01
; 4 x (event, countdown)
event_timers:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00
time_lo:		.byte	$51
time_hi:		.byte	$03
position:		.byte	$07
; 0-$aa, high gear from $64
speed:		.byte	$00
scroll_x:		.byte	$10
var_3485:		.byte	$00
var_3486:		.byte	$00
segment_state:		.byte	$01
segment_count:		.byte	$00
backdrop_slot:		.byte	$1c
; 1 crash, $ff jump
crash_state:		.byte	$00
fire_pressed:		.byte	$00
var_348c:		.byte	$00
gear_delay_count:		.byte	$00
frames:		.byte	$01
seconds:		.byte	$00
minutes:		.byte	$00
message_time_left:		.byte	$00
message_index:		.byte	$00
accel_count:		.byte	$00
var_3494:		.byte	$00
player_active:		.byte	$ff

; ---------------------------------------------------------------- end picture
; copies the end picture from under the I/O to shapes
show_end_picture:
		lda #$34
		sta cpu_port
		sei 
		ldx #$00
l3507:
		lda end_picture_copier, x
		sta end_copier_ram, x
		inx 
		cpx #$60
		bne l3507
		jmp end_copier_ram

; code, runs at $0200 with $01=$34
end_picture_copier:
		.logical end_copier_ram
end_copy_page:
		ldx #$00
end_copy_loop:
end_copy_src = * + 1
		lda end_picture, x
end_copy_dest = * + 1
		sta shapes, x
		inx 
		bne end_copy_loop
		inc end_copy_src + $1
		inc end_copy_dest + $1
		lda end_copy_src + $1
		cmp #>end_picture_end
		bne end_copy_page
		lda #$37
		sta cpu_port
		rts 
		.here


; ---------------------------------------------------------------- print driver
print_init:
		lda #<print_normal
		sta print_vector
		lda #>print_normal
		sta print_vector + $1
		rts 

print_char:
		sta print_char_code
		pha 
		tya 
		pha 
		txa 
		pha 
		lda print_char_code
		jsr print_dispatch
		pla 
		tax 
		pla 
		tay 
		pla 
ctl_nop:
		rts 

print_dispatch:
		jmp (print_vector)

print_normal:
		cmp #$20
		bcc print_control
		lda cursor_x
		cmp win_width
		bcc l3831
		jsr ctl_newline
l3831:
		jmp put_char

print_control:
		jsr times_3
		sta control_x3
		lda ctl_param_count, x
		bne l3842
		jmp print_run_control

l3842:
		sta params_left
		lda print_vector
		sta saved_vector_lo
		lda print_vector + $1
		sta saved_vector_hi
		lda #<print_collect_param
		sta print_vector
		lda #>print_collect_param
		sta print_vector + $1
		lda #$00
		sta param_index
		rts 

times_3:
		sta temp
		asl 
		adc temp
		tax 
l3867:
		rts 

print_collect_param:
		ldx param_index
		sta params, x
		inc param_index
		dec params_left
		bne l3867
		lda saved_vector_lo
		sta print_vector
		lda saved_vector_hi
		sta print_vector + $1
print_run_control:
		ldx control_x3
		lda ctl_0, x
		sta jump_vector
		lda ctl_0 + $1, x
		sta jump_vector + $1
		lda params
		jmp (jump_vector)

ctl_newline:
		ldx #$00
		ldy cursor_y
		iny 
l389B:
		stx cursor_x
		sty cursor_y
		tya 
		clc 
		adc win_y
		tax 
		lda text_row_lo, x
		sta print_screen_ptr
		sta print_colour_ptr
		lda text_row_hi, x
		ora #$50
		sta print_screen_ptr + $1
		lda text_row_hi, x
		ora #$d8
		sta print_colour_ptr + $1
		rts 

ctl_colour:
		sta print_colour
		rts 

ctl_cursor:
		tax 
		ldy params + $1
		jmp l389B

ctl_window:
		sta win_x
		lda params + $1
		sta win_y
		lda params + $2
		sta win_width
		lda params + $3
		sta win_height
cursor_home:
		ldx #$00
		ldy #$00
		jmp l389B

ctl_repeat:
		lda params + $1
		jsr put_char
		dec params
		bne ctl_repeat
		rts 

ctl_substring:
		lda blit_src
		pha 
		lda blit_src + $1
		pha 
		ldx params
		ldy params + $1
		jsr print_string
		pla 
		sta blit_src + $1
		pla 
		sta blit_src
		rts 

ctl_left:
		dec cursor_x
		rts 

ctl_column:
		sta cursor_x
		rts 

ctl_clear_window:
		jsr cursor_home
		lda print_screen_ptr
		clc 
		adc win_x
		sta window_row_ptr
		lda print_screen_ptr + $1
		adc #$00
		sta window_row_ptr + $1
		lda win_height
		sta blit_rows
l3924:
		lda #$20
		ldy win_width
		dey 
l392A:
		sta (window_row_ptr), y
		dey 
		bpl l392A
		lda window_row_ptr
		clc 
		adc #$28
		sta window_row_ptr
		lda window_row_ptr + $1
		adc #$00
		sta window_row_ptr + $1
		dec blit_rows
		bne l3924
		rts 

print_nth_string:
		jsr skip_strings
; X lo, Y hi, ended by $00
print_string:
		stx blit_src
		sty blit_src + $1
		ldy #$00
l394A:
		lda (blit_src), y
		iny 
		bne l3951
		inc blit_src + $1
l3951:
		ldx params_left
		bne l3959
		tax 
		beq l395F
l3959:
		jsr print_char
		jmp l394A

l395F:
		tya 
		clc 
		adc blit_src
		tax 
		ldy blit_src + $1
		bcc l3969
		iny 
l3969:
		rts 

skip_strings:
		stx blit_src
		sty blit_src + $1
l396E:
		sec 
		sbc #$01
		bmi l399B
		pha 
		ldy #$00
l3976:
		lda (blit_src), y
		beq l398B
		iny 
		cmp #$20
		bcs l3988
		jsr times_3
		tya 
		clc 
		adc ctl_param_count, x
		tay 
l3988:
		jmp l3976

l398B:
		iny 
		tya 
		clc 
		adc blit_src
		sta blit_src
		lda blit_src + $1
		adc #$00
		sta blit_src + $1
		pla 
		bpl l396E
l399B:
		ldx blit_src
		ldy blit_src + $1
		rts 

put_char:
		lda cursor_x
		clc 
		adc win_x
		tay 
		lda print_char_code
		cmp #$20
		bne l39B3
		lda #$13
		bne l39BD

l39B3:
		cmp #$3a
		bcs l39BA
		clc 
		adc #$07
l39BA:
		clc 
		adc #$36
l39BD:
		sta (print_screen_ptr), y
		lda print_colour
		sta (print_colour_ptr), y
		inc cursor_x
ctl_nop_2:
		rts 

params_left:
		.byte	$00
param_index:		.byte	$01
params:
		.byte	$07, $05, $28, $06
saved_vector_lo:		.byte	$22
saved_vector_hi:		.byte	$38
control_x3:		.byte	$03

print_vector:
		.addr	print_normal

print_char_code:
		.byte	$20
win_x:		.byte	$00
win_y:		.byte	$00
win_width:		.byte	$28
win_height:		.byte	$06
print_colour:		.byte	$07
cursor_x:		.byte	$1c
cursor_y:		.byte	$05

; control codes: handler, parameter count
ctl_0:
		.addr	ctl_nop

ctl_param_count:
		.byte	$00

ctl_1:
		.addr	ctl_colour
		.byte	$01

ctl_2:
		.addr	ctl_cursor
		.byte	$02

ctl_3:
		.addr	ctl_left
		.byte	$00

ctl_4:
		.addr	ctl_column
		.byte	$01

ctl_5:
		.addr	ctl_newline
		.byte	$00

ctl_6:
		.addr	ctl_window
		.byte	$04

ctl_7:
		.addr	ctl_nop_2
		.byte	$00

ctl_8:
		.addr	ctl_nop_2
		.byte	$00

ctl_9:
		.addr	ctl_repeat
		.byte	$02

ctl_10:
		.addr	ctl_clear_window
		.byte	$00

ctl_11:
		.addr	ctl_substring
		.byte	$02

; ---------------------------------------------------------------- keyboard
scan_keyboard:
		ldx #$00
		ldy #$00
		lda #$fe
		sta column_mask
l3A08:
		lda #$ff
		sta cia1_port_a
		cpx #$40
		bcs l3A30
		lda cia1_port_a
		and cia1_port_b
		cmp #$ff
		beq l3A20
		lda kb_state, y
		bcc l3A2D
l3A20:
		lda column_mask
		sta cia1_port_a
		sec 
		rol column_mask
l3A2D:
		jmp l3A36

l3A30:
		jsr read_joystick
		lda joy_state
l3A36:
		cmp kb_state, y
		beq l3A73
		sta new_state
		eor kb_state, y
		sta changed_keys
		lda new_state
		sta kb_state, y
		tya 
		pha 
		ldy #$08
l3A4E:
		ror changed_keys
		bcc l3A68
		lda new_state
		ror 
		bcs l3A60
		jsr key_pressed
		lda #$ff
		bne l3A65

l3A60:
		jsr key_released
		lda #$00
l3A65:
		sta key_down, x
l3A68:
		inx 
		ror new_state
		dey 
		bne l3A4E
		pla 
		tay 
		bpl l3A78
l3A73:
		txa 
		clc 
		adc #$08
		tax 
l3A78:
		iny 
		cpx #$48
		bne l3A08
		ldx repeat_key
		cpx #$ff
		beq l3A97
		lda key_down, x
		beq l3A97
		dec repeat_count
		bne l3A97
		jsr key_pressed
		lda repeat_rate
		sta repeat_count
l3A97:
		rts 

key_pressed:
		lda key_free
		beq l3A97
		tya 
		pha 
		lda key_ascii_table, x
		beq l3AC0
		ldy key_write
		sta key_buffer, y
		iny 
		cpy #$08
		bne l3AB1
		ldy #$00
l3AB1:
		sty key_write
		dec key_free
		stx repeat_key
		lda repeat_delay
		sta repeat_count
l3AC0:
		pla 
		tay 
		rts 

key_released:
		cpx repeat_key
		bne l3ACD
		lda #$ff
		sta repeat_key
l3ACD:
		rts 

get_key:
		lda key_free
		sec 
		sbc #$08
		beq l3ACD
		stx saved_x
		ldx key_read
		lda key_buffer, x
		inx 
		cpx #$08
		bne l3AE6
		ldx #$00
l3AE6:
		stx key_read
		inc key_free
		ldx saved_x
		cmp #$00
		rts 

wait_key:
		jsr get_key
		beq wait_key
		rts 

flush_keys:
		pha 
		lda #$ff
		sta repeat_key
l3AFE:
		jsr get_key
		bne l3AFE
		pla 
		rts 

keyboard_init:
		lda #$08
		sta key_free
		lda #$ff
		sta repeat_key
		lda #$14
		sta repeat_delay
		lda #$05
		sta repeat_rate
		rts 

read_joystick:
		txa 
		pha 
		tya 
		pha 
		lda #$ff
		sta joy_state
		ldx #$04
l3B25:
		ldy joy_keys, x
		lda key_down, y
		eor #$80
		rol 
		rol joy_state
		dex 
		bpl l3B25
		lda cia1_port_a
		and cia1_port_b
		and joy_state
		tax 
		and #$0c
		bne l3B46
		txa 
		ora #$0c
		tax 
l3B46:
		txa 
		and #$03
		bne l3B4F
		txa 
		ora #$03
		tax 
l3B4F:
		stx joy_state
		pla 
		tay 
		pla 
		tax 
		rts 

key_ascii_table:
		.enc	"none"
		.text	$7f, $0d, $00, $0b, $07, $08, $09, $00, "3WA4ZSE", $00, "5RD6CFTX7YG8BHUV"
		.text	"9IJ0MKON+PL-", $00, ":@", $00, "$*", $00, $00, $00, $00, $00, $00, "1", $1b, $00, "2 ", $06, "Q", $1b
		.text	$03, $04, $01, $02, $05, $00, $00, $00

column_mask:
		.byte	$ff
new_state:		.byte	$00
changed_keys:		.byte	$ff
kb_state:
		.byte	$ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
repeat_key:		.byte	$ff
repeat_count:		.byte	$00
repeat_delay:		.byte	$14
repeat_rate:		.byte	$05
key_buffer:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00
key_write:		.byte	$00
key_read:		.byte	$00
key_free:		.byte	$08
saved_x:		.byte	$00
joy_state:		.byte	$ff

joy_keys:
		.text	"27/,5"

key_down:
		.fill	72, $00
		.byte	$60
text_row_lo:
		.byte	<(screen_0 + range(25) * 40)
text_row_hi:
		.byte	>(screen_0 + range(25) * 40)
; ---------------------------------------------------------------- graphics
level_shape:
		.byte	$03, $03, $0f, $00, $02, $02, $02, $21, $00, $01, $01, $01, $29, $00, $00, $cc
		.byte	$cd, $ce, $cf, $d0, $d1, $d2, $d3, $d4, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a
		.byte	$0a, $d5, $d6, $d7, $d8, $0a, $0a, $0a, $0a, $d9, $0a, $20, $08, $c1, $c1, $c1
		.byte	$c1, $c1, $c2, $c2, $c2, $c2, $c2, $c1, $c1, $c1, $c1, $c1, $c1, $c3, $c3
		.fill	19, $c1
		.byte	$c2, $c2, $c2, $c2, $c2, $c1, $c1, $c4, $c2, $c2, $c1, $c3, $c3, $c1, $c1, $c1
		.byte	$c1, $c1, $c1, $c1, $c1, $c1, $c5, $c5, $c1, $c1, $c1, $c1, $c1, $c1, $c6, $c6
		.byte	$c2, $c2, $c2, $c2, $c2, $c1

level1_chars:
		.binary	"level1_chars.bin"


level2_chars:
		.binary	"level2_chars.bin"


; VIC bank 1 ($4000-$7fff): charsets, screens, sprites; sprite pointers count from here
		.fill	$4000 - *, $00
charset_play:
		.binary	"charset_play.bin"
level_chars = charset_play + $780

charset_hud:
		.binary	"charset_hud.bin"

screen_0:
		.binary	"screen_0.bin"
screen_0_play = screen_0 + $f0

screen_1:
		.binary	"screen_1.bin"

sprites:
		.binary	"sprites.bin"
; end sequence: bitmap
end_bitmap = $6000	; VIC bank 1 + $2000, fixed by $d018

; also the end bitmap source after show_end_picture
shapes:
		.binary	"shapes.bin"

		.include "level_data.asm"
; end picture after the copy to shapes: bitmap, screen, colours
end_screen_src = shapes + $1f40
end_colour_src = shapes + $2328

; page aligned for end_picture_copier, copied over shapes and level_data
		.align	$100
end_picture:
		.binary	"end_picture.bin"
end_picture_end:
		.cerror	shapes + (end_picture_end - end_picture) > end_picture, "end picture copy overwrites itself"
		.cerror	end_picture > $d000 || end_picture_end < $e000, "only the end picture may sit under I/O"
; I/O register names as single-address labels (from Deflower's c64_io.flo), so that
; cisco.flo can declare the RAM under the I/O area as data.
vic_sprite_coords = $d000
vic_sprite_x_high_bits = $d010
vic_control_1 = $d011
vic_raster = $d012
vic_sprite_enable = $d015
vic_control_2 = $d016
vic_sprite_double_height = $d017
vic_memory_setup = $d018
vic_irq_status = $d019
vic_irq_enable = $d01a
vic_sprite_multicolor = $d01c
vic_sprite_double_width = $d01d
border_color = $d020
background_color = $d021
background_color_1 = $d022
background_color_2 = $d023
sprite_multicolor_1 = $d025
sprite_multicolor_2 = $d026
vic_sprite_colors = $d027
voice1_frequency = $d400
voice1_pulse_width = $d402
voice1_control = $d404
voice1_attack_decay = $d405
voice1_sustain_release = $d406
voice2_control = $d40b
voice3_pulse_width = $d410
voice3_control = $d412
filter_control = $d417
sid_vol_filter = $d418
color_ram = $d800
cia1_port_a = $dc00
cia1_port_b = $dc01
cia1_irq_control = $dc0d
cia2_port_a = $dd00
cia2_direction_a = $dd02

; 64 wide, 19 rows
colour_buffer:
		.cerror	((colour_buffer - playfield_buffer) & $ff) != 0, "draw_backdrop needs the same low byte as playfield_buffer"
		.fill	1280, $00

; ---------------------------------------------------------------- music
music_init:
		jmp tune_init

music_stop:
		jmp tune_stop

music_sfx:
		jmp sfx_start

music_play:
		bit music_vars
		bmi lE526
		bvs lE548
		lda #$00
		sta voice1_control
		sta voice2_control
music_voices:
		bit music_vars + $1
		bmi lE520
		jmp lE523

lE520:
		jmp music_tune_2

lE523:
		jmp music_sfx_voice

lE526:
		ldx #$02
lE528:
		lda #$00
		sta music_vars + $23, x
		sta music_vars + $26, x
		sta music_vars + $60, x
		sta music_vars + $66, x
		lda #$01
		sta music_vars + $2f, x
		dex 
		bpl lE528
		lda #$00
		sta music_vars + $29
		lda #$40
		sta music_vars
lE548:
		ldx #$02
		lda current_tune
		cmp #$02
		bne lE556
		jsr music_voices
		ldx #$01
lE556:
		lda music_vars + $3, x
		sta music_vars + $6
		dec music_vars + $29
		bmi lE564
		jmp lE6A7

lE564:
		lda music_vars + $2a
		sta music_vars + $29
lE56A:
		lda music_vars + $3, x
		sta music_vars + $6
		lda music_vars + $2a
		cmp music_vars + $29
		bne lE583
		dec music_vars + $2f, x
		lda music_vars + $2f, x
		beq lE586
		jmp lE691

lE583:
		jmp lE6A7

lE586:
		ldy #$00
		lda music_vars + $3b, x
		sta music_ptr_1
		lda music_vars + $3e, x
		sta music_ptr_1 + $1
		lda #$ff
		sta music_vars + $38, x
		lda #$00
		sta music_vars + $5d, x
		stx music_vars + $20
lE59F:
		ldy music_vars + $23, x
		lda (music_ptr_1), y
		cmp #$ff
		bne lE5B3
		lda #$00
		sta music_vars + $26, x
		sta music_vars + $23, x
		jmp lE59F

lE5B3:
		cmp #$fe
		bne lE5BA
		jmp music_stop

lE5BA:
		bpl lE5C7
		and #$7f
		sta music_vars + $4d, x
		inc music_vars + $23, x
		iny 
		lda (music_ptr_1), y
lE5C7:
		tay 
		lda pattern_lo, y
		sta music_ptr_2
		lda pattern_hi, y
		sta music_ptr_2 + $1
		lda #$00
		sta music_vars + $6f, x
		sta music_vars + $79, x
		ldy music_vars + $26, x
		lda (music_ptr_2), y
		bpl lE5FF
		sta music_vars + $6f, x
		and #$60
		beq lE5F4
		inc music_vars + $26, x
		iny 
		lda (music_ptr_2), y
		sta music_vars + $74, x
		jmp lE5FC

lE5F4:
		lda music_vars + $6f, x
		and #$1f
		sta music_vars + $47, x
lE5FC:
		inc music_vars + $26, x
lE5FF:
		lda music_vars + $50, x
		bmi lE640
		lda music_vars + $47, x
		asl 
		asl 
		asl 
		stx music_vars + $20
		ldy music_vars + $6
		tax 
		lda instruments, x
		sta music_vars + $53
		lda instruments + $1, x
		sta voice1_attack_decay, y
		lda instruments + $2, x
		sta voice1_sustain_release, y
		lda instruments + $4, x
		sta voice1_pulse_width, y
		pha 
		lda instruments + $3, x
		sta voice1_frequency + $3, y
		ldx music_vars + $20
		sta music_vars + $5a, x
		pla 
		sta music_vars + $57, x
		lda music_vars + $53
		sta music_vars + $54, x
lE640:
		ldy music_vars + $26, x
		clc 
		lda (music_ptr_2), y
		adc music_vars + $4d, x
		sta music_vars + $4a, x
		asl 
		tay 
		lda freq_table, y
		sta music_vars + $41, x
		lda freq_table + $1, y
		sta music_vars + $44, x
		inc music_vars + $26, x
		ldy music_vars + $26, x
		lda (music_ptr_2), y
		sta music_vars + $50, x
		and #$7f
		sta music_vars + $2f, x
		clc 
		lda music_vars + $32, x
		adc music_vars + $2f, x
		sta music_vars + $32, x
		lda music_vars + $35, x
		adc #$00
		sta music_vars + $35, x
		inc music_vars + $26, x
		iny 
		lda (music_ptr_2), y
		cmp #$ff
		bne lE68E
		lda #$00
		sta music_vars + $26, x
		inc music_vars + $23, x
lE68E:
		jmp lE8DF

lE691:
		lda music_vars + $50, x
		bmi lE6A7
		lda music_vars + $2f, x
		cmp #$01
		bne lE6A7
		lda #$fe
		sta music_vars + $38, x
		lda #$ff
		sta music_vars + $63, x
lE6A7:
		lda music_vars + $47, x
		asl 
		asl 
		asl 
		tay 
		lda instruments + $5, y
		sta music_vars + $72
		lda instruments + $6, y
		sta music_vars + $73
		lda instruments + $7, y
		sta music_vars + $6e
		ldy music_vars + $47, x
		lda music_tables + $20, y
		sta music_vars + $77
		lda music_tables, y
		sta music_vars + $78
		lda music_tables + $40, y
		sta music_vars + $7c
		lda music_tables + $60, y
		sta music_vars + $7d
		lda music_vars + $6f, x
		and #$40
		beq lE6F7
		clc 
		lda music_vars + $41, x
		adc music_vars + $74, x
		sta music_vars + $41, x
		lda music_vars + $44, x
		adc #$00
		sta music_vars + $44, x
		jmp lE710

lE6F7:
		lda music_vars + $6f, x
		and #$20
		beq lE710
		sec 
		lda music_vars + $41, x
		sbc music_vars + $74, x
		sta music_vars + $41, x
		lda music_vars + $44, x
		sbc #$00
		sta music_vars + $44, x
lE710:
		lda music_vars + $6e
		bpl lE769
		lda music_vars + $47, x
		stx music_vars + $20
		tay 
		lda pattern_data, y
		sta music_ptr_3
		lda pattern_data + $5, y
		sta music_ptr_3 + $1
		ldy music_vars + $5d, x
		lda (music_ptr_3), y
		bpl lE74B
		cmp #$85
		bne lE734
		jmp lE8DF

lE734:
		ldx music_vars + $6
		sta voice1_control, x
		iny 
		lda (music_ptr_3), y
		sta voice1_frequency + $1, x
		ldx music_vars + $20
		iny 
		tya 
		sta music_vars + $5d, x
		jmp lE903

lE74B:
		sta music_vars + $54, x
		iny 
		sec 
		lda music_vars + $41, x
		sbc (music_ptr_3), y
		sta music_vars + $41, x
		iny 
		lda music_vars + $44, x
		sbc (music_ptr_3), y
		sta music_vars + $44, x
		iny 
		tya 
		sta music_vars + $5d, x
		jmp lE8DF

lE769:
		lda music_vars + $6e
		and #$01
		beq lE797
		lda music_vars + $66, x
		cmp #$01
		beq lE784
		cmp music_vars + $69
		bcc lE797
		lda #$00
		sta music_vars + $66, x
		jmp lE797

lE784:
		lda #$6f
		ldy music_vars + $6
		sta voice1_frequency, y
		sta voice1_frequency + $1, y
		lda #$81
		sta voice1_control, y
		jmp lE903

lE797:
		lda music_vars + $6e
		and #$02
		bne lE7A1
		jmp lE82E

lE7A1:
		lda music_vars + $54, x
		bpl lE7CA
		lda music_vars + $60, x
		and #$01
		beq lE7B6
		lda music_vars + $4a, x
		clc 
		adc #$0c
		jmp lE7B9

lE7B6:
		lda music_vars + $4a, x
lE7B9:
		asl 
		tay 
		lda freq_table, y
		sta music_vars + $41, x
		lda freq_table + $1, y
		sta music_vars + $44, x
		jmp lE82E

lE7CA:
		lda music_vars + $6e
		and #$40
		beq lE7DD
		lda music_vars + $63, x
		cmp #$10
		bcc lE7DD
		lda #$60
		sta music_vars + $72
lE7DD:
		lda music_vars + $63, x
		cmp music_vars + $77
		bcc lE82E
		lda music_vars + $79, x
		bne lE80C
		clc 
		lda music_vars + $57, x
		adc music_vars + $72
		sta music_vars + $57, x
		lda music_vars + $5a, x
		adc #$00
		sta music_vars + $5a, x
		cmp music_vars + $7c
		bne lE82E
		lda music_vars + $79, x
		eor #$01
		sta music_vars + $79, x
		jmp lE82E

lE80C:
		sec 
		lda music_vars + $57, x
		sbc music_vars + $72
		sta music_vars + $57, x
		lda music_vars + $5a, x
		sbc #$00
		sta music_vars + $5a, x
		cmp music_vars + $7d
		bne lE82E
		lda music_vars + $79, x
		eor #$01
		sta music_vars + $79, x
		jmp lE82E

lE82E:
		lda music_vars + $6e
		and #$04
		beq lE871
		lda music_vars + $63, x
		cmp music_vars + $78
		bcc lE871
		lda music_vars + $60, x
		and #$07
		cmp #$02
		bcc lE84A
		cmp #$06
		bcc lE85F
lE84A:
		clc 
		lda music_vars + $41, x
		adc music_vars + $73
		sta music_vars + $41, x
		lda music_vars + $44, x
		adc #$00
		sta music_vars + $44, x
		jmp lE871

lE85F:
		sec 
		lda music_vars + $41, x
		sbc music_vars + $73
		sta music_vars + $41, x
		lda music_vars + $44, x
		sbc #$00
		sta music_vars + $44, x
lE871:
		lda music_vars + $6e
		and #$08
		beq lE89F
		lda music_vars + $73
		asl 
		asl 
		sta music_vars + $1f
		lda music_vars + $60, x
		clc 
		and #$03
		adc music_vars + $1f
		tay 
		clc 
		lda music_vars + $4a, x
		adc music_vars + $7, y
		asl 
		tay 
		lda freq_table, y
		sta music_vars + $41, x
		lda freq_table + $1, y
		sta music_vars + $44, x
lE89F:
		lda music_vars + $6e
		and #$10
		beq lE8C4
		lda music_vars + $63, x
		beq lE8C4
		cmp #$03
		bcs lE8C4
		ldy music_vars + $6
		lda #$4c
		sta voice1_frequency, y
		lda #$68
		sta voice1_frequency + $1, y
		lda #$15
		sta voice1_control, y
		jmp lE903

lE8C4:
		lda music_vars + $6e
		and #$20
		beq lE8DF
		lda music_vars + $63, x
		beq lE8DF
		cmp #$07
		bcc lE8D7
		lda #$41
		.byte	$2c	; bit abs: skips the lda #$11
lE8D7:
		lda #$11
		sta music_vars + $54, x
		jmp lE8DF

lE8DF:
		ldy music_vars + $6
		lda music_vars + $54, x
		and music_vars + $38, x
		sta voice1_control, y
		lda music_vars + $41, x
		sta voice1_frequency, y
		lda music_vars + $44, x
		sta voice1_frequency + $1, y
		lda music_vars + $57, x
		sta voice1_pulse_width, y
		lda music_vars + $5a, x
		sta voice1_frequency + $3, y
lE903:
		inc music_vars + $60, x
		inc music_vars + $66, x
		inc music_vars + $63, x
		dex 
		bmi lE912
		jmp lE56A

lE912:
		rts 


music_tune_2:
		lda #$40
		sta music_vars + $1
		lda music_vars + $3d
		sta music_ptr_1
		lda music_vars + $40
		sta music_ptr_1 + $1
		ldy #$00
		lda #$0e
		sta music_vars + $6
		lda (music_ptr_1), y
		asl 
		tay 
		lda freq_table, y
		sta music_vars + $43
		lda freq_table + $1, y
		sta music_vars + $46
		lda #$00
		tay 
		sta music_vars + $5c
		iny 
		lda (music_ptr_1), y
		sta music_vars + $59
		clc 
		rol music_vars + $59
		rol music_vars + $5c
		rol music_vars + $59
		rol music_vars + $5c
		rol music_vars + $59
		rol music_vars + $5c
		rol music_vars + $59
		rol music_vars + $5c
		iny 
		lda (music_ptr_1), y
		sta music_vars + $54
		iny 
		lda (music_ptr_1), y
		pha 
		iny 
		sty music_vars + $21
		lda (music_ptr_1), y
		ldy #$0e
		sta voice1_sustain_release, y
		pla 
		sta voice1_attack_decay, y
		lda music_vars + $54
		and #$fe
		sta voice1_control, y
		ora #$01
		sta voice1_control, y
		ldy music_vars + $21
		iny 
		lda (music_ptr_1), y
		sta music_vars + $76
		iny 
		lda (music_ptr_1), y
		sta music_vars + $7b
		rts 

music_sfx_voice:
		clc 
		lda music_vars + $59
		adc music_vars + $7b
		sta music_vars + $59
		lda music_vars + $5c
		adc #$00
		sta music_vars + $5c
		clc 
		lda music_vars + $46
		adc music_vars + $76
		sta music_vars + $46
		lda music_vars + $46
		sta voice1_frequency + $f
		lda music_vars + $59
		sta voice3_pulse_width
		lda music_vars + $5c
		sta voice1_frequency + $11
		rts 

music_vars:
		.byte	$40, $00, $00, $00, $07, $0e, $00, $04, $00, $04, $00, $03, $00, $03, $00, $0c
		.byte	$09, $05, $00, $00, $0c, $00, $0c, $0c, $08, $05, $00, $0c, $09, $04, $00, $0c
		.byte	$00, $00, $00, $02, $02, $01, $00, $00, $03, $01, $02, $02, $02, $02, $02, $0c
		.byte	$0c, $0c, $e6, $e6, $12, $00, $00, $01, $ff, $ff, $ff, $31, $02, $cc, $ed, $ef
		.byte	$ed, $04, $82, $00, $1f, $0f, $00, $09, $04, $00, $2e, $2e, $00, $08, $08, $00
		.byte	$0c, $0c, $20, $41, $41, $41, $00, $c9, $40, $00, $08, $02, $00, $00, $00, $00
		.byte	$3e, $3e, $3e, $04, $04, $42, $3e, $01, $3e, $06, $06, $06, $06, $06, $0a, $00
		.byte	$00, $80, $c9, $03, $00, $00, $00, $01, $01, $00, $00, $00, $0f, $01
freq_table:
		.byte	$00, $00, $27, $01, $38, $01, $4b, $01, $5f, $01, $73, $01, $8a, $01, $a1, $01
		.byte	$ba, $01, $d4, $01, $f0, $01, $0e, $02, $2d, $02, $4e, $02, $71, $02, $96, $02
		.byte	$bd, $02, $e7, $02, $13, $03, $42, $03, $74, $03, $a9, $03, $e0, $03, $1b, $04
		.byte	$5a, $04, $9b, $04, $e2, $04, $2c, $05, $7b, $05, $ce, $05, $27, $06, $85, $06
		.byte	$e8, $06, $51, $07, $c1, $07, $37, $08, $b4, $08, $37, $09, $c4, $09, $57, $0a
		.byte	$f5, $0a, $9c, $0b, $4e, $0c, $09, $0d, $d0, $0d, $a3, $0e, $82, $0f, $6e, $10
		.byte	$68, $11, $6e, $12, $88, $13, $af, $14, $eb, $15, $39, $17, $9c, $18, $13, $1a
		.byte	$a1, $1b, $46, $1d, $04, $1f, $dc, $20, $d0, $22, $dc, $24, $10, $27, $5e, $29
		.byte	$d6, $2b, $72, $2e, $38, $31, $26, $34, $42, $37, $8c, $3a, $08, $3e, $b8, $41
		.byte	$a0, $45, $b8, $49, $20, $4e, $bc, $52, $ac, $57, $e4, $5c, $70, $62, $4c, $68
		.byte	$84, $6e, $18, $75, $10, $7c, $70, $83, $40, $8b, $70, $93, $40, $9c, $78, $a5
		.byte	$58, $af, $c8, $b9, $e0, $c4, $98, $d0, $08, $dd, $30, $ea, $20, $f8, $2e, $fd
tune_table:
		.byte	<tune0_voice1, <tune0_voice2, <tune0_voice3, >tune0_voice1, >tune0_voice2, >tune0_voice3
		.byte	<tune1_voice1, <tune1_voice2, <tune1_voice3, >tune1_voice1, >tune1_voice2, >tune1_voice3
		.byte	<tune2_voice1, <tune2_voice2, <pattern_24, >tune2_voice1, >tune2_voice2, >pattern_24
		.byte	<tune3_voice1, <tune3_voice1, <tune3_voice1, >tune3_voice1, >tune3_voice1, >tune3_voice1

sfx_table:
		.addr	sfx_data, sfx_data + $8, sfx_data + $10, sfx_data + $18, sfx_data + $20, sfx_data + $28, sfx_data + $30, sfx_data + $38, sfx_data + $40, sfx_data + $48, sfx_data + $58, sfx_data + $60, sfx_data + $68, sfx_data + $70, sfx_data + $78, sfx_data + $80
		.addr	sfx_data + $88, sfx_data + $90, sfx_data + $98, sfx_data + $a0, sfx_data + $a8, sfx_data + $b0, sfx_data + $b8, sfx_data + $c0, sfx_data + $c8, sfx_data + $d0, sfx_data + $d8, sfx_data + $e0, sfx_data + $e8

sfx_data:
		.byte	$32, $00, $81, $07, $07, $f0, $00, $00, $51, $80, $15, $08, $07, $86, $00, $00
		.byte	$4c, $0d, $41, $89, $09, $81, $55, $00, $54, $80, $15, $89, $09, $82, $00, $00
		.byte	$54, $00, $81, $99, $09, $83, $00, $00, $01, $00, $15, $09, $09, $07, $00, $00
		.byte	$2f, $c1, $41, $09, $09, $01, $77, $00, $2f, $00, $81, $0a, $09, $b3, $00, $00
		.byte	$3b, $00, $15, $9c, $0c, $01, $00, $00, $4a, $00, $15, $9c, $0c, $02, $00, $00
		.byte	$3b, $00, $81, $0c, $0c, $30, $00, $00, $63, $00, $15, $0c, $0c, $d9, $00, $00
		.byte	$4e, $10, $43, $0c, $0c, $c0, $ff, $00, $36, $00, $81, $0b, $00, $76, $00, $00
		.byte	$58, $00, $15, $0b, $00, $06, $00, $00, $4e, $00, $15, $0b, $00, $12, $00, $00
		.byte	$00, $00, $81, $0b, $0b, $0d, $13, $00, $01, $00, $15, $0b, $0b, $01, $00, $00
		.byte	$01, $00, $15, $0a, $0b, $bf, $00, $00, $2e, $00, $15, $0b, $0b, $0a, $00, $00
		.byte	$00, $00, $15, $0a, $09, $f8, $00, $00, $04, $12, $41, $0c, $0c, $01, $20, $00
		.byte	$04, $42, $41, $0c, $0c, $02, $40, $00, $04, $72, $41, $0c, $0c, $03, $60, $00
		.byte	$1f, $80, $41, $0b, $08, $ce, $00, $00, $1e, $80, $15, $0b, $08, $33, $00, $00
		.byte	$50, $71, $71, $1a, $1a, $00, $ec, $00, $20, $80, $20, $88, $08, $00, $00, $00
		.byte	$3c, $80, $20, $66, $06, $00, $00, $00, $38, $80, $20, $66, $06, $00, $00, $00
pattern_lo:
		.byte	<pattern_00, <pattern_01, <pattern_02, <pattern_03, <pattern_04, <pattern_05, <pattern_06, <pattern_07, <pattern_08, <pattern_09, <pattern_10, <pattern_11, <pattern_12, <pattern_13
		.byte	<pattern_14, <pattern_15, <pattern_16, <pattern_17, <pattern_18, <pattern_19, <pattern_20, <pattern_21, <pattern_22, <pattern_23, <pattern_24, <pattern_25, <pattern_26
pattern_hi:
		.byte	>pattern_00, >pattern_01, >pattern_02, >pattern_03, >pattern_04, >pattern_05, >pattern_06, >pattern_07, >pattern_08, >pattern_09, >pattern_10, >pattern_11, >pattern_12, >pattern_13
		.byte	>pattern_14, >pattern_15, >pattern_16, >pattern_17, >pattern_18, >pattern_19, >pattern_20, >pattern_21, >pattern_22, >pattern_23, >pattern_24, >pattern_25, >pattern_26
pattern_data:
		.byte	$fa, $fa, $0d, $26, $26, $f0, $f0, $f1, $f1, $f1
pattern_00:
		.byte	$80, $00, $20, $00, $20, $ff
pattern_01:
		.byte	$89, $24, $08, $26, $02, $24, $02, $80, $00, $02, $89, $29, $02, $80, $00, $02
		.byte	$89, $24, $02, $26, $0c, $ff
pattern_02:
		.byte	$80, $00, $04, $89, $29, $02, $80, $00, $02, $89, $2b, $02, $29, $02, $80, $00
		.byte	$02, $89, $21, $02, $80, $00, $02, $89, $29, $02, $2b, $0c, $ff
pattern_03:
		.byte	$80, $00, $04, $89, $24, $02, $80, $00, $02, $89, $26, $02, $24, $02, $80, $00
		.byte	$02, $89, $29, $02, $80, $00, $02, $89, $24, $02, $26, $0c, $ff
pattern_04:
		.byte	$89, $21, $02, $2b, $02, $29, $02, $2b, $02, $29, $02, $28, $02, $29, $02, $28
		.byte	$02, $26, $02, $28, $02, $26, $02, $24, $02, $26, $04, $24, $02, $80, $00, $02
		.byte	$ff
pattern_05:
		.byte	$89, $1a, $02, $80, $00, $02, $89, $1a, $04, $26, $04, $1a, $02, $24, $02, $80
		.byte	$00, $02, $89, $24, $02, $1a, $04, $26, $04, $1a, $04, $ff
pattern_06:
		.byte	$89, $1f, $02, $80, $00, $02, $89, $1f, $04, $26, $04, $1f, $02, $1f, $04, $26
		.byte	$02, $1f, $04, $28, $04, $28, $04, $ff
tune0_voice1:
		.byte	$88, $01, $02, $03, $04, $01, $02, $03, $04, $01, $02, $03, $04, $01, $02, $03
		.byte	$04, $05, $06, $05, $06, $05, $06, $05, $06, $ff
pattern_18:
		.byte	$81, $32, $02, $83, $32, $02, $32, $02, $32, $02, $83, $32, $02, $32, $02, $32
		.byte	$02, $81, $32, $02, $83, $32, $02, $81, $32, $02, $81, $32, $02, $83, $32, $02
		.byte	$32, $02, $83, $32, $02, $32, $02, $32, $02, $ff
pattern_07:
		.byte	$81, $32, $02, $83, $32, $02, $32, $02, $32, $02, $82, $30, $02, $83, $32, $02
		.byte	$32, $02, $81, $32, $02, $83, $32, $02, $81, $32, $02, $32, $02, $83, $32, $02
		.byte	$82, $30, $02, $83, $32, $02, $32, $02, $32, $02, $81, $32, $02, $83, $32, $02
		.byte	$32, $02, $32, $02, $82, $30, $02, $83, $32, $02, $81, $32, $02, $82, $30, $02
		.byte	$81, $32, $02, $82, $30, $02, $81, $32, $02, $83, $32, $02, $82, $30, $02, $83
		.byte	$32, $02, $32, $02, $32, $02, $ff
tune0_voice3:
		.byte	$80, $00, $00, $12, $12, $12, $12, $07, $07, $07, $07, $07, $07, $07, $07, $07
		.byte	$07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $07, $ff
pattern_08:
		.byte	$84, $24, $08, $26, $02, $24, $02, $80, $00, $02, $84, $29, $02, $80, $00, $02
		.byte	$84, $24, $02, $26, $0c, $ff
pattern_09:
		.byte	$80, $00, $04, $84, $29, $02, $80, $00, $02, $84, $2b, $02, $29, $02, $80, $00
		.byte	$02, $84, $21, $02, $00, $02, $29, $02, $2b, $0c, $ff
pattern_19:
		.byte	$80, $00, $04, $84, $24, $02, $80, $00, $02, $84, $26, $02, $24, $02, $80, $00
		.byte	$02, $84, $29, $02, $80, $00, $02, $84, $24, $02, $26, $0c, $ff
pattern_10:
		.byte	$84, $21, $02, $2b, $02, $29, $02, $2b, $02, $29, $02, $28, $02, $29, $02, $28
		.byte	$02, $26, $02, $28, $02, $26, $02, $24, $02, $26, $04, $24, $02, $80, $00, $02
		.byte	$ff
pattern_11:
		.byte	$84, $2b, $08, $21, $02, $2b, $02, $80, $00, $02, $84, $30, $02, $80, $00, $02
		.byte	$84, $2b, $02, $21, $0c, $ff
pattern_12:
		.byte	$80, $00, $04, $84, $21, $02, $80, $00, $02, $84, $23, $02, $21, $02, $80, $00
		.byte	$02, $84, $32, $02, $80, $00, $02, $84, $21, $02, $23, $0c, $ff
pattern_20:
		.byte	$80, $00, $04, $84, $2b, $02, $80, $00, $02, $84, $21, $02, $2b, $02, $80, $00
		.byte	$02, $84, $30, $02, $80, $00, $02, $84, $2b, $02, $21, $0c, $ff
pattern_13:
		.byte	$84, $1a, $08, $18, $06, $1a, $02, $80, $00, $02, $84, $1a, $02, $18, $04, $1a
		.byte	$04, $09, $04, $13, $08, $11, $06, $13, $02, $80, $00, $02, $84, $13, $02, $11
		.byte	$04, $13, $04, $18, $04, $1a, $08, $18, $06, $1a, $02, $80, $00, $02, $84, $1a
		.byte	$02, $18, $04, $1a, $04, $09, $04, $13, $02, $1f, $02, $1d, $02, $1f, $02, $13
		.byte	$02, $1c, $02, $1d, $02, $1c, $02, $13, $02, $1c, $02, $13, $02, $18, $02, $13
		.byte	$04, $18, $02, $80, $00, $02, $ff
tune0_voice2:
		.byte	$88, $08, $09, $13, $0a, $0b, $0c, $14, $94, $0a, $88, $0d, $0d, $0d, $0d, $0d
		.byte	$0d, $0d, $0d, $0d, $0d, $0d, $0d, $ff
pattern_14:
		.byte	$89, $0e, $02, $0e, $02, $80, $00, $02, $89, $0e, $02, $0e, $02, $0e, $02, $80
		.byte	$00, $02, $89, $0e, $02, $0e, $02, $0e, $02, $80, $00, $02, $89, $0e, $02, $11
		.byte	$02, $11, $02, $13, $02, $13, $02, $ff
pattern_15:
		.byte	$89, $09, $02, $09, $02, $80, $00, $02, $89, $09, $02, $09, $02, $09, $02, $80
		.byte	$00, $02, $89, $09, $02, $13, $02, $13, $02, $80, $00, $02, $89, $13, $02, $13
		.byte	$02, $13, $02, $13, $02, $13, $02, $ff
pattern_16:
		.byte	$89, $09, $02, $ff
pattern_17:
		.byte	$89, $0e, $02, $0e, $02, $80, $00, $02, $89, $1a, $02, $0e, $02, $0e, $02, $80
		.byte	$00, $02, $89, $1a, $02, $0e, $02, $0e, $02, $80, $00, $02, $89, $1a, $02, $11
		.byte	$02, $1d, $02, $13, $02, $1f, $02, $ff
tune2_voice1:
		.byte	$90, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e, $0e
		.byte	$0e, $0f, $0f, $0f, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10, $10
		.byte	$10, $10, $10, $10, $11, $11, $11, $11, $11, $11, $11, $11, $ff
pattern_21:
		.byte	$81, $32, $02, $80, $00, $08, $ff
pattern_22:
		.byte	$81, $32, $02, $80, $00, $02, $83, $32, $02, $80, $00, $02, $ff
pattern_23:
		.byte	$82, $30, $02, $80, $00, $02, $83, $32, $02, $80, $00, $02, $ff
tune2_voice2:
		.byte	$80, $15, $15, $15, $15, $15, $15, $15, $15, $16, $16, $16, $16, $16, $16, $16
		.byte	$16, $16, $16, $16, $16, $16, $16, $16, $16, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $ff
pattern_24:
		.byte	$89, $1f, $08, $1c, $04, $18, $0c, $1c, $0c, $1f, $0c, $24, $18, $28, $08, $26
		.byte	$04, $24, $0c, $1c, $0c, $1e, $0c, $1f, $18, $1f, $08, $1f, $04, $28, $14, $26
		.byte	$04, $24, $0c, $17, $18, $15, $08, $17, $04, $24, $0c, $24, $0c, $1d, $0c, $1c
		.byte	$0c, $18, $18, $80, $00, $04, $ff
tune1_voice1:
		.byte	$88, $18, $ff
pattern_25:
		.byte	$84, $13, $0c, $18, $24, $09, $24, $18, $18, $1a, $0c, $13, $24, $18, $18, $1a
		.byte	$04, $1c, $04, $1e, $04, $1f, $24, $18, $18, $13, $0c, $18, $24, $80, $00, $04
		.byte	$ff
tune1_voice2:
		.byte	$88, $19, $ff
pattern_26:
		.byte	$8e, $1f, $08, $1c, $04, $18, $0c, $18, $0c, $1a, $0c, $15, $18, $24, $08, $1f
		.byte	$04, $24, $0c, $18, $0c, $1a, $0c, $24, $0c, $17, $0c, $1f, $08, $1d, $04, $24
		.byte	$14, $17, $04, $1f, $0c, $1f, $18, $1f, $08, $1e, $04, $18, $0c, $18, $0c, $1f
		.byte	$0c, $18, $0c, $0c, $18, $80, $00, $04, $ff
tune1_voice3:
		.byte	$88, $1a, $ff
tune3_voice1:
		.byte	$88, $ff, $81, $28, $41, $00, $0d, $10, $40, $f0, $80, $30, $80, $15, $80, $20
		.byte	$80, $10, $80, $20, $85, $81, $30, $11, $00, $02, $40, $c0, $03, $80, $30, $80
		.byte	$15, $80, $20, $80, $10, $80, $20, $80, $20, $80, $10, $80, $20, $85, $81, $20
		.byte	$41, $cc, $05, $41, $65, $03, $41, $dd, $03, $40, $18, $01, $40, $00, $00, $00
		.byte	$85, $00, $85

instruments:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $11, $07, $97, $06, $00, $00, $00, $80
		.byte	$11, $09, $f7, $08, $00, $00, $00, $80, $11, $0c, $c8, $08, $00, $00, $00, $80
		.byte	$41, $09, $09, $02, $00, $40, $00, $03, $41, $0d, $0d, $01, $00, $c4, $10, $06
		.byte	$15, $0a, $00, $08, $00, $00, $00, $00, $43, $29, $80, $01, $00, $30, $00, $02
		.byte	$41, $2c, $99, $00, $00, $60, $26, $26, $41, $09, $09, $08, $00, $c9, $03, $0a
		.byte	$41, $01, $d9, $00, $00, $f0, $20, $46, $41, $01, $ce, $01, $00, $28, $10, $06
		.byte	$41, $09, $08, $06, $00, $ff, $00, $0a, $41, $09, $08, $06, $00, $ff, $01, $0a
		.byte	$41, $0a, $0a, $02, $00, $40, $00, $03
music_tables:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00
		.fill	18, $01
		.byte	$04, $01, $01, $01, $04, $04, $00, $00, $00, $00, $03, $00, $00, $00
		.fill	24, $01
		.byte	$00, $00, $00, $00
		.fill	28, $0f
		.byte	$00, $00, $00, $00
		.fill	28, $01

sfx_start:
		asl 
		tax 
		lda current_tune
		cmp #$02
		bne lF252
		lda sfx_table, x
		sta music_vars + $3d
		lda sfx_table + $1, x
		sta music_vars + $40
		lda #$00
		sta voice3_control
		lda #$80
		sta music_vars + $1
lF252:
		rts 

current_tune:
		.byte	$00

tune_init:
		sta current_tune
		tay 
		pha 
		lda music_vars + $2b, y
		sta music_vars + $2a
		lda music_vars + $6a, y
		sta music_vars + $69
		pla 
		asl 
		sta music_vars + $1f
		asl 
		clc 
		adc music_vars + $1f
		tax 
		ldy #$00
lF272:
		lda tune_table, x
		sta music_vars + $3b, y
		inx 
		iny 
		cpy #$06
		bne lF272
		ldx #$02
		lda #$00
lF282:
		sta music_vars + $23, x
		sta music_vars + $26, x
		sta music_vars + $60, x
		sta music_vars + $66, x
		lda #$01
		sta music_vars + $2f, x
		dex 
		bpl lF282
		lda #$00
		sta voice1_control
		sta voice2_control
		sta voice3_control
		sta filter_control
		lda #$0f
		sta sid_vol_filter
		lda #$80
		sta music_vars
		lda #$02
		sta music_state
		rts 

music_state:
		.byte	$02

tune_stop:
		lda #$00
		sta music_vars
		sta music_state
		rts 


; NMI, reset, IRQ: set at run time
.virtual $fffa
cpu_vectors:
		.addr	?, ?, ?
.endv
