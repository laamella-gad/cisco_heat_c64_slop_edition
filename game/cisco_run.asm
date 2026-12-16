; KERNAL IRQ handler, used while the end sequence runs with $01=$37
; jumped to by: irq_chain_2
kernal_irq = $ea31

; called by: trainer_ask_yn
getin = $ffe4

.virtual $0001
; ---------------------------------------------------------------- zero page (rest)
; written by: clear_variables, video_init, dead_reset, end_sequence, show_end_picture
cpu_port:		.byte	?
; current level script record
; read by: next_script_record
; written by: next_script_record, start_level_script
script_ptr:		.addr	?
; read by: next_script_record
; written by: next_script_record
segment_ptr:		.addr	?
; ---------------------------------------------------------------- zero page
; destination row while decoding a road row
; read by: decode_road_row, set_object_x, find_road_edge, skid_tick
; written by: decode_road_row, object_row_ptr
row_dest_ptr:		.addr	?
.endv

.virtual $000a
; read pointer into the level's road segment data
; read by: decode_road_row
; written by: next_script_record, decode_road_row
road_data_ptr:		.addr	?
; read by: draw_object_shape, script_event_flags
; written by: draw_object_shape, script_event_flags
script_offset:		.byte	?
.endv

.virtual $000e
; modified by: irq_hud
irq_frames:		.byte	?
.endv

.virtual $0011
; 0 low, 1 high
; read by: player_control, toggle_gear
; written by: level_init, toggle_gear
gear:		.byte	?
; read by: to_decimal
; written by: to_decimal
; modified by: to_decimal
digit_count:		.byte	?
.endv

.virtual $0014
; set by the IRQ at the top of every frame
; written by: irq_hud
frame_done:		.byte	?
.endv

.virtual $0016
; read by: band_raster_line
; written by: game_init, irq_hud
raster_temp:		.byte	?
; read by: build_sprites, update_object_frame
; written by: game_init
sprite_limit:		.byte	?
; read by: irq_hud
; written by: irq_hud
; modified by: build_sprites
back_sprites_ready:		.byte	?
; distance given to create_object
; read by: create_object
; written by: run_event_timers, create_lights, event_spawn_car_4, event_spawn_car_12, event_spawn_car_13, event_spawn_car_3, event_spawn_obstacle_5, event_spawn_obstacle_6, event_spawn_obstacle_7, event_spawn_obstacle_8, event_spawn_obstacle_9, event_spawn_obstacle_10, event_spawn_car_1, event_spawn_car_11, event_spawn_car_2, event_spawn_player, event_spawn_rival, event_spawn_bonus_marker, event_spawn_checkpoint, event_spawn_ramp, event_spawn_slow_patch, event_spawn_hazard, event_spawn_barrier, create_backdrop, event_spawn_traffic
new_obj_distance:		.byte	?
.endv

.virtual $001b
; read by: create_object
; written by: create_object
new_obj_type:		.byte	?
; read by: create_object
; written by: create_object
new_obj_flags:		.byte	?
.endv

.virtual $001e
; read by: draw_object_shape, blit_rect
; written by: copy_playfield, draw_object_shape
blit_width:		.byte	?
; read by: blit_rect
; written by: copy_playfield, draw_object_shape, ctl_clear_window
; modified by: draw_object_shape, ctl_clear_window
blit_rows:		.byte	?
.endv

.virtual $0022
; read by: draw_object_shape, player_control, obj_start_lights, play_sfx
; written by: draw_backdrop, move_objects, build_sprites, find_free_object, run_object_handlers
obj_index:		.byte	?
; target of jmp_vector
; read by: script_run_event, jmp_vector, print_run_control
; written by: get_event_handler, run_object_handlers, print_run_control
jump_vector:		.addr	?
; read by: build_sprites
; written by: build_sprites
; modified by: build_sprites
sprites_left:		.byte	?
; read by: draw_object_shape, scale_position, update_object_frame, set_object_x, slow_down, position_bonus, set_player_frame, light_sequence, times_3
; written by: draw_object_shape, scale_position, update_object_frame, set_object_x, slow_down, position_bonus, set_player_frame, light_sequence, times_3
temp:		.byte	?
; read by: scale_position, position_bonus
; written by: scale_position, position_bonus
; modified by: scale_position
temp_hi:		.byte	?
.endv

.virtual $0030
; read by: script_event_flags, script_timer_event
; written by: next_script_record
script_flags:		.byte	?
; read by: script_run_event, show_message
; written by: next_script_record, bonus_message
script_message:		.byte	?
; read by: script_set_colours, script_event_176d, script_timer_event
; written by: next_script_record
script_param:		.byte	?
; read by: blit_rect
; written by: copy_playfield, draw_object_shape
blit_dest_step:		.byte	?
; read by: copy_memory, blit_rect, ctl_substring, print_string, skip_strings
; written by: copy_playfield, draw_object_shape, load_level_graphics, draw_hud, end_sequence, blit_object, ctl_substring, print_string, skip_strings
; modified by: copy_memory, print_string
blit_src:		.addr	?
; read by: fill_memory, copy_memory, blit_object, blit_rect
; written by: copy_playfield, draw_object_shape, clear_variables, load_level_graphics, clear_objects, draw_hud, failed_screen, end_sequence, blit_object
; modified by: fill_memory, copy_memory
blit_dest:		.addr	?
; read by: draw_object_shape, update_object_frame, set_player_frame
; written by: draw_object_shape, update_object_frame, set_player_frame
obj_frame_ptr:		.addr	?
.endv

.virtual $003c
; read by: dead_debug_print
; written by: dead_debug_print
debug_ptr:		.addr	?
; written by: fill_memory, copy_memory
; modified by: fill_memory, copy_memory
fill_pages:		.byte	?
; read by: blit_rect
; written by: copy_playfield, draw_object_shape
blit_src_step:		.byte	?
; 24 bit number to convert
; read by: to_decimal
; written by: to_decimal
; modified by: divide_by_10
number_lo:		.byte	?
; read by: to_decimal
; written by: to_decimal
; modified by: divide_by_10
number_mid:		.byte	?
; read by: to_decimal
; written by: to_decimal
; modified by: divide_by_10
number_hi:		.byte	?
.endv

.virtual $0044
; read by: divide_by_10
; written by: divide_by_10
div_remainder:		.byte	?
; read by: to_decimal
; written by: update_score, show_speed, time_count_patch
min_digits:		.byte	?
; read by: ctl_clear_window, put_char
; written by: ctl_newline
print_screen_ptr:		.addr	?
; read by: put_char
; written by: ctl_newline
print_colour_ptr:		.addr	?
; read by: ctl_clear_window
; written by: ctl_clear_window
window_row_ptr:		.addr	?
; read by: load_sprite_block
; written by: load_sprite_block
sprite_block_ptr:		.addr	?
; read by: load_sprite_block
; written by: load_sprite_block
; modified by: load_sprite_block
sprite_x_msb:		.byte	?
; written by: player_control
; modified by: player_control
joy_bits:		.byte	?
; object slot of the player's car
; read by: skid_tick, draw_skid_marks
; written by: event_spawn_player
player_slot:		.byte	?
; read by: test_collision
; written by: event_spawn_player
player_created:		.byte	?
; read by: draw_skid_marks, test_collision
; written by: player_reset
player_x:		.byte	?
; read by: test_collision
; written by: player_reset
player_y:		.byte	?
; read by: test_collision
; written by: test_collision
collide_dx:		.byte	?
; written by: test_collision
collide_dy:		.byte	?
; read by: check_level_end, obj_player
; written by: level_init
; modified by: next_script_record, obj_checkpoint
checkpoints_left:		.byte	?
; read by: position_bonus, position_bonus_screen, multiply_16x8
; written by: multiply_16x8
mul_operand:		.word	?
; read by: multiply_16x8
; written by: position_bonus, position_bonus_screen
; modified by: multiply_16x8
mul_result:		.long	?
; read by: main_loop, read_keys
; written by: read_keys
paused:		.byte	?
; read by: draw_skid_marks
; written by: draw_skid_marks
skid_ptr:		.addr	?
; bit 7: playfield shown from $5400, else $5000
; read by: copy_playfield, irq_playfield
; written by: copy_playfield
screen_buffer:		.byte	?
; read by: irq_hud
; written by: irq_hud
; modified by: copy_playfield
splits_dirty:		.byte	?
; read by: draw_backdrop, set_object_row, irq_hud
; written by: decode_road_row, game_init
road_rows:		.byte	?
; read by: read_keys
; written by: read_keys
music_off:		.byte	?
; read by: out_of_time
; written by: out_of_time
; modified by: obj_player
continue_timer:		.byte	?
.endv

.virtual $00a7
; read by: music_voices, music_tune_2
; written by: music_voices, music_tune_2
music_ptr_1:		.addr	?
; read by: music_voices
; written by: music_voices
music_ptr_2:		.addr	?
; read by: music_voices
; written by: music_voices
music_ptr_3:		.addr	?
.endv

.virtual $00f0
; read by: rival_wander
wander_mask:		.byte	?
.endv
; jumped to by: show_end_picture
; written by: show_end_picture
l0200 = $0200
*=$0800

; ---------------------------------------------------------------- $0800-$1000
; 19 rows of 64 characters: the road as decoded from the level data, before scrolling
; read by: decode_road_row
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

; unused, left over from the development tools
leftover_text:
		.text	"ANELWINDROADMAPKEYPRINTTRAMTOLLM"
		.text	"USIC"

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
; read by: restore_status_line
status_line = $0dd3

hud_colour_template:
		.fill	16, $0b
		.byte	$0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a, $0a
		.fill	86, $0b
		.fill	45, $0a
		.fill	48, $0b
		.fill	31, $0b
; read by: restore_status_line
status_line_colour = $0ec3

; $cc fill
unused_0ee2:
		.fill	285, $cc
		.byte	$00

; ---------------------------------------------------------------- main
; entry from the trainer
; jumped to by: game_over, trainer
start:
		jsr new_game
; jumped to by: wait_any_key_to_start, level_complete, use_credit_patch
restart_level:
		sei 
		ldx #$ff
		txs 
		cli 
		jsr game_init
		jsr level_init
		jsr next_script_record
		jsr build_sprites
		jsr flush_keys
main_loop:
		jsr read_keys
		lda paused
		bne l1048
		jsr update_hud
		jsr fill_colour_buffer
		jsr road_advance
		jsr road_advance
		jsr draw_backdrop
		jsr build_sprites
		jsr copy_playfield
		jsr copy_colours
		jsr run_object_handlers
		jsr run_object_handlers
		jsr message_tick
		jsr check_level_end
		jsr bonus_message
		jsr out_of_time
; jumped to by: main_loop
l1048:
		jmp main_loop

; called by: obj_start_lights
wait_any_key_to_start:
		ldx #$66
		ldy #$10
		jsr print_with_prefix
		lda title_shown
		bne l1060
		inc title_shown
		jsr title_screen
		jmp restart_level

; jumped to by: wait_any_key_to_start
l1060:
		jsr wait_key
		jmp restore_status_line

any_key_text:
		.null	$01, $07, " ANY KEY TO START "

; M music, space fire (sfx), P pause
; called by: main_loop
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
; jumped to by: read_keys
l1097:
		rts 

; jumped to by: read_keys
l1098:
		inc fire_pressed
		lda time_lo
		and #$01
		clc 
		adc #$1b
		jmp music_sfx

; jumped to by: read_keys
l10A6:
		lda music_off
		beq l10B5
		lda music_off
		eor #$ff
		sta music_off
		lda #$02
		jmp music_init

; jumped to by: read_keys
l10B5:
		lda music_off
		eor #$ff
		sta music_off
		jmp music_stop

; called by: main_loop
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
; jumped to by: next_segment_row
l10DE:
		lda segment_state
		beq next_script_record
		cmp #$01
		beq l1134
		dec segment_count
		bmi l10EF
; called by: next_script_record
; jumped to by: road_advance
next_segment_row:
		jmp decode_road_row

; jumped to by: road_advance
l10EF:
		lda #$00
		sta segment_state
		beq l10DE
		rts 

; called by: restart_level
; jumped to by: road_advance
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

; jumped to by: next_script_record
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
; jumped to by: road_advance
l1134:
		ldy #$01
		lda (segment_ptr), y
		bne l113E
		inc segment_state
		rts 

; jumped to by: next_script_record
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

; read by: update_score
; modified by: road_advance
road_rle_state:
		.byte	$00

; RLE row into playfield_buffer, counts road_rows
; jumped to by: next_segment_row
decode_road_row:
		lda #<playfield_buffer
		sta row_dest_ptr
		lda #>playfield_buffer
		sta row_dest_ptr + $1
		lda road_data_ptr
		pha 
		lda road_data_ptr + $1
		pha 
; jumped to by: decode_road_row
l1165:
		ldy #$00
		lda (road_data_ptr), y
		cmp #$ff
		bne l119D
		pla 
		sta road_data_ptr + $1
		pla 
		sta road_data_ptr
		lda #$00
		sta road_scan_ptr
		lda #$08
		sta road_scan_ptr_hi
		ldy #$00
; jumped to by: decode_road_row
l117F:
; self-modified operand of the lda at $117f
; read by: decode_road_row
; written by: decode_road_row
road_scan_ptr = * + 1
; ---------------------------------------------------------------- remaining names
; read by: decode_road_row
; written by: decode_road_row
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
; jumped to by: decode_road_row
l119A:
		sty road_rows
		rts 

; jumped to by: decode_road_row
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
		ldy #$00
		pla 
; jumped to by: decode_road_row
l11B2:
		sta (row_dest_ptr), y
		iny 
		dex 
		bne l11B2
		tya 
		clc 
		adc row_dest_ptr
		sta row_dest_ptr
		lda row_dest_ptr + $1
		adc #$00
		sta row_dest_ptr + $1
		jmp l1165

; called by: main_loop
draw_backdrop:
		ldx backdrop_slot
		beq l11DC
		stx obj_index
		lda road_rows
		sta obj_row, x
		lda scroll_x
		sta obj_x, x
		jsr draw_object_shape
; jumped to by: draw_backdrop
l11DC:
		rts 

; back buffer screen, then flip screen_buffer
; called by: main_loop
copy_playfield:
		lda #$00
		clc 
		adc scroll_x
		sta blit_src
		lda #$08
		adc #$00
		sta blit_src + $1
		lda screen_buffer
		pha 
		bmi l11FA
		lda #$f4
		sta blit_dest
		lda #$54
		sta blit_dest + $1
		bne l1202
; jumped to by: copy_playfield
l11FA:
		lda #$f4
		sta blit_dest
		lda #$50
		sta blit_dest + $1
; jumped to by: copy_playfield
l1202:
		lda #$20
		sta blit_width
		lda #$13
		sta blit_rows
		lda #$40
		sta blit_src_step
		lda #$28
		sta blit_dest_step
		jsr blit_rect
		pla 
		eor #$ff
		sta screen_buffer
		inc splits_dirty
		rts 

; colour_buffer to colour RAM
; called by: main_loop
copy_colours:
		lda vic_raster
		cmp #$b0
		bne copy_colours
		ldx scroll_x
		ldy #$00
; jumped to by: copy_colours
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

; called by: road_advance
move_objects:
		ldx #$23
; jumped to by: move_objects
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

; jumped to by: move_objects
l12D1:
		lda obj_distance, x
		sec 
		sbc #$05
		sta obj_distance, x
		bpl l12E3
		lda #$00
		sta obj_type, x
		beq l12E6
; jumped to by: move_objects
l12E3:
		jsr update_object_frame
; jumped to by: move_objects
l12E6:
		dex 
		bne l12A4
		jsr animate_bands
		jsr animate_bands
; called by: move_objects
animate_bands:
		ldx #$ff
; jumped to by: animate_bands
l12F1:
		inx 
		lda band_positions, x
		cmp #$fe
		beq l1305
		sec 
		sbc #$01
; jumped to by: animate_bands
l12FC:
		sta band_positions, x
		bpl l12F1
		lda #$00
		beq l12FC

; jumped to by: animate_bands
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
; jumped to by: animate_bands
l132F:
		rts 

; called by: build_sprites
clear_back_sprites:
		ldy #$07
; jumped to by: clear_back_sprites
l1332:
		lda #$8b
		sta back_sprites + $a, y
		lda #$00
		sta back_sprites + $2a, y
		dey 
		bpl l1332
		rts 

; called by: restart_level, main_loop
build_sprites:
		jsr clear_back_sprites
		lda sprite_limit
		sta sprites_left
; jumped to by: build_sprites
l1347:
		ldx #$23
; jumped to by: build_sprites
l1349:
		stx obj_index
		lda obj_type, x
		beq l1365
		lda obj_flags, x
		and #$04
		bne l1365
		lda obj_distance, x
		cmp sprites_left
		bne l1365
		cmp #$2d
		bcs l1365
		jsr draw_object
; jumped to by: build_sprites
l1365:
		dex 
		bne l1349
		dec sprites_left
		bpl l1347
		inc back_sprites_ready
; jumped to by: draw_object
l136E:
		rts 

; called by: build_sprites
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
; jumped to by: draw_object
l1396:
		jmp draw_object_shape

; called by: draw_backdrop
; jumped to by: draw_object
draw_object_shape:
		lda obj_flags, x
		and #$80
		bne l13A3
		jmp l14C6

; jumped to by: draw_object_shape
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
; jumped to by: draw_object_shape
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
; jumped to by: draw_object_shape
l142B:
		ldy blit_width
; jumped to by: draw_object_shape
l142D:
		sty script_offset
		jsr find_free_sprite
		bmi l148B
		lda draw_y
		sta back_sprites + $22, y
		lda obj_colour, x
		bmi l1442
		sta back_sprites + $2, y
; jumped to by: draw_object_shape
l1442:
		lda draw_width
		cmp #$15
		beq l144C
		sta back_sprites + $2a, y
; jumped to by: draw_object_shape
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

; jumped to by: draw_object_shape
l146C:
		cmp #$02
		bcs l1477
		lda draw_x_lo
		cmp #$20
		bcc l147C
; jumped to by: draw_object_shape
l1477:
		lda #$8b
		sta back_sprites + $a, y
; jumped to by: draw_object_shape
l147C:
		tya 
		asl 
		tay 
		lda draw_x_lo
		sta back_sprites + $12, y
		lda draw_x_hi
		sta back_sprites + $13, y
; jumped to by: draw_object_shape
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

; jumped to by: draw_object_shape
l14C5:
		rts 

; jumped to by: draw_object_shape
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
; jumped to by: draw_object_shape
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
; jumped to by: draw_object_shape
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

; jumped to by: draw_object_shape
l1516:
		pha 
		lda obj_frame_lo, x
		sta blit_src
		lda obj_frame_hi, x
		sta blit_src + $1
		lda obj_height, x
		sta blit_rows
		pla 
; jumped to by: draw_object_shape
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
; jumped to by: find_free_sprite
l1546:
		rts 

; called by: draw_object_shape
find_free_sprite:
		ldy #$07
; jumped to by: find_free_sprite
l1549:
		lda back_sprites + $a, y
		cmp #$8b
		beq l1546
		dey 
		bpl l1549
		rts 

; read by: draw_object_shape
; written by: draw_object_shape
draw_x_lo:
		.byte	$88
; read by: draw_object_shape
; written by: draw_object_shape
draw_x_hi:		.byte	$00
; read by: draw_object_shape
; written by: draw_object_shape
draw_y:		.byte	$a5
; written by: draw_object_shape
draw_y_hi:		.byte	$00
; read by: draw_object_shape
; written by: draw_object_shape
draw_x0_lo:		.byte	$88
; read by: draw_object_shape
; written by: draw_object_shape
draw_x0_hi:		.byte	$00
; read by: draw_object_shape
; written by: draw_object_shape
draw_width:		.byte	$15
; read by: draw_object_shape
; written by: draw_object_shape
draw_height:		.byte	$15
; read by: draw_object_shape
; written by: draw_object_shape
; modified by: draw_object_shape
draw_sprite_count:		.byte	$04

; A * Y (8x8 multiply), result in A/Y
; called by: draw_object_shape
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
; jumped to by: update_object_frame
l157A:
		rts 

; called by: move_objects, obj_rival
; jumped to by: create_object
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

; jumped to by: update_object_frame
l15B2:
		lda obj_flags, x
		and #$80
		beq l15BD
		ldy #$0e
		bne l15C3

; jumped to by: update_object_frame
l15BD:
		ldy #$04
		lda (obj_frame_ptr), y
		asl 
		tay 
; jumped to by: update_object_frame
l15C3:
		lda lane_table_ptrs, y
		sta lane_table_operand
		lda lane_table_ptrs + $1, y
		sta $15d4
		ldy obj_distance, x
; written by: update_object_frame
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
; jumped to by: update_object_frame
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
; jumped to by: update_object_frame
l162D:
		rts 

; called by: draw_object
set_object_row:
		ldy obj_distance, x
		lda road_rows
		cmp #$08
		bcc l1639
		lda #$07
; jumped to by: set_object_row
l1639:
		clc 
		adc perspective_table, y
		cmp #$12
		bcc l1643
		lda #$12
; jumped to by: set_object_row
l1643:
		sta obj_row, x
		rts 

; jumped to by: set_object_x
l1647:
		lda #$00
		rts 

; x from the road edges on the object's row
; called by: draw_object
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
; jumped to by: set_object_x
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
; jumped to by: set_object_x
l167D:
		tya 
		clc 
		adc #$02
; jumped to by: set_object_x
l1681:
		sta obj_x, x
		rts 

; jumped to by: set_object_x
l1685:
		jsr find_road_edge
		cpy #$01
		bne l168F
		lda #$00
		rts 

; jumped to by: set_object_x
l168F:
		sty temp
		ldy obj_row, x
		lda obj_lane, x
		sec 
		sbc width_table, y
		bpl l169F
		lda #$00
; jumped to by: set_object_x
l169F:
		clc 
		adc temp
		sta obj_x, x
		rts 

; jumped to by: set_object_x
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
; jumped to by: set_object_x
l16C6:
		tya 
; jumped to by: set_object_x
l16C7:
		sec 
		sbc obj_width, x
		sta obj_x, x
; jumped to by: create_object
l16CE:
		rts 

; called by: set_object_x
find_road_edge:
		ldy #$00
; jumped to by: find_road_edge
l16D1:
		lda (row_dest_ptr), y
		iny 
		cmp #$20
		bne l16D1
		rts 

; BUG: flashes the border forever when all slots are taken
; called by: create_object
find_free_object:
		ldx #$23
; jumped to by: find_free_object
l16DB:
		lda obj_type, x
		beq l16E3
		dex 
		bne l16DB
; jumped to by: find_free_object
l16E3:
		txa 
		sta obj_index
		bne l16EE
; jumped to by: find_free_object
l16E8:
		inc border_color
		jmp l16E8

; jumped to by: find_free_object
l16EE:
		rts 

; A type, X flags, new_obj_distance
; called by: create_lights, event_spawn_player, event_spawn_rival, event_spawn_bonus_marker, event_spawn_checkpoint, event_spawn_ramp, event_spawn_slow_patch, event_spawn_hazard, event_spawn_barrier, create_backdrop, event_spawn_traffic
; jumped to by: event_spawn_car_4, event_spawn_car_12, event_spawn_car_13, event_spawn_car_3, event_spawn_obstacle_5, event_spawn_obstacle_6, event_spawn_obstacle_7, event_spawn_obstacle_8, event_spawn_obstacle_9, event_spawn_obstacle_10, event_spawn_car_1, event_spawn_car_11, event_spawn_car_2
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
; jumped to by: create_object
l1706:
		sta obj_distance, x
		jsr set_object_shape
		lda new_obj_flags
		and #$87
		sta obj_flags, x
		jmp update_object_frame

; called by: create_object
set_object_shape:
		lda obj_type, x
		asl 
		tay 
		lda obj_shape_table, y
		sta obj_shape_lo, x
		lda obj_shape_table + $1, y
		sta obj_shape_hi, x
		rts 

; called by: next_script_record
script_event_flags:
		sty script_offset
		lda script_flags
		beq l1747
		and #$40
		beq l1735
		jsr script_timer_event
; jumped to by: script_event_flags
l1735:
		lda script_flags
		and #$08
		beq l173E
		jsr show_message
; jumped to by: script_event_flags
l173E:
		lda script_flags
		and #$04
		beq l1747
		jsr script_run_event
; jumped to by: script_event_flags
l1747:
		lda script_flags
		and #$10
		beq l1750
		jsr script_event_176d
; jumped to by: script_event_flags
l1750:
		lda script_flags
		and #$80
		beq l1759
		jsr script_set_colours
; jumped to by: script_event_flags
l1759:
		ldy script_offset
		rts 

; called by: script_event_flags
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

; called by: script_event_flags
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

; called by: script_event_flags
script_run_event:
		lda script_message
		jsr get_event_handler
		jmp (jump_vector)

; called by: script_event_flags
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
; jumped to by: script_timer_event
l17A0:
		rts 

; jumped to by: script_timer_event
l17A1:
		lda script_flags
		and #$01
		beq l17AC
		lda #$00
		sta event_timers
; jumped to by: script_timer_event
l17AC:
		lda script_flags
		and #$02
		beq l17A0
		lda #$00
		sta event_timers + $2
		rts 

; called by: script_event_flags
; jumped to by: bonus_message
show_message:
		lda #$14
		sta message_time_left
		ldx #$5b
		ldy #$33
		jsr print_string
		lda script_message
		sta message_index
		ldx #$60
		ldy #$33
		jmp print_nth_string

; called by: main_loop
message_tick:
		lda message_time_left
		bmi l1803
		beq l17EF
		dec message_time_left
		and #$02
		beq restore_status_line
		ldx #$5b
		ldy #$33
		jsr print_string
		lda message_index
		ldx #$60
		ldy #$33
		jmp print_nth_string

; jumped to by: message_tick
l17EF:
		dec message_time_left
; called by: level_init, level_complete, out_of_time
; jumped to by: wait_any_key_to_start, message_tick
restore_status_line:
		ldx #$18
; jumped to by: restore_status_line
l17F4:
		lda status_line, x
		sta screen_0 + $d1, x
		lda status_line_colour, x
		sta color_ram + $d1, x
		dex 
		bpl l17F4
; jumped to by: message_tick
l1803:
		rts 

; called by: script_run_event, run_event_timers
get_event_handler:
		asl 
		tay 
		lda event_handler_table, y
		sta jump_vector
		lda event_handler_table + $1, y
		sta jump_vector + $1
		rts 

; called by: road_advance
run_event_timers:
		lda #$00
		sta new_obj_distance
		ldy #$06
; jumped to by: run_event_timers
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
; jumped to by: run_event_timers
l1831:
		dex 
		txa 
		sta event_timers + $1, y
; jumped to by: run_event_timers
l1836:
		dey 
		dey 
		bpl l1817
		rts 

; called by: run_event_timers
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
; jumped to by: event_timer_reset
l185D:
		ldx #$14
		rts 

; jumped to by: event_timer_reset
l1860:
		ldx #$03
		rts 

; jumped to by: event_timer_reset
l1863:
		ldx #$0a
		rts 

; called by: set_object_x, skid_tick
object_row_ptr:
		tay 
		lda row_ptr_lo, y
		sta row_dest_ptr
		lda row_ptr_hi, y
		sta row_dest_ptr + $1
		rts 

; 19 rows of playfield_buffer
; read by: draw_object_shape, object_row_ptr
row_ptr_lo:
		.byte	$00, $40, $80, $c0, $00, $40, $80, $c0, $00, $40, $80, $c0, $00, $40, $80, $c0
		.byte	$00, $40, $80
; read by: draw_object_shape, object_row_ptr
row_ptr_hi:
		.byte	$08, $08, $08, $08, $09, $09, $09, $09, $0a, $0a, $0a, $0a, $0b, $0b, $0b, $0b
		.byte	$0c, $0c, $0c

; called by: main_loop
run_object_handlers:
		lda #$01
		sta handler_index
		ldx #$23
; jumped to by: run_object_handlers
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
; jumped to by: run_object_handlers
l18CB:
		jsr jmp_vector
; jumped to by: run_object_handlers
l18CE:
		dex 
		bne l189F
		lda handler_index
		sta position
		rts 

; read by: run_object_handlers
; written by: run_object_handlers
; modified by: run_object_handlers
handler_index:
		.byte	$07

; called by: run_event_timers, run_object_handlers
jmp_vector:
		jmp (jump_vector)

; unused: border flash forever
dead_flash_loop:
		inc border_color
		jmp dead_flash_loop

; called by: restart_level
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
; jumped to by: game_init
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

; called by: game_init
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
; jumped to by: clear_variables
l1945:
		sta cpu_port, x
		dex 
		bne l1945
		rts 

; called by: restart_level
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
; read by: level_init
level_time_table:
		.word	$0352, $02e4, $0190, $0186, $017c

; read by: fill_colour_buffer
; written by: script_set_colours, level_init
road_colour_1:
		.byte	$0b
; read by: colour_row
; written by: script_set_colours, level_init
road_colour_2:		.byte	$0b

; called by: start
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

; called by: level_init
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
; read by: load_level_graphics
level_shape_table:
		.addr	shapes + $a58, shapes + $9f4, shapes + $9f4, shapes + $9f4, shapes + $9f4
; per level: characters copied to $4780
; read by: load_level_graphics
level_chars_table:
		.addr	level1_chars, level2_chars, level2_chars, level2_chars, level2_chars

; called by: main_loop, level_init
fill_colour_buffer:
		lda scroll_x
		clc 
		adc #$20
		sec 
		sbc #$20
		sta colour_row_operand
		beq l1A37
		jsr colour_row
; jumped to by: fill_colour_buffer
l1A37:
		ldx scroll_x
		cpx #$20
		beq l1A7F
		lda road_colour_1
; jumped to by: fill_colour_buffer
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
; jumped to by: fill_colour_buffer
l1A7F:
		rts 

; called by: fill_colour_buffer
colour_row:
		ldx #$00
		lda road_colour_2
; jumped to by: colour_row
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
; written by: fill_colour_buffer
colour_row_operand = * + 1
		cpx #$10	; operand set by fill_colour_buffer
		bne l1A85
		rts 

; called by: game_init
clear_objects:
		ldx #$a7
		ldy #$02
		lda #<obj_type
		sta blit_dest
		lda #>obj_type
		sta blit_dest + $1
		lda #$00
		jmp fill_memory

; called by: game_init
create_rivals:
		ldy #$05
; jumped to by: create_rivals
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

; read by: create_rivals
rival_distance:
		.byte	$0d, $08, $0f, $14, $22, $1c
; read by: create_rivals
rival_lane:
		.byte	$0c, $04, $02, $0e, $05, $0a
; read by: create_rivals
rival_speed:
		.byte	$04, $03, $04, $03, $04, $03, $03

; called by: game_init
print_window:
		ldx #$68
		ldy #$34
		jmp print_string

; called by: level_init
; jumped to by: next_script_record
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

; called by: game_init
clear_screens:
		ldx #$00
; jumped to by: clear_screens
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
; read by: game_init
joy_keys_default:
		.text	"27/,5"

; called by: game_init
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
		ldx #$b4
		ldy #$1b
		jsr print_string
		lda #$00
		tax 
		ldy level
		jsr print_number
		ldx #$a4
		ldy #$1b
		jmp print_string

gear_text:
		.null	$02, $0b, $01, $01, $03, "LOW", $05, $04, $0b, "HIGH"
level_text:
		.null	$02, $06, $05, $01, $05

; X hi, Y lo of a 50 byte block
; called by: irq_hud, irq_playfield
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
; jumped to by: load_sprite_block
l1BD6:
		lda (sprite_block_ptr), y
		sta vic_sprite_colors, x
		iny 
		inx 
		cpx #$08
		bne l1BD6
		ldx #$00
; jumped to by: load_sprite_block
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
; jumped to by: load_sprite_block
l1BF5:
		lda (sprite_block_ptr), y
		sta vic_sprite_coords, x
		iny 
		clc 
		lda (sprite_block_ptr), y
		beq l1C01
		sec 
; jumped to by: load_sprite_block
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
; jumped to by: load_sprite_block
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
; jumped to by: load_sprite_block
l1C21:
		clc 
		lda (sprite_block_ptr), y
		beq l1C27
		sec 
; jumped to by: load_sprite_block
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
; written by: show_speed, time_count_patch
hud_sprites:
		.byte	$01, $02, $07, $07, $07, $05, $03, $03, $03, $07, $88, $84, $89, $87, $80, $8b
		.byte	$8b, $8a, $21, $00, $39, $00, $51, $00, $ac, $00, $f6, $00, $0e, $01, $26, $01
		.byte	$43, $00, $3d, $3d, $3d, $3d, $3d, $3d, $3d, $3d, $00, $00, $00, $00, $00, $00
		.byte	$00, $00
; written by: time_count_patch
hud_time_ptrs = $1c42
; written by: show_position
hud_position_ptr = $1c45
; written by: show_speed
hud_speed_ptrs = $1c46

; shown in the playfield
; written by: irq_hud, light_sequence
play_sprites:
		.byte	$01, $00, $0b, $0b, $0b, $0b, $00, $00, $00, $00, $8b, $8b, $8b, $8b, $ba, $ba
		.byte	$ba, $ba, $00, $00, $00, $00, $00, $00, $00, $00, $c7, $00, $b2, $00, $9d, $00
		.byte	$88, $00, $00, $00, $00, $00, $90, $90, $90, $90, $00, $00, $00, $00, $00, $00
		.byte	$00, $00
; built by build_sprites, copied to play_sprites by the IRQ
; read by: find_free_sprite, irq_hud
; written by: clear_back_sprites, draw_object_shape
back_sprites:
		.byte	$01, $00, $0b, $0b, $0b, $0b, $00, $00, $00, $00, $8b, $8b, $8b, $8b, $ba, $ba
		.byte	$ba, $ba, $00, $00, $00, $00, $00, $00, $00, $00, $c7, $00, $b2, $00, $9d, $00
		.byte	$88, $00, $00, $00, $00, $00, $90, $90, $90, $90, $00, $00, $00, $00, $00, $00
		.byte	$00, $00

; called by: game_init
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

; unused: jumps to $c900
dead_reset:
		sei 
		lda #$37
		sta cpu_port
		lda #$00
		sta vic_irq_enable
		lda #$81
		sta cia1_irq_control
		lda #$15
		sta vic_memory_setup
		lda #$1b
		sta vic_control_1
		lda #$08
		sta vic_control_2
		lda cia2_direction_a
		ora #$03
		sta cia2_direction_a
		lda cia2_port_a
		ora #$03
		sta cia2_port_a
		jmp lC900

irq:
		pha 
		txa 
		pha 
		tya 
		pha 
		lda #$01
		sta vic_irq_status
		jmp (irq_vector)

; jumped to by: irq_hud, irq_playfield, irq_band, band_raster_line
irq_return:
		pla 
		tay 
		pla 
		tax 
		pla 
		rti 

; called by: video_init, clear_window, end_sequence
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

; called by: irq_chain_2, irq_hud, irq_playfield, irq_band, band_raster_line
set_raster:
		sta vic_raster
		lda vic_control_1
		and #$7f
		sta vic_control_1
		rts 

; read by: irq
; written by: set_irq_chain
irq_vector:
		.addr	irq_main

; read by: irq_chain_1, irq_main, irq_band
; written by: irq_band, band_raster_line
; modified by: irq_hud, irq_playfield, irq_band
irq_phase:
		.byte	$01

; read by: set_irq_chain
irq_chain_table:
		.addr	irq_main, irq_chain_1, irq_chain_2

irq_chain_1:
		lda irq_phase
		beq irq_hud
		jmp l1EA7

irq_chain_2:
		jmp l1D93

; jumped to by: irq_chain_2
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
; jumped to by: irq_chain_1, irq_main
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
		ldx #$1c
		ldy #$38
		jsr load_sprite_block
		lda back_sprites_ready
		beq l1DED
		ldx #$31
; jumped to by: irq_hud
l1DE1:
		lda back_sprites, x
		sta play_sprites, x
		dex 
		bpl l1DE1
		inx 
		stx back_sprites_ready
; jumped to by: irq_hud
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
; jumped to by: irq_hud
l1E02:
		jsr music_play
		jmp irq_return

; jumped to by: irq_main
irq_playfield:
		inc irq_phase
		lda #$03
		jsr band_raster_line
		jsr set_raster
		lda #$00
		sta band_colour_toggle
		ldx #$1c
		ldy #$6a
		jsr load_sprite_block
		lda screen_buffer
		bmi l1E27
		lda #$40
		bne l1E29

; jumped to by: irq_playfield
l1E27:
		lda #$50
; jumped to by: irq_playfield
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
; jumped to by: irq_main
irq_band:
		lda band_colour_toggle
		bmi l1E50
		lda #$0b
		ldy #$ff
		bmi l1E54

; jumped to by: irq_band
l1E50:
		lda #$0c
		ldy #$00
; jumped to by: irq_band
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

; jumped to by: irq_band
l1E6E:
		jsr set_raster
		lda #$00
		sta irq_phase
		jmp irq_return

; read by: irq_band
; written by: irq_playfield, irq_band
band_colour_toggle:
		.byte	$ff

; called by: game_init, irq_hud
compute_bands:
		ldx #$00
; jumped to by: compute_bands
l1E7C:
		ldy band_positions, x
		bmi l1E8D
		lda perspective_table, y
		jsr band_raster_line
		sta band_lines, x
		inx 
		bne l1E7C
; jumped to by: compute_bands
l1E8D:
		tya 
		sta band_lines, x
		rts 

; called by: irq_playfield, compute_bands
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
; jumped to by: band_raster_line
l1EA4:
		lda #$fe
; jumped to by: band_raster_line
l1EA6:
		rts 

; jumped to by: irq_chain_1
l1EA7:
		lda #$fe
		jsr set_raster
		lda #$00
		sta irq_phase
		jmp irq_return

; jumped to by: obj_checkpoint, obj_bonus_marker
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
; jumped to by: obj_car
l1EE8:
		rts 

obj_hazard:
		lda vic_raster
		and #$03
		bne obj_char_obstacle
		lda #$1a
		jsr play_sfx
; jumped to by: obj_hazard
obj_char_obstacle:
		lda crash_state
		bne l1F1F
		lda #$06
		sta collision_range
		bne l1F06
obj_barrier:
		lda #$0a
		sta collision_range
; jumped to by: obj_char_obstacle
l1F06:
		jsr test_collision
		beq l1F1F
		inc debug_barrier_count
		ldy speed
		cpy #$32
		bcs l1F17
		lda #$01
; jumped to by: obj_barrier
l1F17:
		sta crash_state
		lda #$00
		sta anim_index
; jumped to by: obj_car, obj_char_obstacle, obj_barrier, obj_ramp, obj_slow_patch, check_level_end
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

; jumped to by: obj_ramp
l1F3A:
		lda #$01
; jumped to by: obj_ramp
l1F3C:
		sta speed
		rts 

obj_slow_patch:
		lda vic_raster
		and #$07
		bne l1F4C
		lda #$19
		jsr play_sfx
; jumped to by: obj_slow_patch
l1F4C:
		lda crash_state
		bne l1F1F
		lda #$0a
		sta collision_range
		jsr test_collision
		beq l1F1F
		lda #$14
		jmp slow_down

; called by: player_move, player_control
; jumped to by: obj_slow_patch
slow_down:
		sta temp
		lda speed
		sec 
		sbc temp
		cmp #$af
		bcc l1F6E
		lda #$00
; jumped to by: slow_down
l1F6E:
		sta speed
		rts 

; called by: main_loop
check_level_end:
		lda checkpoints_left
		bpl l1F1F
		lda speed
		bne l1F1F
; jumped to by: crack_level_skip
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

; jumped to by: level_complete
l1FAC:
		jmp restart_level

; called by: main_loop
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

; jumped to by: bonus_message
l1FCC:
		lda #$00
		sta bonus_trigger
		sta bonus_index
; jumped to by: bonus_message, position_bonus
l1FD4:
		rts 

; called by: bonus_message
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

; called by: position_bonus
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

; read by: bonus_message, position_bonus
; written by: bonus_message
; modified by: bonus_message
bonus_index:
		.byte	$00
; read by: bonus_message
; written by: bonus_message
; modified by: obj_bonus_marker
bonus_trigger:		.byte	$00
; read by: bonus_message
bonus_messages:
		.byte	$10, $11, $12, $00

; read by: time_bonus
level_bonus_table:
		.word	$0000, $012c, $0064, $00b4, $005a

; called by: main_loop
out_of_time:
		lda continue_timer
		beq l2092
		lda #$00
		sta continue_timer
		ldx #$ca
		ldy #$23
		jsr print_with_prefix
		jsr long_delay
		ldx #$f6
		ldy #$23
		jsr print_with_prefix
		lda #$00
		tax 
		ldy credits
		jsr print_number
		jsr long_delay
		jsr restore_status_line
		lda credits
		beq l20A2
		ldx #$b4
		ldy #$23
		jsr print_with_prefix
; jumped to by: out_of_time
l2082:
		jsr get_key
		beq l2082
		cmp #$59
		beq use_credit_patch
		cmp #$4e
		beq l20A2
		jmp l2082

; jumped to by: out_of_time
l2092:
		lda time_lo
		and #$07
		bne l20A1
		lda time_flash
		eor #$ff
		sta time_flash
; jumped to by: out_of_time
l20A1:
		rts 

; jumped to by: out_of_time
l20A2:
		jmp game_over

; trainer "unlimited credits" turns the dec into an lda
; jumped to by: out_of_time
; written by: trainer
use_credit_patch:
		dec credits
		lda #$00
		sta score
		sta score + $1
		sta score + $2
		jmp restart_level

; jumped to by: out_of_time
game_over:
		ldx #$e0
		ldy #$23
		jsr print_with_prefix
		jsr long_delay
		jsr long_delay
		jsr show_title
		jsr wait_key
		jmp start

; called by: game_over
show_title:
		jsr clear_window
		ldx #$3a
		ldy #$22
		jsr print_string
		jsr long_delay
		jmp wait_key

; called by: wait_any_key_to_start
title_screen:
		jsr clear_window
		jsr failed_screen
		ldx #$f2
		ldy #$20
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

; called by: show_title, title_screen, game_finished
clear_window:
		sei 
		lda #$01
		jsr set_irq_chain
		lda #$00
		sta player_active
		cli 
		ldx #$33
		ldy #$22
		jsr print_string
; called by: title_screen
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

; jumped to by: level_complete
game_finished:
		jsr clear_window
		ldx #$6d
		ldy #$23
		jsr print_string
; jumped to by: trainer
end_sequence:
		sei 
		lda #$37
		sta cpu_port
		lda #$00
		sta vic_irq_enable
		lda #$81
		sta cia1_irq_control
		lda #$4f
		sta $0314
		lda #$1d
		sta $0315
		lda #$1d
		sta $0318
		lda #$1d
		sta $0319
		lda #$00
		sta vic_sprite_enable
		lda #$15
		sta $0326
		lda #$25
		sta $0327
		lda #$02
		jsr set_irq_chain
		cli 
		lda #$ae
		sta end_loader_param
		lda #$23
		sta wiped_loader + $39
		lda #$06
		sta wiped_loader + $3a
		lda #$00
		sta wiped_loader + $36
		lda #$80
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

; zeros: the original's tape loader parameters, wiped by the crack
; written by: end_sequence
wiped_loader:
		.fill	56, $00
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00
; written by: end_sequence
end_loader_param = $23ab

continue_text:
		.null	$01, $07, "  CONTINUE Y OR N  "
out_of_time_text:
		.null	$01, $01, "    OUT OF TIME    "
game_over_text:
		.null	$01, $01, "    GAME OVER      "
credits_text:
		.null	$01, $05, "      CREDITS  "

; called by: level_complete
checkpoint_screen:
		ldx #$9f
		ldy #$24
		jsr print_with_prefix
		lda #$00
		tax 
		ldy position
		jsr print_number
		lda #$20
		jmp print_char

; called by: level_complete
time_bonus_screen:
		ldx #$af
		ldy #$24
		jsr print_with_prefix
		lda #$00
		tax 
		ldy minutes
		jsr print_number
		ldx #$b9
		ldy #$24
		jsr print_string
		lda #$00
		tax 
		ldy seconds
		jsr print_number
		ldx #$c2
		ldy #$24
		jmp print_string

; called by: level_complete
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
		ldx #$cb
		ldy #$24
		jsr print_with_prefix
		lda #$00
		ldx mul_operand + $1
		ldy mul_operand
		jsr print_number
		lda #$20
		jmp print_char

; called by: wait_any_key_to_start, out_of_time, game_over, checkpoint_screen, time_bonus_screen, position_bonus_screen
print_with_prefix:
		txa 
		pha 
		tya 
		pha 
		ldx #$5b
		ldy #$33
		jsr print_string
		pla 
		tay 
		pla 
		tax 
		jmp print_string

; called by: level_complete, out_of_time, game_over, show_title, title_screen
; jumped to by: title_screen
long_delay:
		ldx #$fa
		jsr wait_frames
; called by: level_complete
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

; called by: player_move, player_control, steer_left, steer_right
; jumped to by: player_move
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
; jumped to by: set_player_frame
l2515:
		rts 

; jumped to by: obj_player
l2516:
		lda speed
		beq l2515
		jsr player_move
		lda #$fd
		jsr player_control
		lda #$fd
		jsr player_control
		jmp player_reset

; called by: set_player_frame
player_move:
		ldy #$00
		lda obj_x, x
		sec 
		sbc #$1d
		beq l2543
		bmi l253B
		ldy #$fb
		bne l253D

; jumped to by: player_move
l253B:
		ldy #$f7
; jumped to by: player_move
l253D:
		tya 
		jsr player_control
		lda #$ff
; jumped to by: player_move
l2543:
		eor #$ff
		rts 

; jumped to by: obj_player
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
; jumped to by: player_move
l255D:
		lda jump_anim_table, y
		bmi l256B
		sta obj_frame, x
		inc anim_index
		jmp set_player_frame

; jumped to by: player_move
l256B:
		lda #$00
		sta anim_index
		sta crash_state
		rts 

; jumped to by: player_move
l2574:
		ldy anim_index
		bne l2581
		lda #$07
		jsr play_sfx
		ldy anim_index
; jumped to by: player_move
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

; jumped to by: player_move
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

; jumped to by: obj_player
l25B8:
		lda crash_state
		bne l2546
		lda gear_delay_count
		beq l25C5
		dec gear_delay_count
; jumped to by: obj_player
l25C5:
		lda time_lo
		ora time_hi
		bne l25CF
		dec continue_timer
; jumped to by: obj_player
l25CF:
		jsr player_handler
; called by: event_spawn_player
; jumped to by: set_player_frame
player_reset:
		lda obj_x, x
		sta player_x
		clc 
		adc obj_width, x
		sta player_y
		rts 

; called by: obj_player
player_handler:
		lda joy_state
; called by: set_player_frame, player_move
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
; jumped to by: player_control
l25FC:
		asl joy_bits
		bcs l2603
		jsr toggle_gear
; jumped to by: player_control
l2603:
		asl joy_bits
		bcs l260A
		jsr steer_right
; jumped to by: player_control
l260A:
		asl joy_bits
		bcs l2611
		jsr steer_left
; jumped to by: player_control
l2611:
		asl joy_bits
		bcs l2618
		jsr gear_delay
; jumped to by: player_control
l2618:
		asl joy_bits
		bcc l2624
		lda #$03
		jsr slow_down
		ldx obj_index
		rts 

; jumped to by: player_control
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
; jumped to by: player_control
l263B:
		sta speed
		jmp l264B

; jumped to by: player_control
l2641:
		cmp #$64
		beq l2686
		dec speed
		jmp l2686

; jumped to by: player_control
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
; jumped to by: player_control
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
; jumped to by: player_control
l2686:
		rts 

; called by: player_control
gear_delay:
		lda speed
		sec 
		sbc #$0a
		cmp #$aa
		bcc l2693
		lda #$00
; jumped to by: gear_delay
l2693:
		sta speed
		rts 

; called by: player_control
toggle_gear:
		lda gear_delay_count
		bne l26C1
		lda #$02
		sta gear_delay_count
		lda gear
		eor #$ff
		sta gear
		bmi l26AF
; called by: draw_hud
show_gear:
		lda #$91
		ldy #$92
		bne l26B3

; jumped to by: toggle_gear
l26AF:
		lda #$92
		ldy #$91
; jumped to by: show_gear
l26B3:
		sta screen_0 + $32
		sty screen_0 + $5a
		lda #$0a
		sta color_ram + $32
		sta color_ram + $5a
; jumped to by: toggle_gear
l26C1:
		rts 

; called by: player_control
steer_left:
		lda #$01
		sta obj_frame, x
		jsr set_player_frame
; jumped to by: skid_tick
l26CA:
		lda obj_x, x
		cmp #$2c
		bcc l26DA
		beq l26DA
		dec obj_x, x
		dec obj_x, x
		rts 

; jumped to by: steer_left
l26DA:
		dec obj_x, x
		bpl l26E5
		lda #$00
		sta obj_x, x
		rts 

; jumped to by: steer_left
l26E5:
		dec scroll_x
		bpl l26EF
		lda #$00
		sta scroll_x
; jumped to by: steer_left
l26EF:
		rts 

; called by: player_control
steer_right:
		lda #$02
		sta obj_frame, x
		jsr set_player_frame
; jumped to by: skid_tick
l26F8:
		lda obj_x, x
		cmp #$0c
		bcs l2706
		inc obj_x, x
		inc obj_x, x
		rts 

; jumped to by: steer_right
l2706:
		inc obj_x, x
		lda obj_x, x
		cmp #$38
		bcc l2716
		lda #$38
		sta obj_x, x
		rts 

; jumped to by: steer_right
l2716:
		inc scroll_x
		lda scroll_x
		cmp #$20
		bcc l2725
		lda #$20
		sta scroll_x
; jumped to by: steer_right, skid_tick
l2725:
		rts 

; called by: road_advance
skid_tick:
		dec skid_delay
		bpl l2749
		lda #$01
		sta skid_delay
		ldx player_slot
		lda #$08
		jsr object_row_ptr
		ldy #$20
		lda (row_dest_ptr), y
		cmp #$1a
		bcs l2725
		cmp #$19
		bne l2746
		jmp l26F8

; jumped to by: skid_tick
l2746:
		jmp l26CA

; jumped to by: skid_tick, obj_rival
l2749:
		rts 

; written by: skid_tick
; modified by: skid_tick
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
; jumped to by: obj_rival
l2764:
		lda obj_distance, x
		cmp #$3c
		bcc l2779
		lda obj_colour, x
		bmi l2774
		lda #$04
		bne l2776

; jumped to by: obj_rival
l2774:
		lda #$03
; jumped to by: obj_rival
l2776:
		sta obj_speed, x
; jumped to by: obj_rival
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
; jumped to by: obj_rival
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

; called by: obj_rival, obj_traffic
car_follow_road:
		and #$01
		beq l27BE
		lda #$01
		bne l27C0

; jumped to by: car_follow_road
l27BE:
		lda #$ff
; jumped to by: car_follow_road
l27C0:
		clc 
		adc obj_lane, x
		bpl l27CA
		lda #$00
		beq l27D0

; jumped to by: car_follow_road
l27CA:
		cmp #$1e
		bcc l27D0
		lda #$1e
; jumped to by: car_follow_road
l27D0:
		sta obj_lane, x
		rts 

; read by: player_move
crash_anim_frames:
		.byte	$01, $01, $03, $03, $05, $05, $03, $03, $05, $05, $03, $03, $01, $01, $00, $00
		.byte	$ff
; read by: player_move
crash_anim_offsets:
		.byte	$12, $12, $10, $10, $0f, $0f, $0e, $0e, $0f, $0f, $10, $10, $12, $12, $11, $11
		.byte	$12, $12
; read by: player_move
; written by: obj_car, obj_barrier, player_move
; modified by: player_move
anim_index:		.byte	$00
; read by: player_move
jump_anim_table:
		.byte	$01, $01, $00, $00, $02, $02, $00, $00, $01, $01, $00, $00, $ff

; called by: irq_hud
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
; jumped to by: draw_skid_marks
l283E:
		ldx skid_x
		lda skid_colours, x
		bne l284D
		lda #$00
		sta skid_x
		beq l283E
; jumped to by: draw_skid_marks
l284D:
		sta (skid_ptr), y
		iny 
		sta (skid_ptr), y
		iny 
		sta (skid_ptr), y
		iny 
		sta (skid_ptr), y
		inc skid_x
; jumped to by: draw_skid_marks
l285B:
		rts 

; read by: draw_skid_marks
skid_colours:
		.byte	$08, $0c, $0a, $0f, $09, $0f, $0a, $0c, $00
; read by: draw_skid_marks
; written by: draw_skid_marks
; modified by: draw_skid_marks
skid_x:		.byte	$04
; written by: draw_skid_marks
; modified by: draw_skid_marks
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
; jumped to by: obj_traffic
l287D:
		lda crash_state
		bne l2891
		lda #$06
		sta collision_range
		jsr test_collision
		beq l2891
		lda #$01
		sta crash_state
; jumped to by: obj_traffic
l2891:
		rts 

; called by: obj_rival, obj_traffic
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
; jumped to by: rival_wander
l28B1:
		lda obj_colour, x
		bpl l28BB
		inc obj_lane, x
		bne l28BE
; jumped to by: rival_wander
l28BB:
		dec obj_lane, x
; jumped to by: rival_wander
l28BE:
		lda obj_lane, x
		bpl l28C7
		lda #$00
		beq l28CD

; jumped to by: rival_wander
l28C7:
		cmp #$1e
		bcc l28CD
		lda #$1e
; jumped to by: rival_wander
l28CD:
		sta obj_lane, x
		rts 

; read by: out_of_time
; written by: out_of_time
time_flash:
		.byte	$00
unused_28d2:
		.byte	$00, $00

obj_none_2:
		rts 

; unused: hex dump of debug counters
dead_debug_dump:
		pha 
		tya 
		pha 
		txa 
		pha 
		lda #$00
		sta debug_column
		jsr dead_debug_print
		pla 
		tax 
		pla 
		tay 
		pla 
; jumped to by: dead_debug_print
l28E7:
		rts 

; called by: dead_debug_dump
dead_debug_print:
		ldx #$00
; jumped to by: dead_debug_print
l28EA:
		lda debug_entry_1, x
		inx 
		sta debug_ptr
		lda debug_entry_1, x
		inx 
		sta debug_ptr + $1
		ora debug_ptr
		beq l28E7
		lda debug_entry_1, x
		inx 
		sta debug_count
		lda debug_count
		bmi l2919
		ldy #$00
; jumped to by: dead_debug_print
l2908:
		tya 
		pha 
		lda (debug_ptr), y
		jsr debug_hex_byte
		pla 
		tay 
		iny 
		cpy debug_count
		bne l2908
		beq l292C

; jumped to by: dead_debug_print
l2919:
		eor #$ff
		clc 
		adc #$01
		tay 
		dey 
; jumped to by: dead_debug_print
l2920:
		tya 
		pha 
		lda (debug_ptr), y
		jsr debug_hex_byte
		pla 
		tay 
		dey 
		bpl l2920
; jumped to by: dead_debug_print
l292C:
		lda #$15
		jsr debug_put_char
		bne l28EA
; called by: dead_debug_print
debug_hex_byte:
		pha 
		lsr 
		lsr 
		lsr 
		lsr 
		jsr debug_hex_digit
		pla 
; called by: debug_hex_byte
debug_hex_digit:
		and #$0f
		clc 
		adc #$6d
; called by: dead_debug_print
debug_put_char:
		ldy debug_column
		sta screen_0 + $c9, y
		lda #$01
		sta color_ram + $c9, y
		inc debug_column
		rts 

; read by: dead_debug_print
; written by: dead_debug_print
debug_count:
		.byte	$00
; read by: debug_put_char
; written by: dead_debug_dump
; modified by: debug_put_char
debug_column:		.byte	$00
; incremented by obj_barrier, only shown by dead_debug_dump
; modified by: obj_barrier
debug_barrier_count:		.byte	$00
debug_counters:
		.byte	$00, $00
unused_2955:
		.byte	$00, $00, $00, $00, $00, $00, $00

; values to dump: address, byte count (negative: high byte first), ended by address 0
; read by: dead_debug_print
debug_entry_1:
		.addr	debug_barrier_count
		.byte	$01

debug_entry_2:
		.addr	debug_counters
		.byte	$01

debug_entry_3:
		.addr	debug_counters + $1
		.byte	$01

debug_end:
		.addr	$0000

; called by: clear_variables
; jumped to by: clear_objects, failed_screen
fill_memory:
		cpx #$00
		beq l296C
		iny 
; jumped to by: fill_memory
l296C:
		sty fill_pages
		ldy #$00
; jumped to by: fill_memory
l2970:
		sta (blit_dest), y
		iny 
		bne l2977
		inc blit_dest + $1
; jumped to by: fill_memory
l2977:
		dex 
		bne l2970
		dec fill_pages
		bne l2970
		rts 

; called by: load_level_graphics, draw_hud, end_sequence
; jumped to by: load_level_graphics
copy_memory:
		txa 
		beq l2983
		iny 
; jumped to by: copy_memory
l2983:
		sty fill_pages
		ldy #$00
; jumped to by: copy_memory
l2987:
		lda (blit_src), y
		sta (blit_dest), y
		iny 
		bne l2992
		inc blit_src + $1
		inc blit_dest + $1
; jumped to by: copy_memory
l2992:
		dex 
		bne l2987
		dec fill_pages
		bne l2987
		rts 

; called by: draw_object_shape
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

; read by: blit_rect
; written by: blit_object
blit_add:
		.byte	$00

; called by: copy_playfield, blit_object
; jumped to by: blit_object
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
; jumped to by: blit_rect
l29D3:
		ldx blit_width
		dex 
; jumped to by: blit_rect
; read by: blit_object, blit_rect
; written by: blit_rect
l29D6:
		lda $0cd0, x	; operand set by blit_rect
		clc 
		adc blit_add
; read by: blit_rect
; written by: blit_rect
blit_dest_operand = * + 1
; read by: blit_rect
; written by: blit_rect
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

; called by: print_number, show_speed, time_count_patch
to_decimal:
		sty number_lo
		stx number_mid
		sta number_hi
		lda #$00
		sta digit_count
		lda #$ff
		pha 
; jumped to by: to_decimal
l2A16:
		jsr divide_by_10
		pha 
		inc digit_count
		lda number_mid
		ora number_lo
		ora number_hi
		bne l2A16
		tay 
		lda min_digits
		beq l2A38
		sec 
		sbc digit_count
		bcc l2A38
		tax 
		lda #$30
; jumped to by: to_decimal
l2A31:
		sta decimal_digits, y
		iny 
		dex 
		bne l2A31
; jumped to by: to_decimal
l2A38:
		pla 
		bpl l2A41
		lda #$00
		sta decimal_digits, y
		rts 

; jumped to by: to_decimal
l2A41:
		clc 
		adc #$30
		sta decimal_digits, y
		iny 
		bne l2A38
; called by: draw_hud, out_of_time, checkpoint_screen, time_bonus_screen, position_bonus_screen
; jumped to by: update_score
print_number:
		jsr to_decimal
		ldx #$a8
		ldy #$2a
		jmp print_string

; called by: to_decimal
divide_by_10:
		lda #$0a
		sta div_remainder
		lda #$00
		ldx #$18
; jumped to by: divide_by_10
l2A5C:
		rol number_lo
		rol number_mid
		rol number_hi
		rol 
		sec 
		sbc div_remainder
		bcs l2A6B
		adc div_remainder
		clc 
; jumped to by: divide_by_10
l2A6B:
		dex 
		bne l2A5C
		rol number_lo
		rol number_mid
		rol number_hi
		rts 

; called by: position_bonus, position_bonus_screen
multiply_16x8:
		lda #$00
		sta mul_operand
		sta mul_operand + $1
; jumped to by: multiply_16x8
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
; jumped to by: multiply_16x8
l2A8C:
		asl mul_result
		rol mul_result + $1
		lda mul_result + $2
		bne l2A7B
		rts 

; unused
screen_on:
		lda vic_control_1
		ora #$10
		sta vic_control_1
		rts 

; called by: game_init
screen_off:
		lda vic_control_1
		and #$ef
		sta vic_control_1
		rts 

; jumped to by: update_score
l2AA7:
		rts 

; read by: show_speed, time_count_patch
; written by: to_decimal
decimal_digits:
		.byte	$30, $00, $39, $00, $00, $00, $00, $00, $00, $00

; called by: main_loop, level_complete
update_hud:
		jsr update_score
		jsr time_tick
		jsr show_speed
		jmp show_position

; called by: update_hud
update_score:
		lda road_rle_state
		bne l2AA7
		ldx #$f1
		ldy #$2a
		jsr print_string
		lda #$00
		sta min_digits
		lda speed
		beq l2AD5
		lda #$0a
; jumped to by: update_score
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

; called by: update_hud
show_speed:
		lda #$00
		sta min_digits
		tax 
		ldy speed
		jsr to_decimal
		dey 
		lda #$8b
		sta hud_speed_ptrs
		sta hud_sprites + $f
		sta hud_sprites + $10
; jumped to by: show_speed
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

; jumped to by: update_hud
show_position:
		lda position
		clc 
		adc #$80
		sta hud_position_ptr
		rts 

; called by: update_hud
time_tick:
		ldx time_lo
; trainer "unlimited time" turns this into a nop
; written by: trainer
time_count_patch:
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
; jumped to by: time_count_patch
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
; jumped to by: time_count_patch
l2B71:
		lda #$00
		sta min_digits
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
; jumped to by: time_count_patch
l2B93:
		sta hud_sprites + $20
		lda #$3d
		sta hud_sprites + $29
		lda #$00
		sta hud_sprites + $21
; jumped to by: time_count_patch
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

; called by: obj_start_lights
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
; jumped to by: light_sequence
l2BE9:
		lda light_colours, y
		bmi l2BFB
		ldx temp
		sta play_sprites + $2, x
		ldx #$0a
		jsr wait_frames
		iny 
		bne l2BE9
; jumped to by: light_sequence
l2BFB:
		iny 
		rts 

; three sequences, each ended by $ff
; read by: light_sequence
light_colours:
		.byte	$08, $09, $0a, $02, $02, $0a, $09, $08, $00, $ff, $09, $08, $07, $07, $07, $08
		.byte	$09, $00, $ff, $03, $0e, $0d, $05, $05, $0d, $0e, $03, $00, $ff

; called by: level_init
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

; called by: long_delay, light_sequence
; jumped to by: short_delay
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

; called by: obj_car, obj_barrier, obj_ramp, obj_slow_patch, obj_rival, obj_traffic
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
; jumped to by: test_collision
l2C63:
		lda #$04
		jsr play_sfx
; jumped to by: test_collision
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

; jumped to by: test_collision
l2C80:
		lda #$00
		rts 

; read by: test_collision
; written by: obj_car, obj_char_obstacle, obj_barrier, obj_ramp, obj_slow_patch, obj_rival, obj_traffic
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
; jumped to by: event_spawn_car_4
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
; jumped to by: event_spawn_car_3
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
; jumped to by: event_spawn_obstacle_5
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
; jumped to by: event_spawn_obstacle_6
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
; jumped to by: event_spawn_obstacle_7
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
; jumped to by: event_spawn_obstacle_8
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
; jumped to by: event_spawn_obstacle_9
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
; jumped to by: event_spawn_obstacle_10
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
; jumped to by: event_spawn_car_1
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
; jumped to by: event_spawn_car_11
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
; jumped to by: event_spawn_car_2
l2D4D:
		ora #$80
		tax 
		lda #$02
		jmp create_object

; called by: game_init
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

; called by: create_rivals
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

; called by: level_init
create_backdrop:
		ldx backdrop_slot
		beq l2E4E
		lda #$00
		sta obj_type, x
; jumped to by: create_backdrop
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

; called by: obj_hazard, obj_slow_patch, player_move, light_sequence, test_collision
play_sfx:
		jsr music_sfx
		ldx obj_index
		rts 

; read by: irq_playfield
play_bg_colours:
		.byte	$03, $01, $00
; read by: irq_hud
hud_bg_colours:
		.byte	$00, $0e, $01
; read by: set_object_row, compute_bands
perspective_table:
		.byte	$12, $11, $10, $0f, $0d, $0c, $0b, $0a, $09, $09, $09, $08, $08, $07, $07, $07
		.byte	$06, $06, $06, $06, $06, $05, $05, $05, $05, $05, $04, $04, $04, $04, $04, $03
		.byte	$03, $03, $03, $03, $03, $02, $02, $02, $02, $02, $02, $02, $01, $01, $01, $01
		.byte	$01, $01, $00, $00, $00, $00, $00, $00
; read by: set_object_x
width_table:
		.byte	$1e, $1e, $1e, $1e, $1e, $1e, $1b, $1b, $1b, $1b, $19, $13, $0f, $0c, $0a, $08
		.byte	$07, $05, $03, $00

; read by: update_object_frame
lane_table_ptrs:
		.addr	lane_table_0, lane_table_0, lane_table_0, lane_table_1, lane_table_2, lane_table_2, lane_table_2, lane_table_2

; read by: update_object_frame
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
; read by: animate_bands, compute_bands
; written by: animate_bands
band_positions:
		.byte	$23, $1e, $19, $14, $0f, $0a, $05, $fe
; raster lines, ended by $fe
; read by: irq_band
; written by: compute_bands
band_lines:
		.byte	$aa, $b2, $ba, $c2, $ca, $da, $f2, $fe

; object type handlers, indexed by the type in obj_handler ($32b9)
; read by: run_object_handlers
obj_handler_table:
		.addr	obj_none, obj_none_2, obj_car, obj_car, obj_car, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_char_obstacle, obj_car, obj_car, obj_car, obj_slow_patch, obj_hazard
		.addr	obj_checkpoint, obj_bonus_marker, obj_barrier, obj_ramp, obj_player, obj_rival, obj_none, obj_start_lights, obj_none, obj_traffic, obj_none
; event handlers, indexed by an event number (level script, timers)
; read by: get_event_handler
event_handler_table:
		.addr	event_none, event_spawn_car_1, event_spawn_car_2, event_spawn_car_3, event_spawn_car_4, event_spawn_obstacle_5, event_spawn_obstacle_6, event_spawn_obstacle_7, event_spawn_obstacle_8, event_spawn_obstacle_9, event_spawn_obstacle_10, event_spawn_car_11, event_spawn_car_12, event_spawn_car_13, event_spawn_slow_patch, event_spawn_hazard
		.addr	event_spawn_checkpoint, event_spawn_bonus_marker, event_spawn_barrier, event_spawn_ramp, event_spawn_player, event_spawn_rival, event_none, event_none, event_none, event_spawn_traffic, event_none
; object type -> shape data
; read by: set_object_shape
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
; read by: draw_skid_marks
screen_row_lo:
		.byte	$00, $28, $50, $78, $a0, $c8, $f0, $18, $40, $68, $90, $b8, $e0, $08, $30, $58
		.byte	$80, $a8, $d0, $f8, $20, $48, $70, $98, $c0
; read by: draw_skid_marks
screen_row_hi:
		.byte	$50, $50, $50, $50, $50, $50, $50, $51, $51, $51, $51, $51, $51, $52, $52, $52
		.byte	$52, $52, $52, $52, $53, $53, $53, $53, $53
; object slots 1..$23, one array per field
; read by: move_objects, build_sprites, draw_object, update_object_frame, find_free_object, set_object_shape, event_timer_reset, run_object_handlers, test_collision
; written by: move_objects, create_object, obj_checkpoint, obj_start_lights, create_backdrop
obj_type:
		.fill	27, $00
		.byte	$17, $16, $15, $15, $15, $15, $15, $15, $14, $00, $00, $00, $00
; read by: draw_object_shape, player_move, player_reset, steer_left, steer_right, test_collision
; written by: draw_backdrop, set_object_x, steer_left, steer_right, create_lights, event_spawn_player, event_spawn_bonus_marker, event_spawn_checkpoint, event_spawn_ramp
; modified by: steer_left, steer_right
obj_x:
		.fill	27, $00
		.byte	$1a, $10, $16, $10, $17, $1d, $2a, $24, $1d, $00, $00, $00, $00
; read by: draw_object_shape, set_object_x, draw_skid_marks
; written by: draw_backdrop, set_object_row, player_move, player_control, create_lights, event_spawn_player, event_spawn_bonus_marker, event_spawn_checkpoint, event_spawn_ramp
obj_row:
		.fill	27, $00
		.byte	$08, $09, $0f, $12, $12, $0e, $12, $10, $12, $00, $00, $00, $00
; read by: move_objects, build_sprites, update_object_frame, set_object_row, obj_checkpoint, obj_bonus_marker, obj_rival, obj_traffic, test_collision
; written by: move_objects, create_object, obj_rival, obj_traffic
obj_distance:
		.fill	27, $00
		.byte	$28, $01, $10, $07, $06, $11, $09, $0d, $02, $00, $00, $00, $00
; read by: draw_object_shape, set_player_frame
; written by: update_object_frame, player_move, player_control, steer_left, steer_right
obj_frame:
		.fill	27, $00
		.byte	$06, $00, $01, $00, $00, $01, $00, $00, $00, $00, $00, $00, $00
; $80 sprite, $04 inactive, $03 side
; read by: move_objects, build_sprites, draw_object_shape, update_object_frame, set_object_x, event_timer_reset, run_object_handlers
; written by: create_object
obj_flags:
		.fill	27, $00
		.byte	$80, $04, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
; read by: update_object_frame, set_player_frame
; written by: set_object_shape
obj_shape_lo:
		.fill	27, $00
		.byte	$b2, $83, $a7, $a7, $a7, $a7, $a7, $a7, $00, $00, $00, $00, $00
; read by: update_object_frame, set_player_frame
; written by: set_object_shape
obj_shape_hi:
		.fill	27, $00
		.byte	$8e, $8a, $89, $89, $89, $89, $89, $89, $80, $00, $00, $00, $00
; read by: draw_object_shape
; written by: update_object_frame, set_player_frame
obj_frame_lo:
		.fill	27, $00
		.byte	$cf, $85, $da, $b6, $b6, $da, $b6, $b6, $1e, $00, $00, $00, $00
; read by: draw_object_shape
; written by: update_object_frame, set_player_frame
obj_frame_hi:
		.fill	27, $00
		.byte	$8e, $8a, $89, $89, $89, $89, $89, $89, $80, $00, $00, $00, $00
; read by: set_object_x, car_follow_road, rival_wander
; written by: car_follow_road, rival_wander, event_spawn_rival, event_spawn_bonus_marker, event_spawn_checkpoint, event_spawn_ramp, event_spawn_slow_patch, event_spawn_hazard, event_spawn_barrier, event_spawn_traffic
; modified by: rival_wander
obj_lane:
		.fill	29, $00
		.byte	$0e, $09, $10, $15, $1e, $1d, $00, $00, $00, $00, $00
; read by: move_objects, run_object_handlers, obj_rival, test_collision
; written by: move_objects, obj_rival
obj_distance_hi:
		.fill	40, $00
; read by: obj_rival, obj_traffic
; written by: obj_rival, event_spawn_rival, event_spawn_traffic
obj_speed:
		.fill	29, $00
		.byte	$04, $03, $04, $03, $04, $03, $00, $00, $00, $00, $00
; read by: run_object_handlers
; written by: create_object
obj_handler:
		.fill	27, $00
		.byte	$17, $16, $15, $15, $15, $15, $15, $15, $14, $00, $00, $00, $00
; read by: draw_object_shape, update_object_frame, set_object_x, player_reset, test_collision
; written by: update_object_frame, set_player_frame
obj_width:
		.fill	27, $00
		.byte	$0c, $20, $05, $06, $06, $05, $06, $06, $06, $00, $00, $00, $00
; read by: draw_object_shape, update_object_frame
; written by: update_object_frame, set_player_frame
obj_height:
		.fill	27, $00
		.byte	$03, $08, $02, $03, $03, $02, $03, $03, $03, $00, $00, $00, $00
; read by: draw_object_shape, obj_rival, rival_wander
; written by: update_object_frame, set_player_frame, rival_wander, create_lights, event_spawn_rival, event_spawn_traffic
; modified by: rival_wander
obj_colour:
		.fill	29, $00
		.byte	$c4, $bc, $b4, $ad, $a5, $9e, $05, $00, $00, $00, $00
unused_3359:
		.byte	$00, $00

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
; read by: time_count_patch
table_346e:
		.byte	$00, $2b, $43
var_3471:		.byte	$00
; read by: level_init, load_level_graphics, start_level_script, draw_hud, level_complete, time_bonus
; written by: new_game
; modified by: level_complete
level:		.byte	$01
; read by: out_of_time
; written by: new_game
; modified by: use_credit_patch
credits:		.byte	$03
; 24 bits, low first
; read by: position_bonus, position_bonus_screen, update_score
; written by: new_game, position_bonus, use_credit_patch, position_bonus_screen, update_score
score:
		.byte	$00, $00, $00
; read by: wait_any_key_to_start
; written by: new_game
; modified by: wait_any_key_to_start
title_shown:		.byte	$01
; 4 x (event, countdown)
; read by: run_event_timers
; written by: script_event_176d, script_timer_event, run_event_timers, level_init
event_timers:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00
; read by: read_keys, time_bonus, out_of_time, position_bonus_screen, obj_player, time_tick, time_count_patch
; written by: level_init, time_bonus, time_count_patch
time_lo:		.byte	$51
; read by: time_bonus, position_bonus_screen, obj_player, time_count_patch
; written by: level_init, time_bonus, time_count_patch
time_hi:		.byte	$03
; read by: position_bonus, checkpoint_screen, show_position
; written by: run_object_handlers, draw_hud
position:		.byte	$07
; 0-$aa, high gear from $64
; read by: road_advance, obj_barrier, obj_ramp, slow_down, check_level_end, set_player_frame, player_control, gear_delay, update_score, show_speed, test_collision
; written by: level_init, obj_ramp, slow_down, player_control, gear_delay
; modified by: player_control
speed:		.byte	$00
; read by: draw_backdrop, copy_playfield, copy_colours, draw_object_shape, fill_colour_buffer, steer_right, draw_skid_marks
; written by: game_init, steer_left, steer_right
; modified by: steer_left, steer_right
scroll_x:		.byte	$10
var_3485:		.byte	$00
; written by: next_script_record
var_3486:		.byte	$00
; read by: road_advance
; written by: next_segment_row, start_level_script
; modified by: next_script_record
segment_state:		.byte	$01
; written by: next_script_record
; modified by: road_advance
segment_count:		.byte	$00
; read by: draw_backdrop, create_backdrop
; written by: create_backdrop
backdrop_slot:		.byte	$1c
; 1 crash, $ff jump
; read by: obj_car, obj_char_obstacle, obj_slow_patch, player_move, obj_player, player_control, obj_rival, draw_skid_marks, obj_traffic
; written by: obj_car, obj_barrier, obj_ramp, player_move, obj_rival, obj_traffic
crash_state:		.byte	$00
; read by: obj_rival, obj_traffic
; written by: read_keys
; modified by: read_keys
fire_pressed:		.byte	$00
var_348c:		.byte	$00
; read by: obj_player, toggle_gear
; written by: level_init, toggle_gear
; modified by: obj_player
gear_delay_count:		.byte	$00
; read by: time_count_patch
; written by: level_init, time_count_patch
frames:		.byte	$01
; read by: level_init, time_bonus_screen, time_count_patch
; written by: time_count_patch
seconds:		.byte	$00
; read by: time_bonus_screen, time_count_patch
; written by: level_init, time_count_patch
minutes:		.byte	$00
; read by: message_tick, bonus_message
; written by: show_message
; modified by: message_tick
message_time_left:		.byte	$00
; read by: message_tick
; written by: show_message
message_index:		.byte	$00
; modified by: player_control
accel_count:		.byte	$00
var_3494:		.byte	$00
; read by: draw_skid_marks
; written by: clear_window
; modified by: event_spawn_player
player_active:		.byte	$ff
unused_3496:
		.fill	106, $00

; ---------------------------------------------------------------- crack
; crack: copies the end picture from $b100 to $8000
; called by: end_sequence
show_end_picture:
		lda #$34
		sta cpu_port
		sei 
		ldx #$00
; jumped to by: show_end_picture
l3507:
		lda end_picture_copier, x
		sta l0200, x
		inx 
		cpx #$60
		bne l3507
		jmp l0200

; code, runs at $0200 with $01=$34
; read by: show_end_picture
end_picture_copier:
		.byte	$a2, $00, $bd, $00, $b1, $9d, $00, $80, $e8, $d0, $f7, $ee, $04, $02, $ee, $07
		.byte	$02, $ad, $04, $02, $c9, $e0, $d0, $e8, $a9, $37, $85, $01, $60

; crack: the left arrow key finishes the level
; called by: scan_keyboard
crack_level_skip:
		lda cia1_port_b
		cmp #$fd
		bne l353C
		jmp level_complete

; jumped to by: crack_level_skip
l353C:
		rts 

unused_353d:
		.fill	195, $00

; read by: trainer_next_line
trainer_text:
		.enc	"screen"
		.text	"@@SEE ENDSEQ. NOW [Y/N]UNLIMITED"
		.text	" TIME  [Y/N]UNLIM.  CREDITS [Y/N"
		.text	"]@"

unused_3642:
		.fill	190, $00

trainer:
		jsr trainer_next_line
		jsr trainer_ask_yn
		inx 
		beq l370C
		jmp end_sequence

; jumped to by: trainer
l370C:
		jsr trainer_next_line
		jsr trainer_ask_yn
		inx 
		beq l371A
		lda #$ea
		sta time_count_patch
; jumped to by: trainer
l371A:
		jsr trainer_next_line
		jsr trainer_ask_yn
		inx 
		beq l3728
		lda #$ad
		sta use_credit_patch
; jumped to by: trainer
l3728:
		jmp start

; X=$ff after Y, X=0 after N
; called by: trainer
trainer_ask_yn:
		jsr getin
		cmp #$4e
		beq l3737
		cmp #$59
		bne trainer_ask_yn
		rts 

; jumped to by: trainer_ask_yn
l3737:
		ldx #$ff
		rts 

; called by: trainer
trainer_next_line:
		lda trainer_text_ptr
		adc #$14
		sta trainer_text_ptr
		ldx #$15
; jumped to by: trainer_next_line
l3744:
; read by: trainer_next_line
; written by: trainer_next_line
trainer_text_ptr = * + 1
		lda trainer_text + $ec, x	; operand set by trainer_next_line
		sta $0408, x
		dex 
		bne l3744
		rts 

unused_374e:
		.fill	178, $00

; ---------------------------------------------------------------- print driver
; called by: game_init
print_init:
		lda #<print_normal
		sta print_vector
		lda #>print_normal
		sta print_vector + $1
		rts 

; called by: print_string
; jumped to by: checkpoint_screen, position_bonus_screen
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

; called by: print_char
print_dispatch:
		jmp (print_vector)

print_normal:
		cmp #$20
		bcc print_control
		lda cursor_x
		cmp win_width
		bcc l3831
		jsr ctl_newline
; jumped to by: print_normal
l3831:
		jmp put_char

; jumped to by: print_normal
print_control:
		jsr times_3
		sta control_x3
		lda ctl_param_count, x
		bne l3842
		jmp print_run_control

; jumped to by: print_control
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

; called by: print_control, skip_strings
times_3:
		sta temp
		asl 
		adc temp
		tax 
; jumped to by: print_collect_param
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
; jumped to by: print_control
print_run_control:
		ldx control_x3
		lda ctl_0, x
		sta jump_vector
		lda ctl_0 + $1, x
		sta jump_vector + $1
		lda params
		jmp (jump_vector)

; called by: print_normal
ctl_newline:
		ldx #$00
		ldy cursor_y
		iny 
; jumped to by: ctl_cursor, cursor_home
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
; called by: ctl_clear_window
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
; jumped to by: ctl_clear_window
l3924:
		lda #$20
		ldy win_width
		dey 
; jumped to by: ctl_clear_window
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

; jumped to by: show_message, message_tick
print_nth_string:
		jsr skip_strings
; X lo, Y hi, ended by $00
; called by: show_message, message_tick, draw_hud, show_title, title_screen, clear_window, game_finished, time_bonus_screen, print_with_prefix, update_score, ctl_substring
; jumped to by: print_window, draw_hud, time_bonus_screen, print_with_prefix, print_number
print_string:
		stx blit_src
		sty blit_src + $1
		ldy #$00
; jumped to by: print_string
l394A:
		lda (blit_src), y
		iny 
		bne l3951
		inc blit_src + $1
; jumped to by: print_string
l3951:
		ldx params_left
		bne l3959
		tax 
		beq l395F
; jumped to by: print_string
l3959:
		jsr print_char
		jmp l394A

; jumped to by: print_string
l395F:
		tya 
		clc 
		adc blit_src
		tax 
		ldy blit_src + $1
		bcc l3969
		iny 
; jumped to by: print_string
l3969:
		rts 

; called by: print_nth_string
skip_strings:
		stx blit_src
		sty blit_src + $1
; jumped to by: skip_strings
l396E:
		sec 
		sbc #$01
		bmi l399B
		pha 
		ldy #$00
; jumped to by: skip_strings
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
; jumped to by: skip_strings
l3988:
		jmp l3976

; jumped to by: skip_strings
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
; jumped to by: skip_strings
l399B:
		ldx blit_src
		ldy blit_src + $1
		rts 

; called by: ctl_repeat
; jumped to by: print_normal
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

; jumped to by: put_char
l39B3:
		cmp #$3a
		bcs l39BA
		clc 
		adc #$07
; jumped to by: put_char
l39BA:
		clc 
		adc #$36
; jumped to by: put_char
l39BD:
		sta (print_screen_ptr), y
		lda print_colour
		sta (print_colour_ptr), y
		inc cursor_x
ctl_nop_2:
		rts 

; read by: print_string
; written by: print_control
; modified by: print_collect_param
params_left:
		.byte	$00
; read by: print_collect_param
; written by: print_control
; modified by: print_collect_param
param_index:		.byte	$01
; read by: print_run_control, ctl_cursor, ctl_window, ctl_repeat, ctl_substring
; written by: print_collect_param
; modified by: ctl_repeat
params:
		.byte	$07, $05, $28, $06
; read by: print_collect_param
; written by: print_control
saved_vector_lo:		.byte	$22
; read by: print_collect_param
; written by: print_control
saved_vector_hi:		.byte	$38
; read by: print_run_control
; written by: print_control
control_x3:		.byte	$03

; read by: print_dispatch, print_control
; written by: print_init, print_control, print_collect_param
print_vector:
		.addr	print_normal

; read by: print_char, put_char
; written by: print_char
print_char_code:
		.byte	$20
; read by: ctl_clear_window, put_char
; written by: ctl_window
win_x:		.byte	$00
; read by: ctl_newline
; written by: ctl_window
win_y:		.byte	$00
; read by: print_normal, ctl_clear_window
; written by: ctl_window
win_width:		.byte	$28
; read by: ctl_clear_window
; written by: ctl_window
win_height:		.byte	$06
; read by: put_char
; written by: ctl_colour
print_colour:		.byte	$07
; read by: print_normal, put_char
; written by: ctl_newline, ctl_column
; modified by: ctl_left, put_char
cursor_x:		.byte	$1c
; read by: ctl_newline
; written by: ctl_newline
cursor_y:		.byte	$05

; control codes: handler, parameter count
; read by: print_run_control
ctl_0:
		.addr	ctl_nop

; read by: print_control, skip_strings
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
; called by: irq_hud
scan_keyboard:
		ldx #$00
		ldy #$00
		lda #$fe
		sta column_mask
; jumped to by: scan_keyboard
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
; jumped to by: scan_keyboard
l3A20:
		lda column_mask
		sta cia1_port_a
		jsr crack_level_skip
		sec 
		rol column_mask
; jumped to by: scan_keyboard
l3A2D:
		jmp l3A36

; jumped to by: scan_keyboard
l3A30:
		jsr read_joystick
		lda joy_state
; jumped to by: scan_keyboard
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
; jumped to by: scan_keyboard
l3A4E:
		ror changed_keys
		bcc l3A68
		lda new_state
		ror 
		bcs l3A60
		jsr key_pressed
		lda #$ff
		bne l3A65

; jumped to by: scan_keyboard
l3A60:
		jsr key_released
		lda #$00
; jumped to by: scan_keyboard
l3A65:
		sta key_down, x
; jumped to by: scan_keyboard
l3A68:
		inx 
		ror new_state
		dey 
		bne l3A4E
		pla 
		tay 
		bpl l3A78
; jumped to by: scan_keyboard
l3A73:
		txa 
		clc 
		adc #$08
		tax 
; jumped to by: scan_keyboard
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
; jumped to by: scan_keyboard, key_pressed
l3A97:
		rts 

; called by: scan_keyboard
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
; jumped to by: key_pressed
l3AB1:
		sty key_write
		dec key_free
		stx repeat_key
		lda repeat_delay
		sta repeat_count
; jumped to by: key_pressed
l3AC0:
		pla 
		tay 
		rts 

; called by: scan_keyboard
key_released:
		cpx repeat_key
		bne l3ACD
		lda #$ff
		sta repeat_key
; jumped to by: key_released, get_key
l3ACD:
		rts 

; called by: read_keys, out_of_time, wait_key, flush_keys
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
; jumped to by: get_key
l3AE6:
		stx key_read
		inc key_free
		ldx saved_x
		cmp #$00
		rts 

; called by: wait_any_key_to_start, game_over
; jumped to by: show_title
wait_key:
		jsr get_key
		beq wait_key
		rts 

; called by: restart_level, game_init
flush_keys:
		pha 
		lda #$ff
		sta repeat_key
; jumped to by: flush_keys
l3AFE:
		jsr get_key
		bne l3AFE
		pla 
		rts 

; called by: game_init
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

; called by: scan_keyboard
read_joystick:
		txa 
		pha 
		tya 
		pha 
		lda #$ff
		sta joy_state
		ldx #$04
; jumped to by: read_joystick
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
; jumped to by: read_joystick
l3B46:
		txa 
		and #$03
		bne l3B4F
		txa 
		ora #$03
		tax 
; jumped to by: read_joystick
l3B4F:
		stx joy_state
		pla 
		tay 
		pla 
		tax 
		rts 

; read by: key_pressed
key_ascii_table:
		.enc	"none"
		.text	$7f, $0d, $00, $0b, $07, $08, $09, $00, "3WA4ZSE", $00, "5RD6CFTX7YG8BHUV"
		.text	"9IJ0MKON+PL-", $00, ":@", $00, "$*", $00, $00, $00, $00, $00, $00, "1", $1b, $00, "2 ", $06, "Q", $1b
		.text	$03, $04, $01, $02, $05, $00, $00, $00

; read by: scan_keyboard
; written by: scan_keyboard
; modified by: scan_keyboard
column_mask:
		.byte	$ff
; read by: scan_keyboard
; written by: scan_keyboard
; modified by: scan_keyboard
new_state:		.byte	$00
; written by: scan_keyboard
; modified by: scan_keyboard
changed_keys:		.byte	$ff
; read by: scan_keyboard
; written by: scan_keyboard
kb_state:
		.byte	$ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
; read by: scan_keyboard, key_released
; written by: key_pressed, key_released, flush_keys, keyboard_init
repeat_key:		.byte	$ff
; written by: scan_keyboard, key_pressed
; modified by: scan_keyboard
repeat_count:		.byte	$00
; read by: key_pressed
; written by: keyboard_init
repeat_delay:		.byte	$14
; read by: scan_keyboard
; written by: keyboard_init
repeat_rate:		.byte	$05
; read by: get_key
; written by: key_pressed
key_buffer:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00
; read by: key_pressed
; written by: key_pressed
key_write:		.byte	$00
; read by: get_key
; written by: get_key
key_read:		.byte	$00
; read by: key_pressed, get_key
; written by: keyboard_init
; modified by: key_pressed, get_key
key_free:		.byte	$08
; read by: get_key
; written by: get_key
saved_x:		.byte	$00
; read by: player_handler, scan_keyboard, read_joystick
; written by: read_joystick
; modified by: read_joystick
joy_state:		.byte	$ff

; read by: read_joystick
; written by: game_init
joy_keys:
		.text	"27/,5"

unused_3bc1:
		.byte	$00
; read by: scan_keyboard, read_joystick
; written by: scan_keyboard
key_down:
		.fill	72, $00
		.byte	$60
; read by: ctl_newline
text_row_lo:
		.byte	$00, $28, $50, $78, $a0, $c8, $f0, $18, $40, $68, $90, $b8, $e0, $08, $30, $58
		.byte	$80, $a8, $d0, $f8, $20, $48, $70, $98, $c0
; read by: ctl_newline
text_row_hi:
		.byte	$50, $50, $50, $50, $50, $50, $50, $51, $51, $51, $51, $51, $51, $52, $52, $52
		.byte	$52, $52, $52, $52, $53, $53, $53, $53, $53
unused_3c3d:
		.fill	195, $00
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
unused_3d78:
		.fill	136, $00

level1_chars:
		.binary	"level1_chars.bin"

unused_3e70:
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff

level2_chars:
		.binary	"level2_chars.bin"

unused_3f70:
		.byte	$7d, $df, $7d, $df, $7d, $df, $7d, $aa, $f7, $7d, $f7, $7d, $f7, $7d, $f7, $aa
		.byte	$ff, $ff, $ff, $ff, $aa, $ff, $77, $77, $77, $77, $ff, $ff, $77, $ff, $77, $aa
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $fe, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $01
		.byte	$00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff
		.byte	$ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00, $ff, $00

charset_play:
		.binary	"charset_play.bin"
level_chars = $4780

charset_hud:
		.binary	"charset_hud.bin"

; written by: restore_status_line, clear_screens, load_sprite_block, show_gear, debug_put_char
screen_0:
		.binary	"screen_0.bin"
screen_0_play = $50f0

; written by: clear_screens, load_sprite_block
screen_1:
		.binary	"screen_1.bin"

sprites:
		.binary	"sprites.bin"
; end sequence: bitmap
end_bitmap = $6000

; also the end bitmap source after show_end_picture
shapes:
		.binary	"shapes.bin"

; read by: start_level_script
level_data:
		.binary	"level_data.bin"
end_screen_src = $9f40
end_colour_src = $a328

end_picture:
		.binary	"end_picture.bin"
; jumped to by: dead_reset
lC900 = $c900
; I/O register names as single-address labels (from Deflower's c64_io.flo), so that
; cisco.flo can declare the RAM under the I/O area as data.
; written by: load_sprite_block
vic_sprite_coords = $d000
; written by: load_sprite_block
vic_sprite_x_high_bits = $d010
; read by: set_raster, end_sequence, screen_on, screen_off
; written by: video_init, dead_reset, set_raster, end_sequence, screen_on, screen_off
vic_control_1 = $d011
; read by: copy_colours, obj_hazard, obj_slow_patch, end_wait, obj_rival, rival_wander, wait_frames, event_spawn_rival, event_spawn_hazard
; written by: set_raster
vic_raster = $d012
; written by: load_sprite_block, end_sequence
vic_sprite_enable = $d015
; written by: video_init, dead_reset, end_sequence
vic_control_2 = $d016
; written by: load_sprite_block
vic_sprite_double_height = $d017
; written by: video_init, dead_reset, irq_hud, irq_playfield, end_sequence
vic_memory_setup = $d018
; written by: video_init, irq, end_sequence
vic_irq_status = $d019
; written by: video_init, dead_reset, end_sequence
vic_irq_enable = $d01a
; written by: load_sprite_block
vic_sprite_multicolor = $d01c
; written by: load_sprite_block
vic_sprite_double_width = $d01d
; written by: irq_hud, end_sequence
; modified by: find_free_object, dead_flash_loop
border_color = $d020
; written by: irq_hud, irq_playfield, irq_band, end_sequence
background_color = $d021
; written by: irq_hud, irq_playfield
background_color_1 = $d022
; written by: irq_hud, irq_playfield
background_color_2 = $d023
; written by: load_sprite_block
sprite_multicolor_1 = $d025
; written by: load_sprite_block
sprite_multicolor_2 = $d026
; written by: load_sprite_block
vic_sprite_colors = $d027
; written by: music_voices, music_sfx_voice
voice1_frequency = $d400
; written by: music_voices
voice1_pulse_width = $d402
; written by: music_play, music_voices, music_tune_2, tune_init
voice1_control = $d404
; written by: music_voices, music_tune_2
voice1_attack_decay = $d405
; written by: music_voices, music_tune_2
voice1_sustain_release = $d406
; written by: music_play, tune_init
voice2_control = $d40b
; written by: music_sfx_voice
voice3_pulse_width = $d410
; written by: sfx_start, tune_init
voice3_control = $d412
; written by: tune_init
filter_control = $d417
; written by: tune_init
sid_vol_filter = $d418
; written by: copy_colours, restore_status_line, clear_screens, show_gear, debug_put_char
color_ram = $d800
; read by: scan_keyboard, read_joystick
; written by: scan_keyboard
cia1_port_a = $dc00
; read by: crack_level_skip, scan_keyboard, read_joystick
cia1_port_b = $dc01
; written by: video_init, dead_reset, end_sequence
cia1_irq_control = $dc0d
; read by: video_init, dead_reset, end_sequence
; written by: video_init, dead_reset, end_sequence
cia2_port_a = $dd00
; read by: video_init, dead_reset, end_sequence
; written by: video_init, dead_reset, end_sequence
cia2_direction_a = $dd02

; 64 wide, 19 rows
; read by: copy_colours
; written by: fill_colour_buffer, colour_row
colour_buffer:
		.fill	1280, $00

; ---------------------------------------------------------------- music
; called by: game_init, level_init, end_sequence, obj_start_lights
; jumped to by: read_keys
music_init:
		jmp tune_init

; called by: game_init, end_sequence
; jumped to by: read_keys, music_voices
music_stop:
		jmp tune_stop

; called by: play_sfx
; jumped to by: read_keys
music_sfx:
		jmp sfx_start

; called by: irq_hud, end_wait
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

; jumped to by: music_voices
lE520:
		jmp music_tune_2

; jumped to by: music_voices
lE523:
		jmp music_sfx_voice

; jumped to by: music_play
lE526:
		ldx #$02
; jumped to by: music_voices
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
; jumped to by: music_play
lE548:
		ldx #$02
		lda current_tune
		cmp #$02
		bne lE556
		jsr music_voices
		ldx #$01
; jumped to by: music_voices
lE556:
		lda music_vars + $3, x
		sta music_vars + $6
		dec music_vars + $29
		bmi lE564
		jmp lE6A7

; jumped to by: music_voices
lE564:
		lda music_vars + $2a
		sta music_vars + $29
; jumped to by: music_voices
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

; jumped to by: music_voices
lE583:
		jmp lE6A7

; jumped to by: music_voices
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
; jumped to by: music_voices
lE59F:
		ldy music_vars + $23, x
		lda (music_ptr_1), y
		cmp #$ff
		bne lE5B3
		lda #$00
		sta music_vars + $26, x
		sta music_vars + $23, x
		jmp lE59F

; jumped to by: music_voices
lE5B3:
		cmp #$fe
		bne lE5BA
		jmp music_stop

; jumped to by: music_voices
lE5BA:
		bpl lE5C7
		and #$7f
		sta music_vars + $4d, x
		inc music_vars + $23, x
		iny 
		lda (music_ptr_1), y
; jumped to by: music_voices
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

; jumped to by: music_voices
lE5F4:
		lda music_vars + $6f, x
		and #$1f
		sta music_vars + $47, x
; jumped to by: music_voices
lE5FC:
		inc music_vars + $26, x
; jumped to by: music_voices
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
; jumped to by: music_voices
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
; jumped to by: music_voices
lE68E:
		jmp lE8DF

; jumped to by: music_voices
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
; jumped to by: music_voices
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

; jumped to by: music_voices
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
; jumped to by: music_voices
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

; jumped to by: music_voices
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

; jumped to by: music_voices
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

; jumped to by: music_voices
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

; jumped to by: music_voices
lE784:
		lda #$6f
		ldy music_vars + $6
		sta voice1_frequency, y
		sta voice1_frequency + $1, y
		lda #$81
		sta voice1_control, y
		jmp lE903

; jumped to by: music_voices
lE797:
		lda music_vars + $6e
		and #$02
		bne lE7A1
		jmp lE82E

; jumped to by: music_voices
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

; jumped to by: music_voices
lE7B6:
		lda music_vars + $4a, x
; jumped to by: music_voices
lE7B9:
		asl 
		tay 
		lda freq_table, y
		sta music_vars + $41, x
		lda freq_table + $1, y
		sta music_vars + $44, x
		jmp lE82E

; jumped to by: music_voices
lE7CA:
		lda music_vars + $6e
		and #$40
		beq lE7DD
		lda music_vars + $63, x
		cmp #$10
		bcc lE7DD
		lda #$60
		sta music_vars + $72
; jumped to by: music_voices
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

; jumped to by: music_voices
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

; jumped to by: music_voices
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
; jumped to by: music_voices
lE84A:
		clc 
		lda music_vars + $41, x
		adc music_vars + $73
		sta music_vars + $41, x
		lda music_vars + $44, x
		adc #$00
		sta music_vars + $44, x
		jmp lE871

; jumped to by: music_voices
lE85F:
		sec 
		lda music_vars + $41, x
		sbc music_vars + $73
		sta music_vars + $41, x
		lda music_vars + $44, x
		sbc #$00
		sta music_vars + $44, x
; jumped to by: music_voices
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
; jumped to by: music_voices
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

; jumped to by: music_voices
lE8C4:
		lda music_vars + $6e
		and #$20
		beq lE8DF
		lda music_vars + $63, x
		beq lE8DF
		cmp #$07
		bcc lE8D7
		lda #$41
; jumped to by: music_voices
lE8D7 = * + 1
		bit $11a9
		sta music_vars + $54, x
		jmp lE8DF

; jumped to by: music_voices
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
; jumped to by: music_voices
lE903:
		inc music_vars + $60, x
		inc music_vars + $66, x
		inc music_vars + $63, x
		dex 
		bmi lE912
		jmp lE56A

; jumped to by: music_voices
lE912:
		rts 

; unreachable
dead_jmp:
		jmp music_sfx_voice

; jumped to by: music_voices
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

; jumped to by: music_voices, dead_jmp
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

; read by: music_play, music_voices, music_tune_2, music_sfx_voice, tune_init
; written by: music_voices, music_tune_2, music_sfx_voice, sfx_start, tune_init, tune_stop
; modified by: music_voices, music_tune_2
music_vars:
		.byte	$40, $00, $00, $00, $07, $0e, $00, $04, $00, $04, $00, $03, $00, $03, $00, $0c
		.byte	$09, $05, $00, $00, $0c, $00, $0c, $0c, $08, $05, $00, $0c, $09, $04, $00, $0c
		.byte	$00, $00, $00, $02, $02, $01, $00, $00, $03, $01, $02, $02, $02, $02, $02, $0c
		.byte	$0c, $0c, $e6, $e6, $12, $00, $00, $01, $ff, $ff, $ff, $31, $02, $cc, $ed, $ef
		.byte	$ed, $04, $82, $00, $1f, $0f, $00, $09, $04, $00, $2e, $2e, $00, $08, $08, $00
		.byte	$0c, $0c, $20, $41, $41, $41, $00, $c9, $40, $00, $08, $02, $00, $00, $00, $00
		.byte	$3e, $3e, $3e, $04, $04, $42, $3e, $01, $3e, $06, $06, $06, $06, $06, $0a, $00
		.byte	$00, $80, $c9, $03, $00, $00, $00, $01, $01, $00, $00, $00, $0f, $01
; read by: music_voices, music_tune_2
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
; read by: tune_init
tune_table:
		.byte	$31, $02, $cc, $ed, $ef, $ed, $95, $b9, $f5, $f0, $f0, $f0, $96, $e4, $5e, $ef
		.byte	$ef, $f0, $f8, $f8, $f8, $f0, $f0, $f0

; read by: sfx_start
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
; read by: music_voices
pattern_lo:
		.byte	$86, $8c, $a2, $bf, $dc, $fd, $19, $75, $ec, $02, $3a, $5b, $71, $ab, $1a, $42
		.byte	$6a, $6e, $4b, $1d, $8e, $c3, $ca, $d7, $5e, $98, $bc
; read by: music_voices
pattern_hi:
		.byte	$ec, $ec, $ec, $ec, $ec, $ec, $ed, $ed, $ed, $ee, $ee, $ee, $ee, $ee, $ef, $ef
		.byte	$ef, $ef, $ed, $ee, $ee, $ef, $ef, $ef, $f0, $f0, $f0
; read by: music_voices
pattern_data:
		.byte	$fa, $fa, $0d, $26, $26, $f0, $f0, $f1, $f1, $f1, $80, $00, $20, $00, $20, $ff
		.byte	$89, $24, $08, $26, $02, $24, $02, $80, $00, $02, $89, $29, $02, $80, $00, $02
		.byte	$89, $24, $02, $26, $0c, $ff, $80, $00, $04, $89, $29, $02, $80, $00, $02, $89
		.byte	$2b, $02, $29, $02, $80, $00, $02, $89, $21, $02, $80, $00, $02, $89, $29, $02
		.byte	$2b, $0c, $ff, $80, $00, $04, $89, $24, $02, $80, $00, $02, $89, $26, $02, $24
		.byte	$02, $80, $00, $02, $89, $29, $02, $80, $00, $02, $89, $24, $02, $26, $0c, $ff
		.byte	$89, $21, $02, $2b, $02, $29, $02, $2b, $02, $29, $02, $28, $02, $29, $02, $28
		.byte	$02, $26, $02, $28, $02, $26, $02, $24, $02, $26, $04, $24, $02, $80, $00, $02
		.byte	$ff, $89, $1a, $02, $80, $00, $02, $89, $1a, $04, $26, $04, $1a, $02, $24, $02
		.byte	$80, $00, $02, $89, $24, $02, $1a, $04, $26, $04, $1a, $04, $ff, $89, $1f, $02
		.byte	$80, $00, $02, $89, $1f, $04, $26, $04, $1f, $02, $1f, $04, $26, $02, $1f, $04
		.byte	$28, $04, $28, $04, $ff, $88, $01, $02, $03, $04, $01, $02, $03, $04, $01, $02
		.byte	$03, $04, $01, $02, $03, $04, $05, $06, $05, $06, $05, $06, $05, $06, $ff, $81
		.byte	$32, $02, $83, $32, $02, $32, $02, $32, $02, $83, $32, $02, $32, $02, $32, $02
		.byte	$81, $32, $02, $83, $32, $02, $81, $32, $02, $81, $32, $02, $83, $32, $02, $32
		.byte	$02, $83, $32, $02, $32, $02, $32, $02, $ff, $81, $32, $02, $83, $32, $02, $32
		.byte	$02, $32, $02, $82, $30, $02, $83, $32, $02, $32, $02, $81, $32, $02, $83, $32
		.byte	$02, $81, $32, $02, $32, $02, $83, $32, $02, $82, $30, $02, $83, $32, $02, $32
		.byte	$02, $32, $02, $81, $32, $02, $83, $32, $02, $32, $02, $32, $02, $82, $30, $02
		.byte	$83, $32, $02, $81, $32, $02, $82, $30, $02, $81, $32, $02, $82, $30, $02, $81
		.byte	$32, $02, $83, $32, $02, $82, $30, $02, $83, $32, $02, $32, $02, $32, $02, $ff
		.byte	$80, $00, $00, $12, $12, $12, $12
		.fill	24, $07
		.byte	$ff, $84, $24, $08, $26, $02, $24, $02, $80, $00, $02, $84, $29, $02, $80, $00
		.byte	$02, $84, $24, $02, $26, $0c, $ff, $80, $00, $04, $84, $29, $02, $80, $00, $02
		.byte	$84, $2b, $02, $29, $02, $80, $00, $02, $84, $21, $02, $00, $02, $29, $02, $2b
		.byte	$0c, $ff, $80, $00, $04, $84, $24, $02, $80, $00, $02, $84, $26, $02, $24, $02
		.byte	$80, $00, $02, $84, $29, $02, $80, $00, $02, $84, $24, $02, $26, $0c, $ff, $84
		.byte	$21, $02, $2b, $02, $29, $02, $2b, $02, $29, $02, $28, $02, $29, $02, $28, $02
		.byte	$26, $02, $28, $02, $26, $02, $24, $02, $26, $04, $24, $02, $80, $00, $02, $ff
		.byte	$84, $2b, $08, $21, $02, $2b, $02, $80, $00, $02, $84, $30, $02, $80, $00, $02
		.byte	$84, $2b, $02, $21, $0c, $ff, $80, $00, $04, $84, $21, $02, $80, $00, $02, $84
		.byte	$23, $02, $21, $02, $80, $00, $02, $84, $32, $02, $80, $00, $02, $84, $21, $02
		.byte	$23, $0c, $ff, $80, $00, $04, $84, $2b, $02, $80, $00, $02, $84, $21, $02, $2b
		.byte	$02, $80, $00, $02, $84, $30, $02, $80, $00, $02, $84, $2b, $02, $21, $0c, $ff
		.byte	$84, $1a, $08, $18, $06, $1a, $02, $80, $00, $02, $84, $1a, $02, $18, $04, $1a
		.byte	$04, $09, $04, $13, $08, $11, $06, $13, $02, $80, $00, $02, $84, $13, $02, $11
		.byte	$04, $13, $04, $18, $04, $1a, $08, $18, $06, $1a, $02, $80, $00, $02, $84, $1a
		.byte	$02, $18, $04, $1a, $04, $09, $04, $13, $02, $1f, $02, $1d, $02, $1f, $02, $13
		.byte	$02, $1c, $02, $1d, $02, $1c, $02, $13, $02, $1c, $02, $13, $02, $18, $02, $13
		.byte	$04, $18, $02, $80, $00, $02, $ff, $88, $08, $09, $13, $0a, $0b, $0c, $14, $94
		.byte	$0a, $88, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $ff, $89
		.byte	$0e, $02, $0e, $02, $80, $00, $02, $89, $0e, $02, $0e, $02, $0e, $02, $80, $00
		.byte	$02, $89, $0e, $02, $0e, $02, $0e, $02, $80, $00, $02, $89, $0e, $02, $11, $02
		.byte	$11, $02, $13, $02, $13, $02, $ff, $89, $09, $02, $09, $02, $80, $00, $02, $89
		.byte	$09, $02, $09, $02, $09, $02, $80, $00, $02, $89, $09, $02, $13, $02, $13, $02
		.byte	$80, $00, $02, $89, $13, $02, $13, $02, $13, $02, $13, $02, $13, $02, $ff, $89
		.byte	$09, $02, $ff, $89, $0e, $02, $0e, $02, $80, $00, $02, $89, $1a, $02, $0e, $02
		.byte	$0e, $02, $80, $00, $02, $89, $1a, $02, $0e, $02, $0e, $02, $80, $00, $02, $89
		.byte	$1a, $02, $11, $02, $1d, $02, $13, $02, $1f, $02, $ff, $90
		.fill	16, $0e
		.byte	$0f, $0f, $0f
		.fill	16, $10
		.byte	$11, $11, $11, $11, $11, $11, $11, $11, $ff, $81, $32, $02, $80, $00, $08, $ff
		.byte	$81, $32, $02, $80, $00, $02, $83, $32, $02, $80, $00, $02, $ff, $82, $30, $02
		.byte	$80, $00, $02, $83, $32, $02, $80, $00, $02, $ff, $80, $15, $15, $15, $15, $15
		.byte	$15, $15, $15
		.fill	17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16
		.byte	$17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $16, $17, $ff
		.byte	$89, $1f, $08, $1c, $04, $18, $0c, $1c, $0c, $1f, $0c, $24, $18, $28, $08, $26
		.byte	$04, $24, $0c, $1c, $0c, $1e, $0c, $1f, $18, $1f, $08, $1f, $04, $28, $14, $26
		.byte	$04, $24, $0c, $17, $18, $15, $08, $17, $04, $24, $0c, $24, $0c, $1d, $0c, $1c
		.byte	$0c, $18, $18, $80, $00, $04, $ff, $88, $18, $ff, $84, $13, $0c, $18, $24, $09
		.byte	$24, $18, $18, $1a, $0c, $13, $24, $18, $18, $1a, $04, $1c, $04, $1e, $04, $1f
		.byte	$24, $18, $18, $13, $0c, $18, $24, $80, $00, $04, $ff, $88, $19, $ff, $8e, $1f
		.byte	$08, $1c, $04, $18, $0c, $18, $0c, $1a, $0c, $15, $18, $24, $08, $1f, $04, $24
		.byte	$0c, $18, $0c, $1a, $0c, $24, $0c, $17, $0c, $1f, $08, $1d, $04, $24, $14, $17
		.byte	$04, $1f, $0c, $1f, $18, $1f, $08, $1e, $04, $18, $0c, $18, $0c, $1f, $0c, $18
		.byte	$0c, $0c, $18, $80, $00, $04, $ff, $88, $1a, $ff, $88, $ff, $81, $28, $41, $00
		.byte	$0d, $10, $40, $f0, $80, $30, $80, $15, $80, $20, $80, $10, $80, $20, $85, $81
		.byte	$30, $11, $00, $02, $40, $c0, $03, $80, $30, $80, $15, $80, $20, $80, $10, $80
		.byte	$20, $80, $20, $80, $10, $80, $20, $85, $81, $20, $41, $cc, $05, $41, $65, $03
		.byte	$41, $dd, $03, $40, $18, $01, $40, $00, $00, $00, $85, $00, $85
; read by: music_voices
instruments:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $11, $07, $97, $06, $00, $00, $00, $80
		.byte	$11, $09, $f7, $08, $00, $00, $00, $80, $11, $0c, $c8, $08, $00, $00, $00, $80
		.byte	$41, $09, $09, $02, $00, $40, $00, $03, $41, $0d, $0d, $01, $00, $c4, $10, $06
		.byte	$15, $0a, $00, $08, $00, $00, $00, $00, $43, $29, $80, $01, $00, $30, $00, $02
		.byte	$41, $2c, $99, $00, $00, $60, $26, $26, $41, $09, $09, $08, $00, $c9, $03, $0a
		.byte	$41, $01, $d9, $00, $00, $f0, $20, $46, $41, $01, $ce, $01, $00, $28, $10, $06
		.byte	$41, $09, $08, $06, $00, $ff, $00, $0a, $41, $09, $08, $06, $00, $ff, $01, $0a
		.byte	$41, $0a, $0a, $02, $00, $40, $00, $03
; read by: music_voices
music_tables:
		.byte	$00, $00, $00, $00, $00, $00, $00, $00
		.fill	18, $01
		.byte	$04, $01, $01, $01, $04, $04, $00, $00, $00, $00, $03, $00, $00, $00
		.fill	24, $01
		.byte	$00, $00, $00, $00
		.fill	28, $0f
		.byte	$00, $00, $00, $00
		.fill	28, $01

; jumped to by: music_sfx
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
; jumped to by: sfx_start
lF252:
		rts 

; read by: music_voices, sfx_start
; written by: tune_init
current_tune:
		.byte	$00

; jumped to by: music_init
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
; jumped to by: tune_init
lF272:
		lda tune_table, x
		sta music_vars + $3b, y
		inx 
		iny 
		cpy #$06
		bne lF272
		ldx #$02
		lda #$00
; jumped to by: tune_init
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

; written by: tune_init, tune_stop
music_state:
		.byte	$02

; jumped to by: music_stop
tune_stop:
		lda #$00
		sta music_vars
		sta music_state
		rts 

unused_f2be:
		.byte	$55, $55, $55, $55, $55, $55, $15, $00, $41, $51, $56, $54, $55, $55, $40, $00
		.byte	$40, $41, $6c, $ac, $6c, $ac, $a0, $20, $ac, $ac, $64, $64, $64, $64, $64, $64
		.byte	$64, $64, $48, $08, $88, $08, $88, $88, $48, $4b, $5a, $59, $69, $54, $55, $50
		.byte	$50, $ff, $5a, $6a, $5a, $0a, $aa, $02, $0f, $ff, $1a, $1e, $1a, $1e, $1b, $1c
		.byte	$a8, $aa, $68, $e2, $62, $ca, $2a, $ab, $03, $50, $59, $66, $67, $9b, $9f, $6f
		.byte	$7f, $ff, $55, $55, $55, $55, $54, $54, $54, $40, $41, $01, $05, $05, $05, $05
		.byte	$15, $15, $54, $55, $55, $55, $55, $55, $51, $41, $00, $00, $50, $40, $42, $42
		.byte	$0e, $0a, $00, $00, $68, $58, $00, $21, $52, $63, $55, $55, $55, $55, $55, $b5
		.byte	$b9, $bd, $4b, $09, $08, $08, $08, $48, $49, $48, $55, $0b, $20, $2a, $0a, $0a
		.byte	$0a, $ea, $55, $95, $0e, $f0, $ff, $ff, $f7, $f7, $55, $55, $95, $07, $f7, $f7
		.byte	$f7, $f7, $01, $81, $a0, $a8, $e8, $e8, $28, $28, $15, $05, $44, $10, $08, $00
		.byte	$0c, $20, $55, $55, $15, $15, $2f, $17, $02, $aa, $55, $55, $55, $55, $85, $f6
		.byte	$3a, $e8, $55, $56, $5f, $7e, $fa, $ee, $ba, $ea, $6f, $fe, $e0, $00, $00, $28
		.byte	$00, $00, $5a, $c0, $30, $3c, $3c, $3f, $3f, $3f, $5b, $15, $00, $08, $0a, $02
		.byte	$02, $80, $55, $ad, $2a, $00, $00, $00, $f0, $ff, $55, $55, $ad, $2a, $00, $00
		.byte	$03, $0f, $69, $69, $54, $f1, $3f, $00, $00, $01, $65, $e5, $b9, $57, $f1, $ff
		.byte	$16, $15, $67, $57, $1b, $1b, $f3, $3f, $33, $43, $58, $68, $ac, $9c, $5c, $58
		.byte	$68, $ac, $41, $41, $41, $41, $41, $41, $41, $41, $05, $05, $05, $05, $05, $05
		.byte	$05, $05, $56, $56, $56, $56, $56, $56, $56, $5e, $15, $15, $15, $15, $04, $04
		.byte	$55, $55, $55, $55, $55, $55, $00, $00, $54, $94, $49, $49, $59, $55, $00, $00
		.byte	$00, $00, $55, $55, $96, $d7, $55, $55, $55, $d5, $50, $5a, $6a, $7e, $7f, $40
		.byte	$7c, $7f, $48, $ff, $ff, $ff, $9f, $6a, $06, $80, $6a, $aa, $aa, $aa, $aa, $64
		.byte	$f4, $74, $55, $55, $55, $55, $55, $02, $03, $03, $55, $55, $55, $55, $55, $55
		.byte	$b5, $bf, $55, $55, $55, $5a, $5a, $56, $55, $55, $55, $55, $55, $aa, $ed, $fb
		.byte	$7f, $57, $55, $55, $55, $ab, $7a, $5e, $ff, $ff, $54, $55, $55, $aa, $aa, $ea
		.byte	$aa, $aa, $54, $a9, $aa, $ea, $fa, $ff, $ff, $ff, $15, $55, $a9, $aa, $aa, $ab
		.byte	$ff, $ff, $00, $00, $55, $a5, $aa, $ff, $ff, $ff, $05, $05, $00, $00, $a0, $aa
		.byte	$fa, $ff, $60, $42, $01, $01, $01, $c0, $fc, $ff, $6b, $9f, $63, $9c, $00, $02
		.byte	$fe, $ff, $04, $b7, $b4, $d4, $d4, $94, $94, $14, $42, $40, $bf, $aa, $ff, $ef
		.byte	$8a, $00, $55, $55, $95, $55, $a5, $a0, $60, $20, $59, $59, $59, $59, $59, $09
		.byte	$09, $09, $14, $15, $15, $25, $25, $05, $0f, $3f, $00, $00, $40, $00, $0a, $aa
		.byte	$a8, $a0, $55, $56, $0a, $55, $55, $ff, $00, $00, $51, $45, $14, $a0, $aa, $fa
		.byte	$0a, $2a, $41, $40, $00, $00, $00, $aa, $aa, $aa, $49, $95, $16, $16, $2b, $00
		.byte	$ff, $ff, $15, $15, $95, $11, $00, $00, $00, $aa, $40, $40, $50, $50, $50, $50
		.byte	$20, $ec, $55, $15, $15, $01, $00, $00, $00, $00, $55, $55, $55, $55, $05, $00
		.byte	$00, $00, $52, $41, $41, $40, $41, $40, $00, $3e, $5a, $1a, $0a, $0a, $0a, $0a
		.byte	$06, $c6, $5b, $56, $da, $d8, $db, $db, $db, $db, $64, $a4, $e4, $f4, $3c, $4c
		.byte	$43, $43, $41, $41, $41, $41, $41, $41, $aa, $ae, $05, $05, $05, $05, $05, $05
		.byte	$00, $02, $50, $50, $60, $40, $ec, $9e, $e9, $9e, $54, $54, $55, $54, $54, $64
		.byte	$6a, $6a, $40, $40, $00, $0a, $0f, $1a, $69, $54, $00, $00, $00, $40, $a0, $d0
		.byte	$5a, $aa, $6a, $58, $01, $10, $10, $00, $00, $0f, $6a, $2a, $2a, $3a, $2a, $3a
		.byte	$3b, $bb, $64, $a6, $a6, $69, $e5, $a5, $da, $f7, $00, $60, $50, $50, $d0, $60
		.byte	$60, $f0, $56, $56, $55, $55, $d5, $b5, $ea, $6a, $6f, $6f, $be, $00, $00, $00
		.byte	$99, $99, $50, $65, $66, $ff, $ff, $ff, $66, $66, $55, $95, $fb, $00, $00, $00
		.byte	$b8, $b8, $6a, $55, $55, $55, $55, $e5, $ff, $03, $55, $6a, $ff, $ff, $ff, $ff
		.byte	$ff, $a7, $55, $aa, $ff, $ff, $ff, $ff, $ff, $f6, $55, $aa, $ff, $ff, $ff, $f6
		.byte	$6a, $a9, $55, $6a, $aa, $aa, $a5, $ff, $7f, $5f, $55, $aa, $aa, $aa, $55, $d7
		.byte	$dd, $5f, $56, $aa, $aa, $aa, $55, $77, $dd, $f7, $55, $55, $55, $be, $aa, $be
		.byte	$ee, $bf, $19, $ca, $f6, $fd, $56, $96, $66, $66, $00, $00, $6a, $5a, $57, $57
		.byte	$57, $5f, $14, $14, $55, $55, $aa, $aa, $aa, $ea, $04, $06, $06, $0a, $70, $73
		.byte	$e1, $e1, $55, $55, $55, $55, $01, $94, $ea, $fb, $55, $55, $55, $55, $55, $05
		.byte	$90, $f9, $55, $96, $9a, $69, $a5, $9a, $6a, $6a, $69, $a5, $55, $6b, $ae, $b6
		.byte	$7a, $da, $55, $6a, $bf, $ab, $fa, $7f, $69, $65, $55, $55, $a1, $fa, $bf, $ab
		.byte	$fb, $5e, $55, $55, $55, $95, $25, $25, $b5, $d5, $54, $55, $a5, $6a, $6a, $6b
		.byte	$aa, $a9, $00, $54, $55, $aa, $e5, $94, $50, $54, $00, $01, $a5, $aa, $fa, $2e
		.byte	$0b, $00, $61, $c8, $43, $c0, $a0, $aa, $6a, $9a, $42, $42, $c2, $02, $00, $00
		.byte	$f0, $ff, $6d, $6c, $6c, $6c, $6c, $6c, $7c, $7c, $50, $50, $51, $11, $00, $0a
		.byte	$2b, $ad, $4a, $4b, $1c, $18, $16, $56, $d0, $b4, $06, $f6, $9d, $19, $66, $65
		.byte	$00, $a2, $6f, $55, $95, $55, $55, $55, $15, $81, $01, $54, $ad, $aa, $aa, $aa
		.byte	$aa, $aa, $61, $56, $95, $a1, $fa, $fa, $fb, $fb, $56, $56, $56, $55, $59, $59
		.byte	$59, $55, $1b, $1f, $1f, $23, $20, $20, $20, $10, $6a, $f6, $ff, $ff, $3f, $03
		.byte	$00, $00, $59, $a9, $aa, $fa, $ff, $ff, $fe, $fa, $52, $52, $52, $f2, $f2, $f2
		.byte	$f2, $e2, $1a, $3a, $36, $3e, $32, $32, $32, $32
		.fill	16, $66
		.byte	$67, $67, $67, $67, $67, $67, $67, $67, $60, $ba, $ba, $ab, $ab, $6a, $f9, $6f
		.byte	$6a, $55, $b5, $bb, $bb, $af, $be, $bf, $45, $45, $0b, $8f, $cf, $cf, $cb, $8a
		.byte	$55, $55, $bf, $af, $ab, $aa, $aa, $aa, $6a, $6a, $6a, $65, $6d, $7d, $7f, $7f
		.byte	$59, $56, $55, $ab, $ab, $eb, $ff, $ff, $66, $a9, $aa, $aa, $aa, $ff, $ff, $ff
		.byte	$66, $95, $aa, $aa, $aa, $f9, $ff, $ff, $59, $99, $a9, $a9, $a9, $6d, $fe, $fe
		.byte	$56, $5b, $5f, $5d, $5d, $5d, $9d, $9d, $56, $56, $d6, $da, $da, $da, $da, $9a
		.byte	$52, $56, $56, $55, $55, $55, $55, $55, $56, $6a, $a6, $ea, $fd, $ff, $ff, $ff
		.byte	$56, $56, $56, $56, $56, $9b, $ff, $ff, $55, $56, $56, $56, $57, $55, $55, $55
		.byte	$6a, $7a, $57, $55, $55, $b5, $ab, $aa, $5a, $5a, $aa, $7a, $57, $55, $55, $b5
		.byte	$5b, $59, $6d, $65, $b5, $95, $d5, $55, $55, $56, $59, $55, $55, $51, $64, $3f
		.byte	$6a, $aa, $aa, $aa, $aa, $aa, $0a, $60, $55, $55, $55, $55, $55, $55, $55, $15
		.byte	$40, $50, $55, $55, $55, $55, $55, $55, $15, $15, $55, $55, $56, $5a, $69, $a5
		.byte	$55, $55, $5a, $a9, $97, $50, $43, $ff, $55, $a5, $a9, $69, $d8, $18, $d8, $19
		.byte	$55, $55, $14, $01, $1a, $6a, $75, $b5, $55, $46, $1a, $6a, $aa, $a6, $95, $55
		.byte	$54, $54, $85, $a9, $8a, $8a, $fa, $ac, $54, $55, $15, $15, $85, $bf, $aa, $aa
		.byte	$15, $81, $28, $2a, $aa, $c0, $fa, $fc, $59, $59, $19, $c5, $f1, $00, $0f, $ff
		.byte	$65, $65, $65, $55, $a5, $a5, $55, $55, $6f, $7f, $7f, $7f, $6f, $d3, $fc, $ff
		.byte	$00, $50, $55, $55, $55, $55, $15, $41, $15, $09, $09, $a9, $a9, $a9, $a9, $a9
		.byte	$51, $55, $55, $55, $55, $40, $48, $4c, $12, $12, $12, $52, $52, $55, $05, $00
		.byte	$66, $66, $66, $66, $66, $fa, $ea, $e2, $66, $66, $66, $67, $6c, $a0, $90, $70
		.byte	$64, $7c, $c0, $03, $0f, $3f, $03, $00
; copy of $5800-$5ff9
leftover_sprites:
		.byte	$69, $69, $a9, $fa, $ff, $ff, $ff, $3f, $55, $99, $9a, $5a, $55, $f5, $ff, $ff
		.byte	$45, $8a, $c7, $c7, $c7, $8a, $a8, $28, $56, $aa, $56, $56, $56, $aa, $ff, $ff
		.byte	$6a, $6a, $6a, $6a, $6a, $6a, $5f, $7f, $55, $55, $56, $55, $55, $55, $f9, $c9
		.byte	$6b, $a4, $5b, $6e, $78, $b0, $e3, $cf, $5a, $26, $4a, $d2, $72, $32, $1c, $0c
		.byte	$56, $56, $56, $56, $56, $57, $57, $56, $6e, $6e, $6e, $ae, $ab, $aa, $aa, $56
		.byte	$6b, $eb, $6b, $6b, $ab, $ab, $af, $af, $15, $85, $e0, $fe, $ff, $ff, $ff, $bf
		.byte	$55, $55, $55, $05, $b0, $b0, $b0, $b0, $5a, $7b, $6d, $65, $55, $01, $00, $00
		.byte	$69, $f9, $99, $9f, $e6, $56, $05, $00, $55, $95, $9a, $d6, $5f, $99, $7b, $15
		.byte	$55, $55, $55, $69, $e5, $95, $97, $e6, $55, $55, $54, $54, $a5, $95, $b5, $55
		.byte	$15, $15, $15, $15, $25, $f9, $ff, $ff, $56, $57, $5f, $ff, $57, $55, $9d, $aa
		.byte	$40, $ad, $aa, $ab, $ad, $b5, $d7, $56, $56, $5a, $69, $65, $a5, $95, $d5, $95
		.byte	$6b, $a8, $32, $ce, $fe, $ce, $36, $aa, $54, $0a, $4a, $2a, $af, $b4, $bc, $90
		.byte	$59, $56, $56, $56, $97, $57, $55, $26, $65, $65, $6a, $6a, $aa, $ba, $ad, $ad
		.byte	$55, $55, $55, $59, $5d, $69, $75, $61, $06, $a1, $a8, $aa, $0a, $02, $00, $00
		.byte	$55, $95, $26, $52, $80, $8c, $0f, $03, $54, $54, $54, $50, $06, $01, $80, $d0
		.byte	$4a, $56, $45, $45, $c5, $70, $1f, $05, $6a, $6a, $aa, $aa, $aa, $a8, $a8, $a8
		.byte	$55, $55, $55, $55, $55, $aa, $aa, $aa, $54, $55, $55, $55, $55, $aa, $aa, $aa
		.byte	$16, $01, $00, $00, $00, $00, $40, $c0, $42, $48, $42, $4b, $42, $54, $05, $00
		.byte	$10, $65, $69, $a6, $69, $1a, $c1, $fc, $01, $01, $81, $a1, $e1, $a1, $a1, $01
		.byte	$50, $50, $50, $51, $51, $51, $51, $51, $00, $00, $00, $00, $54, $55, $55, $55
		.byte	$01, $00, $00, $00, $00, $50, $55, $55, $55, $1b, $00, $00, $00, $00, $40, $55
		.byte	$67, $aa, $64, $20, $20, $20, $20, $20, $55, $a4, $00, $00, $00, $00, $00, $15
		.byte	$50, $00, $00, $00, $00, $00, $55, $55, $06, $06, $0e, $0e, $0b, $5b, $58, $58
		.byte	$4b, $7b, $7b, $7b, $fb, $fb, $f5, $75, $04, $04, $04, $04, $04, $04, $84, $c4
		.byte	$56, $56, $56, $56, $56, $56, $56, $56, $56, $56, $55, $55, $55, $55, $55, $55
		.byte	$5a, $5b, $5f, $53, $50, $54, $56, $50, $56, $d5, $ff, $ff, $3f, $00, $c0, $fd
		.byte	$60, $a0, $ab, $fe, $ff, $ff, $c3, $80, $00, $00, $00, $54, $ad, $8a, $80, $84
		.byte	$00, $00, $00, $00, $50, $a5, $ea, $03, $00, $00, $00, $00, $00, $40, $bd, $ab
		.byte	$56, $01, $00, $00, $00, $00, $00, $f4, $6a, $aa, $0a, $00, $00, $00, $00, $f0
		.byte	$55, $55, $55, $15, $00, $2f, $3f, $3f, $55, $55, $55, $55, $55, $00, $af, $af
		.byte	$5b, $be, $55, $55, $55, $00, $ea, $eb, $55, $55, $55, $55, $55, $01, $bc, $bc
		.byte	$55, $55, $55, $56, $5a, $aa, $55, $55, $60, $50, $80, $80, $80, $80, $40, $40
		.byte	$19, $19, $1a, $19, $2b, $a9, $a9, $69, $52, $51, $51, $41, $47, $db, $df, $ee
		.byte	$51, $51, $b3, $b3, $73, $f3, $f3, $f3, $00, $40, $80, $a8, $aa, $aa, $aa, $aa
		.byte	$00, $00, $00, $00, $00, $51, $56, $59, $1a, $22, $20, $80, $80, $00, $00, $a0
		.byte	$50, $59, $15, $05, $01, $01, $15, $15, $54, $51, $51, $52, $52, $46, $46, $4a
		.byte	$55, $55, $55, $54, $54, $54, $54, $54, $55, $50, $00, $00, $00, $00, $00, $00
		.byte	$40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
		.byte	$05, $00, $00, $00, $00, $00, $00, $00, $56, $00, $00, $00, $00, $00, $00, $00
		.byte	$51, $51, $00, $00, $00, $00, $00, $00, $55, $55, $05, $00, $00, $00, $00, $00
		.byte	$55, $55, $55, $15, $00, $00, $00, $00, $55, $55, $55, $55, $15, $00, $00, $00
		.byte	$65, $65, $6d, $79, $7b, $1e, $00, $00, $55, $55, $55, $55, $55, $95, $00, $00
		.byte	$55, $55, $55, $55, $55, $55, $00, $00, $58, $58, $48, $48, $08, $08, $08, $0b
		.byte	$6a, $ea, $35, $07, $c4, $c4, $c7, $37, $48, $c8, $08, $08, $38, $2c, $20, $20
		.byte	$55, $55, $55, $00, $00, $00, $00, $00, $55, $55, $55, $00, $6d, $00, $00, $00
		.byte	$54, $56, $57, $00, $00, $00, $00, $00, $05, $40, $56, $05, $00, $00, $00, $00
		.byte	$40, $98, $a5, $aa, $2a, $02, $00, $00, $48, $4c, $4a, $4f, $43, $50, $15, $00
		.byte	$00, $10, $54, $59, $96, $01, $c0, $3f, $06, $36, $16, $d4, $54, $d4, $17, $06
		.byte	$5a, $55, $55, $15, $00, $00, $40, $a4, $6f, $95, $aa, $aa, $aa, $02, $00, $00
		.byte	$6a, $ea, $ff, $ff, $ff, $ff, $ff, $f0, $5a, $5a, $5a, $af, $fa, $ff, $ff, $ff
		.byte	$69, $66, $6a, $c0, $aa, $ff, $ff, $ff, $68, $6b, $63, $ff, $55, $ff, $ff, $ff
		.byte	$55, $6a, $6a, $6a, $6a, $6a, $6a, $6a, $55, $aa, $aa, $aa, $aa, $aa, $aa, $aa
		.byte	$55, $aa, $aa, $80, $04, $15, $3f, $15, $55, $aa, $aa, $a0, $01, $05, $0f, $05
		.byte	$55, $aa, $aa, $00, $55, $55, $ff, $40, $56, $ff, $ff, $0f, $40, $50, $a0, $50
		.byte	$69, $ff, $ff, $00, $15, $55, $aa, $50, $55, $aa, $aa, $02, $f0, $ff, $55, $3f
		.byte	$59, $ff, $ff, $ff, $ff, $3f, $3f, $3f, $66, $fe, $fe, $fe, $fe, $fe, $fe, $fe
		.byte	$55, $55, $aa, $aa, $aa, $aa, $aa, $aa, $00, $00, $40, $50, $54, $55, $55, $55
		.byte	$00, $00, $00, $00, $00, $40, $55, $55, $00, $00, $00, $00, $00, $00, $00, $54
		.fill	30, $00
		.byte	$01, $55, $00, $00, $00, $00, $00, $15, $54, $40, $00, $00, $00, $05, $55, $50
		.byte	$00, $00, $00, $01, $15, $54, $00, $00, $00, $00, $04, $54, $40, $00, $00, $00
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $06, $02, $02, $01, $00, $00
		.byte	$00, $00, $18, $14, $82, $cb, $ee, $38, $01, $01, $60, $90, $83, $7f, $ff, $ff
		.byte	$ff, $ff, $00, $05, $55, $55, $50, $40, $40, $00, $00, $50, $50
		.fill	37, $00
		.byte	$01, $00, $00, $00, $00, $00, $00, $00, $56, $00, $00, $00, $00, $00, $00, $00
		.byte	$5a, $55, $01, $00, $00, $00, $00, $00, $62, $96, $aa, $2a, $00, $00, $00, $00
		.byte	$50, $55, $51, $60, $54, $05, $00, $3f, $05, $00, $50, $15, $00, $50, $15, $00
		.byte	$55, $00, $06, $55, $01, $06, $55, $5a, $55, $55, $55, $55, $55, $55, $56, $f9
		.byte	$6a, $6a, $6a, $6a, $6a, $6a, $6a, $6a, $55, $54, $54, $54, $54, $54, $54, $50
		.byte	$15, $15, $a8, $fc, $fc, $fc, $a8, $54, $05, $05, $2a, $3f, $3f, $3c, $28, $54
		.byte	$04, $14, $15, $15, $15, $55, $50, $4a, $50, $50, $02, $f3, $f3, $f3, $c2, $05
		.byte	$52, $50, $ff, $aa, $80, $8a, $ca, $4a, $4a, $50, $15, $15, $55, $55, $55, $05
		.byte	$15, $55, $55, $55, $55, $55, $55, $55, $56, $56, $56, $56, $56, $56, $56, $56
		.byte	$55, $55, $55, $55, $55, $55, $55, $6a, $55, $55, $55, $55, $55, $56, $aa, $ab
		.byte	$55, $55, $55, $55, $5a, $aa, $aa, $af, $55, $55, $55, $6a, $aa, $aa, $bf, $f5
		.byte	$55, $56, $aa, $aa, $ab, $ff, $d5, $55, $40, $a1, $aa, $af, $fd, $55, $55, $55
		.byte	$05, $55, $90, $f5, $55, $55, $55, $55, $50, $00, $00, $40, $55, $55, $55, $55
		.byte	$00, $00, $00, $00, $00, $55, $55, $55, $00, $00, $00, $00, $00, $00, $55, $55
		.byte	$00, $00, $00, $00, $00, $15, $55, $55, $00, $00, $00, $00, $15, $55, $55, $55
		.byte	$00, $00, $00, $15, $55, $55, $55, $56, $00, $00, $15, $55, $55, $56, $6a, $ab
		.byte	$05, $55, $55, $56, $6a, $aa, $ab, $bf, $55, $56, $6a, $aa, $ab, $bf, $f5, $55
		.byte	$00, $40, $40, $60, $a0, $fc, $ff, $ff, $00, $00, $00, $00, $00, $00, $00, $40
		.fill	53, $00
		.byte	$01, $05, $15, $00, $01, $05, $15, $54, $50, $40, $00, $54, $50, $40
		.fill	29, $00
		.byte	$6a, $6a, $6a, $6a, $6a, $6a, $68, $61, $52, $53, $52, $53, $50, $54, $00, $f3
		.byte	$54, $a8, $54, $a8, $a0, $03, $0c, $a2, $54, $aa, $55, $aa, $2a, $00, $00, $a2
		.byte	$05, $0a, $55, $aa, $a8, $00, $00, $a2, $05, $0a, $05, $0a, $02, $f0, $fc, $32
		.byte	$48, $c0, $55, $ff, $ff, $00, $00, $3f, $52, $f2, $52, $c2, $0a, $2a, $00, $3f
		.byte	$55, $55, $55, $55, $55, $55, $00, $2a, $56, $56, $56, $56, $56, $56, $56, $17
		.byte	$55, $55, $6a, $aa, $bf, $ff, $ff, $ff, $56, $aa, $af, $ff, $ff, $ff, $ff, $ff
		.byte	$56, $6a, $aa, $aa, $aa, $aa, $aa, $aa
		.fill	47, $55
		.byte	$56, $55, $55, $55, $55, $55, $56, $6a, $ab, $55, $55, $55, $56, $6a, $aa, $ab
		.byte	$bf, $55, $56, $6a, $aa, $ab, $bf, $f5, $55, $6a, $aa, $ab, $bf, $f5, $55, $55
		.byte	$55, $56, $6a, $af, $ff, $ff, $ff, $ff, $ff, $5a, $aa, $aa, $aa, $aa, $aa, $aa
		.byte	$aa
		.fill	16, $55
		.byte	$50, $54, $55, $55, $55, $55, $55, $55, $00, $00, $00, $50, $55, $55, $55, $55
		.byte	$00, $00, $00, $00, $00, $50, $55, $55, $00, $00, $00, $00, $00, $00, $40, $55
		.byte	$00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $05, $15
		.byte	$00, $01, $05, $15, $54, $50, $40, $00, $54, $50, $40
		.fill	44, $00
		.byte	$01, $63, $63, $68, $61, $68, $6a, $6a, $55, $01, $51, $11, $a2, $0c, $ff, $ff
		.byte	$aa, $11, $11, $11, $a2, $0c, $ff, $ff, $aa, $00, $48, $28, $28, $aa, $aa, $aa
		.byte	$ff, $41, $41, $41, $82, $3c, $ff, $ff, $aa, $01, $11, $11, $aa, $00, $ff, $ff
		.byte	$aa, $11, $15, $11, $22, $cc, $ff, $ff, $aa, $11, $14, $11, $22, $0c, $ff, $ff
		.byte	$aa, $10, $14, $10, $2a, $c0, $ff, $ff, $a9, $56, $57, $57, $16, $57, $57, $57
		.byte	$bf
		.fill	186, $00

; NMI, reset, IRQ: set at run time
; written by: video_init
cpu_vectors:
		.addr	nmi, $0000, charset_hud + $74f
