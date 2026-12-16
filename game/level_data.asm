; Level data, assembled from source (was a binary at $9000).
; level_data: script pointer per level (1-5).
; script: 6-byte records read by next_script_record: road segment, repeat count,
;   event flags, message, parameter. A record whose segment high byte is 0 ends the
;   script; it restarts and checkpoints_left counts down.
; segment: road row pointers, read by road_advance; a high byte of 0 ends it.
; road row: RLE (char, count) pairs into playfield_buffer, ended by $ff (decode_road_row).
; script_unused, segment_unused and road_row_unused are not referenced.
level_data:
		.addr	script_1, script_2, script_3, script_4, script_5
script_unused:
		.addr	segment_04
		.byte	$05, $00, $00, $00
		.addr	segment_10
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$64, $00, $00, $00
		.byte	$00, $00
script_1:
		.addr	segment_03
		.byte	$00, $80, $00, $bb
		.addr	segment_03
		.byte	$0a, $14, $19, $22
		.addr	segment_03
		.byte	$1e, $08, $00, $00
		.addr	segment_04
		.byte	$00, $80, $00, $dd
		.addr	segment_11
		.byte	$28, $04, $12, $00
		.addr	segment_05
		.byte	$0a, $04, $0f, $00
		.addr	segment_06
		.byte	$32, $45, $0f, $44
		.addr	segment_07
		.byte	$00, $42, $00, $f4
		.addr	segment_02
		.byte	$0a, $00, $00, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_08
		.byte	$28, $41, $00, $33
		.addr	segment_09
		.byte	$00, $04, $19, $00
		.addr	segment_05
		.byte	$00, $04, $19, $00
		.addr	segment_07
		.byte	$00, $08, $01, $00
		.addr	segment_04
		.byte	$05, $30, $00, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_05
		.byte	$1e, $14, $0f, $11
		.addr	segment_07
		.byte	$14, $04, $19, $00
		.addr	segment_08
		.byte	$28, $04, $19, $00
		.addr	segment_09
		.byte	$14, $00, $00, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_08
		.byte	$0a, $43, $00, $44
		.addr	segment_09
		.byte	$00, $04, $0f, $00
		.addr	segment_05
		.byte	$00, $04, $0f, $00
		.addr	segment_07
		.byte	$00, $04, $19, $00
		.addr	segment_08
		.byte	$00, $04, $19, $00
		.addr	segment_09
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$14, $04, $19, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$14, $04, $19, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$1e, $04, $19, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$00, $04, $0f, $00
		.addr	segment_00
		.byte	$05, $04, $19, $00
		.addr	segment_01
		.byte	$14, $00, $00, $00
		.addr	segment_00
		.byte	$05, $04, $19, $00
		.addr	segment_01
		.byte	$14, $00, $00, $00
		.addr	segment_10
		.byte	$00, $33, $00, $00
		.addr	segment_04
		.byte	$0a, $04, $0c, $00
		.addr	segment_04
		.byte	$0a, $04, $19, $00
		.addr	segment_04
		.byte	$0a, $04, $0c, $00
		.addr	segment_04
		.byte	$0a, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $04, $19, $00
		.addr	segment_14
		.byte	$00, $08, $02, $00
		.addr	segment_12
		.byte	$1e, $04, $0f, $00
		.addr	segment_04
		.byte	$05, $45, $19, $05
		.addr	segment_10
		.byte	$00, $45, $0f, $40
		.addr	segment_04
		.byte	$14, $00, $00, $00
		.addr	segment_12
		.byte	$14, $14, $19, $01
		.addr	segment_12
		.byte	$0a, $04, $19, $00
		.addr	segment_12
		.byte	$1e, $04, $19, $00
		.addr	segment_04
		.byte	$05, $27, $19, $00
		.addr	segment_10
		.byte	$00, $45, $19, $40
		.addr	segment_04
		.byte	$05, $04, $19, $00
		.addr	segment_12
		.byte	$05, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$05, $04, $0f, $00
		.addr	segment_12
		.byte	$05, $04, $19, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$05, $04, $0f, $00
		.addr	segment_12
		.byte	$05, $04, $19, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$05, $04, $0f, $00
		.addr	segment_12
		.byte	$05, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $45, $19, $40
		.addr	segment_04
		.byte	$05, $04, $0f, $00
		.addr	segment_12
		.byte	$05, $04, $0f, $00
		.addr	segment_04
		.byte	$0c, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $00, $00, $00
		.addr	segment_14
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$05, $49, $03, $56
		.addr	segment_11
		.byte	$05, $04, $19, $00
		.addr	segment_11
		.byte	$05, $04, $19, $00
		.addr	segment_11
		.byte	$1e, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $19, $00
		.addr	segment_11
		.byte	$00, $04, $19, $00
		.addr	segment_10
		.byte	$00, $04, $19, $00
		.addr	segment_11
		.byte	$1e, $41, $00, $0d
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $04, $0f, $00
		.addr	segment_16
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$00, $88, $04, $bf
		.addr	segment_04
		.byte	$05, $46, $19, $70
		.addr	segment_04
		.byte	$0a, $10, $00, $20
		.addr	segment_04
		.byte	$64, $04, $10, $00
		.addr	segment_04
		.byte	$64, $00, $00, $00
		.byte	$00, $00
script_2:
		.addr	segment_02
		.byte	$64, $41, $00, $78
		.addr	segment_12
		.byte	$00, $10, $00, $22
		.addr	segment_12
		.byte	$32, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$0f, $00, $00, $00
		.addr	segment_12
		.byte	$00, $04, $19, $00
		.addr	segment_11
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$19, $04, $19, $00
		.addr	segment_12
		.byte	$00, $04, $0c, $00
		.addr	segment_11
		.byte	$00, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $08, $05, $00
		.addr	segment_14
		.byte	$00, $04, $19, $00
		.addr	segment_05
		.byte	$00, $41, $00, $65
		.addr	segment_07
		.byte	$00, $10, $00, $43
		.addr	segment_02
		.byte	$14, $04, $0f, $00
		.addr	segment_08
		.byte	$00, $04, $0f, $00
		.addr	segment_09
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$14, $04, $19, $00
		.addr	segment_05
		.byte	$00, $00, $00, $00
		.addr	segment_07
		.byte	$00, $04, $0f, $00
		.addr	segment_02
		.byte	$14, $00, $00, $00
		.addr	segment_08
		.byte	$00, $04, $19, $00
		.addr	segment_09
		.byte	$00, $04, $19, $00
		.addr	segment_02
		.byte	$14, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$14, $10, $00, $11
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_11
		.byte	$00, $04, $0f, $00
		.addr	segment_11
		.byte	$00, $04, $0d, $00
		.addr	segment_04
		.byte	$0a, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $08, $06, $00
		.addr	segment_14
		.byte	$00, $00, $00, $00
		.addr	segment_12
		.byte	$00, $04, $19, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$05, $04, $19, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_11
		.byte	$00, $04, $0f, $00
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_02
		.byte	$00, $10, $00, $34
		.addr	segment_02
		.byte	$05, $41, $00, $76
		.addr	segment_02
		.byte	$00, $04, $19, $00
		.addr	segment_11
		.byte	$00, $04, $0c, $00
		.addr	segment_02
		.byte	$00, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $08, $07, $00
		.addr	segment_14
		.byte	$00, $00, $00, $00
		.addr	segment_12
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$00, $04, $0d, $00
		.addr	segment_12
		.byte	$00, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $08, $08, $00
		.addr	segment_16
		.byte	$00, $00, $00, $00
		.addr	segment_12
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$03, $41, $00, $98
		.addr	segment_12
		.byte	$00, $10, $00, $02
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$32, $00, $00, $00
		.addr	segment_02
		.byte	$28, $04, $11, $00
		.addr	segment_02
		.byte	$00, $10, $00, $33
		.addr	segment_12
		.byte	$00, $04, $0d, $00
		.addr	segment_02
		.byte	$00, $04, $0d, $00
		.addr	segment_10
		.byte	$02, $04, $13, $00
		.addr	segment_15
		.byte	$00, $08, $09, $00
		.addr	segment_16
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$1e, $00, $00, $00
		.addr	segment_02
		.byte	$02, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $19, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $19, $00
		.addr	segment_02
		.byte	$1e, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $08, $0a, $00
		.addr	segment_14
		.byte	$00, $00, $00, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$0f, $10, $00, $00
		.addr	segment_02
		.byte	$32, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $0c, $00
		.addr	segment_04
		.byte	$1e, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $08, $0b, $00
		.addr	segment_14
		.byte	$00, $04, $19, $00
		.addr	segment_12
		.byte	$00, $10, $00, $44
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_11
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$14, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $0d, $00
		.addr	segment_02
		.byte	$1e, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $08, $0c, $00
		.addr	segment_16
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$32, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_11
		.byte	$00, $04, $19, $00
		.addr	segment_02
		.byte	$32, $04, $10, $00
		.byte	$00, $00
script_3:
		.addr	segment_04
		.byte	$0a, $08, $0d, $00
		.addr	segment_02
		.byte	$00, $40, $00, $75
		.addr	segment_12
		.byte	$00, $10, $00, $33
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$0a, $04, $19, $00
		.addr	segment_12
		.byte	$0a, $04, $0d, $00
		.addr	segment_12
		.byte	$0a, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$0a, $04, $19, $00
		.addr	segment_16
		.byte	$00, $08, $0e, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$0a, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$0a, $04, $0f, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_12
		.byte	$00, $04, $0e, $00
		.addr	segment_02
		.byte	$00, $04, $0e, $00
		.addr	segment_12
		.byte	$00, $04, $0d, $00
		.addr	segment_02
		.byte	$00, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $04, $19, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $04, $0c, $00
		.addr	segment_02
		.byte	$00, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $04, $19, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$00, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $04, $0f, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $04, $0f, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_12
		.byte	$00, $04, $0d, $00
		.addr	segment_11
		.byte	$00, $04, $0e, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $00, $00, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$0a, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $19, $00
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $0e, $00
		.addr	segment_02
		.byte	$00, $04, $19, $00
		.addr	segment_10
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$00, $10, $00, $44
		.addr	segment_04
		.byte	$0a, $04, $11, $00
		.addr	segment_05
		.byte	$00, $04, $0f, $00
		.addr	segment_07
		.byte	$00, $04, $19, $00
		.addr	segment_08
		.byte	$00, $00, $00, $00
		.addr	segment_09
		.byte	$00, $04, $0f, $00
		.addr	segment_05
		.byte	$00, $00, $00, $00
		.addr	segment_07
		.byte	$00, $04, $0f, $00
		.addr	segment_08
		.byte	$00, $00, $00, $00
		.addr	segment_09
		.byte	$00, $04, $0f, $00
		.addr	segment_05
		.byte	$00, $00, $00, $00
		.addr	segment_07
		.byte	$00, $04, $19, $00
		.addr	segment_08
		.byte	$00, $04, $19, $00
		.addr	segment_09
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $00, $00, $00
		.addr	segment_12
		.byte	$00, $10, $00, $31
		.addr	segment_11
		.byte	$00, $40, $00, $65
		.addr	segment_02
		.byte	$00, $04, $0c, $00
		.addr	segment_05
		.byte	$00, $04, $0c, $00
		.addr	segment_07
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $00, $00, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$0a, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $0d, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $04, $0f, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$0a, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $00, $00, $00
		.addr	segment_05
		.byte	$03, $04, $0f, $00
		.addr	segment_07
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$64, $00, $00, $00
		.addr	segment_10
		.byte	$00, $04, $19, $00
		.addr	segment_08
		.byte	$03, $04, $0f, $00
		.addr	segment_09
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$64, $04, $19, $00
		.addr	segment_05
		.byte	$03, $00, $00, $00
		.addr	segment_07
		.byte	$03, $04, $0f, $00
		.addr	segment_08
		.byte	$03, $00, $00, $00
		.addr	segment_09
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$64, $08, $0f, $00
		.addr	segment_04
		.byte	$78, $04, $10, $00
		.byte	$00, $00
script_4:
		.addr	segment_04
		.byte	$14, $00, $00, $00
		.addr	segment_04
		.byte	$0a, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $04, $0f, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$00, $44, $19, $25
		.addr	segment_04
		.byte	$01, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $0d, $00
		.addr	segment_04
		.byte	$14, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $00, $00, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$32, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $04, $0f, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_04
		.byte	$32, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $04, $19, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$32, $04, $19, $00
		.addr	segment_04
		.byte	$00, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $00, $00, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$32, $04, $0e, $00
		.addr	segment_04
		.byte	$1e, $04, $0f, $00
		.addr	segment_10
		.byte	$00, $04, $0e, $00
		.addr	segment_02
		.byte	$00, $04, $0e, $00
		.addr	segment_11
		.byte	$00, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $00, $00, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$14, $04, $19, $00
		.addr	segment_12
		.byte	$00, $04, $0f, $00
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$0a, $04, $11, $00
		.addr	segment_05
		.byte	$04, $04, $0f, $00
		.addr	segment_07
		.byte	$04, $04, $0f, $00
		.addr	segment_04
		.byte	$0a, $10, $00, $44
		.addr	segment_05
		.byte	$03, $08, $0f, $00
		.addr	segment_07
		.byte	$0a, $04, $0f, $00
		.addr	segment_08
		.byte	$03, $04, $0f, $00
		.addr	segment_09
		.byte	$00, $04, $0e, $00
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $04, $0e, $00
		.addr	segment_05
		.byte	$03, $00, $00, $00
		.addr	segment_07
		.byte	$0a, $04, $0e, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_08
		.byte	$03, $04, $0f, $00
		.addr	segment_09
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $04, $19, $00
		.addr	segment_05
		.byte	$03, $08, $0f, $00
		.addr	segment_07
		.byte	$0a, $04, $19, $00
		.addr	segment_08
		.byte	$03, $00, $00, $00
		.addr	segment_09
		.byte	$00, $04, $19, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_12
		.byte	$00, $04, $0e, $00
		.addr	segment_05
		.byte	$03, $08, $0f, $00
		.addr	segment_07
		.byte	$0a, $00, $00, $00
		.addr	segment_08
		.byte	$03, $04, $0f, $00
		.addr	segment_09
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$14, $04, $19, $00
		.addr	segment_04
		.byte	$78, $04, $10, $00
		.byte	$00, $00
script_5:
		.addr	segment_04
		.byte	$00, $40, $00, $22
		.addr	segment_02
		.byte	$00, $14, $0f, $11
		.addr	segment_02
		.byte	$00, $04, $0f, $00
		.addr	segment_08
		.byte	$03, $00, $00, $00
		.addr	segment_09
		.byte	$1e, $04, $0f, $00
		.addr	segment_08
		.byte	$03, $04, $19, $00
		.addr	segment_09
		.byte	$1e, $04, $19, $00
		.addr	segment_05
		.byte	$03, $00, $00, $00
		.addr	segment_07
		.byte	$1e, $04, $0f, $00
		.addr	segment_04
		.byte	$02, $04, $0c, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_13
		.byte	$00, $04, $19, $00
		.addr	segment_14
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$00, $04, $19, $00
		.addr	segment_04
		.byte	$0a, $04, $19, $00
		.addr	segment_10
		.byte	$00, $04, $0f, $00
		.addr	segment_04
		.byte	$14, $04, $0d, $00
		.addr	segment_10
		.byte	$00, $04, $13, $00
		.addr	segment_15
		.byte	$00, $00, $00, $00
		.addr	segment_16
		.byte	$00, $08, $0f, $00
		.addr	segment_12
		.byte	$64, $04, $19, $00
		.addr	segment_04
		.byte	$00, $04, $19, $00
		.addr	segment_05
		.byte	$03, $04, $19, $00
		.addr	segment_07
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$03, $04, $0f, $00
		.addr	segment_08
		.byte	$03, $00, $00, $00
		.addr	segment_09
		.byte	$00, $04, $0f, $00
		.addr	segment_02
		.byte	$05, $00, $00, $00
		.addr	segment_05
		.byte	$03, $04, $19, $00
		.addr	segment_07
		.byte	$00, $00, $00, $00
		.addr	segment_02
		.byte	$0a, $04, $0f, $00
		.addr	segment_04
		.byte	$0a, $04, $0e, $00
		.addr	segment_11
		.byte	$00, $14, $0e, $44
		.addr	segment_04
		.byte	$0d, $04, $11, $00
		.addr	segment_05
		.byte	$00, $40, $00, $56
		.addr	segment_07
		.byte	$00, $04, $0f, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_04
		.byte	$0a, $04, $19, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_05
		.byte	$03, $04, $19, $00
		.addr	segment_07
		.byte	$05, $04, $0e, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_08
		.byte	$03, $04, $0f, $00
		.addr	segment_09
		.byte	$05, $00, $00, $00
		.addr	segment_02
		.byte	$00, $04, $0e, $00
		.addr	segment_11
		.byte	$00, $04, $0e, $00
		.addr	segment_05
		.byte	$03, $00, $00, $00
		.addr	segment_07
		.byte	$05, $04, $0f, $00
		.addr	segment_02
		.byte	$00, $00, $00, $00
		.addr	segment_11
		.byte	$00, $04, $19, $00
		.addr	segment_12
		.byte	$00, $00, $00, $00
		.addr	segment_08
		.byte	$03, $04, $19, $00
		.addr	segment_09
		.byte	$05, $00, $00, $00
		.addr	segment_04
		.byte	$0a, $04, $19, $00
		.addr	segment_04
		.byte	$78, $04, $10, $00
		.byte	$00, $00
segment_00:
		.addr	road_row_10
		.addr	road_row_10
		.addr	road_row_11
		.addr	road_row_11
		.byte	$00, $00
segment_01:
		.addr	road_row_10
		.addr	road_row_10
		.addr	road_row_00
		.byte	$00, $00
segment_unused:
		.addr	road_row_04
		.addr	road_row_05
		.addr	road_row_05
		.addr	road_row_04
		.addr	road_row_00
		.byte	$00, $00
segment_02:
		.addr	road_row_23
		.addr	road_row_24
		.addr	road_row_25
		.addr	road_row_26
		.addr	road_row_25
		.addr	road_row_24
		.addr	road_row_23
		.addr	road_row_00
		.byte	$00, $00
segment_03:
		.addr	road_row_23
		.byte	$00, $00
segment_04:
		.addr	road_row_00
		.byte	$00, $00
segment_05:
		.addr	road_row_04
		.addr	road_row_05
segment_06:
		.addr	road_row_06
		.byte	$00, $00
segment_07:
		.addr	road_row_06
		.addr	road_row_05
		.addr	road_row_04
		.addr	road_row_00
		.byte	$00, $00
segment_08:
		.addr	road_row_01
		.addr	road_row_02
		.addr	road_row_03
		.byte	$00, $00
segment_09:
		.addr	road_row_03
		.addr	road_row_02
		.addr	road_row_01
		.addr	road_row_00
		.byte	$00, $00
segment_10:
		.addr	road_row_00
		.addr	road_row_13
		.addr	road_row_14
		.addr	road_row_15
		.addr	road_row_16
		.addr	road_row_17
		.addr	road_row_18
		.addr	road_row_19
		.addr	road_row_20
		.addr	road_row_21
		.addr	road_row_22
		.byte	$00, $00
segment_11:
		.addr	road_row_23
		.addr	road_row_24
		.addr	road_row_25
		.addr	road_row_26
		.addr	road_row_25
		.addr	road_row_24
		.addr	road_row_23
		.addr	road_row_27
		.addr	road_row_27
		.addr	road_row_28
		.addr	road_row_28
		.addr	road_row_29
		.addr	road_row_29
		.addr	road_row_30
		.addr	road_row_30
		.addr	road_row_31
		.addr	road_row_31
		.addr	road_row_32
		.addr	road_row_32
		.addr	road_row_35
		.addr	road_row_36
		.addr	road_row_37
		.addr	road_row_38
		.addr	road_row_00
		.byte	$00, $00
segment_12:
		.addr	road_row_27
		.addr	road_row_28
		.addr	road_row_29
		.addr	road_row_30
		.addr	road_row_31
		.addr	road_row_32
		.addr	road_row_33
		.addr	road_row_34
		.addr	road_row_37
		.addr	road_row_38
		.addr	road_row_00
		.byte	$00, $00
segment_13:
		.addr	road_row_09
		.byte	$00, $00
segment_14:
		.addr	road_row_09
		.addr	road_row_08
		.addr	road_row_07
		.addr	road_row_00
		.byte	$00, $00
segment_15:
		.addr	road_row_12
		.byte	$00, $00
segment_16:
		.addr	road_row_12
		.addr	road_row_11
		.addr	road_row_10
		.addr	road_row_00
		.byte	$00, $00
road_row_00:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $21, $36, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32
		.byte	$04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22
		.byte	$04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01
		.byte	$20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01
		.byte	$0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12
		.byte	$04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_01:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1c, $04, $01, $16, $01, $17, $01, $20, $05
		.byte	$10, $01, $21, $35, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32
		.byte	$04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22
		.byte	$04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01
		.byte	$20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01
		.byte	$0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12
		.byte	$04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_02:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1d, $14, $01, $15, $01, $16, $02, $17, $03
		.byte	$20, $03, $12, $01, $21, $32, $04, $01, $16, $01, $17, $01, $20, $0a, $09, $01
		.byte	$21, $30, $04, $01, $05, $01, $20, $0d, $0c, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22
		.byte	$04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01
		.byte	$20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01
		.byte	$0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12
		.byte	$04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_03:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1e, $14, $01, $15, $04, $16, $03, $17, $04
		.byte	$20, $03, $12, $01, $13, $01, $21, $2b, $14, $01, $15, $01, $16, $01, $17, $01
		.byte	$20, $0e, $11, $01, $21, $2b, $04, $01, $05, $01, $20, $12, $10, $01, $21, $29
		.byte	$04, $01, $05, $01, $20, $14, $0b, $01, $21, $28, $03, $01, $20, $16, $0a, $01
		.byte	$21, $27, $03, $01, $20, $18, $0c, $01, $21, $25, $03, $01, $20, $1a, $0e, $01
		.byte	$0d, $01, $21, $22, $03, $01, $20, $1d, $0e, $01, $0d, $01, $21, $1f, $02, $01
		.byte	$20, $20, $1b, $01, $1a, $01, $19, $01, $18, $01, $21, $1b, $01, $01, $20, $24
		.byte	$1b, $01, $1a, $01, $19, $01, $18, $01, $21, $16, $02, $01, $20, $29, $1b, $01
		.byte	$1a, $01, $19, $01, $18, $01, $21, $02
		.byte	$ff
road_row_04:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1a, $1e, $01, $1c, $01, $20, $04, $1b, $02
		.byte	$1a, $01, $0d, $01, $21, $36, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01
		.byte	$21, $32, $04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01
		.byte	$05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14
		.byte	$0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01
		.byte	$21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01
		.byte	$05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24
		.byte	$0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01
		.byte	$21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_05:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $18, $1c, $01, $20, $04, $1b, $02, $1a, $02
		.byte	$19, $01, $18, $01, $21, $35, $00, $01, $20, $0a, $1b, $01, $1a, $01, $0d, $01
		.byte	$21, $32, $03, $01, $20, $0d, $0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22
		.byte	$04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01
		.byte	$20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01
		.byte	$0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12
		.byte	$04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_06:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $13, $1e, $01, $1c, $01, $20, $04, $1b, $03
		.byte	$1a, $04, $19, $01, $18, $01, $21, $33, $1d, $01, $20, $0c, $1b, $01, $1a, $01
		.byte	$19, $01, $18, $01, $21, $2f, $00, $01, $20, $10, $0e, $01, $0d, $01, $21, $2d
		.byte	$02, $01, $20, $12, $0e, $01, $0d, $01, $21, $2b, $01, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $28, $03, $01, $20, $17, $0c, $01, $21, $25, $04, $01, $05, $01
		.byte	$20, $19, $0c, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0c, $01, $21, $1f
		.byte	$04, $01, $05, $01, $20, $1f, $0c, $01, $21, $1c, $04, $01, $05, $01, $20, $22
		.byte	$0b, $01, $21, $17, $14, $01, $15, $01, $16, $01, $17, $01, $20, $24, $0a, $01
		.byte	$21, $0f
		.byte	$ff
road_row_07:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $12, $03, $01, $20, $05, $1b, $01, $1a, $01
		.byte	$19, $01, $18, $01, $21, $35, $03, $01, $20, $0a, $1b, $01, $1a, $01, $19, $01
		.byte	$18, $01, $21, $30, $03, $01, $20, $0f, $1b, $01, $1a, $01, $19, $01, $18, $01
		.byte	$21, $2b, $03, $01, $20, $14, $1b, $01, $1a, $01, $19, $01, $18, $01, $21, $26
		.byte	$03, $01, $20, $19, $1b, $01, $1a, $01, $19, $01, $18, $01, $21, $21, $03, $01
		.byte	$20, $1e, $1b, $01, $1a, $01, $19, $01, $18, $01, $21, $1c, $03, $01, $20, $23
		.byte	$1b, $01, $1a, $01, $19, $01, $18, $01, $21, $17, $03, $01, $20, $28, $1b, $01
		.byte	$1a, $01, $19, $01, $18, $01, $21, $12, $03, $01, $20, $2d, $1b, $01, $1a, $01
		.byte	$19, $01, $18, $01, $21, $0d, $03, $01, $20, $32, $1b, $01, $1a, $01, $19, $01
		.byte	$18, $01, $21, $08, $03, $01, $20, $37
		.byte	$ff
road_row_08:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $0d, $01, $01, $20, $06, $1b, $02, $19, $02
		.byte	$18, $02, $21, $32, $02, $01, $20, $0d, $1b, $02, $19, $01, $18, $01, $21, $2e
		.byte	$01, $01, $20, $11, $1b, $02, $19, $02, $18, $02, $21, $27, $02, $01, $20, $18
		.byte	$1b, $02, $19, $02, $18, $01, $21, $22, $01, $01, $20, $1d, $1b, $02, $19, $01
		.byte	$18, $01, $21, $1d, $02, $01, $20, $22, $1b, $02, $19, $02, $18, $02, $21, $17
		.byte	$01, $01, $20, $28, $1b, $02, $19, $02, $18, $02, $21, $10, $02, $01, $20, $2f
		.byte	$1b, $02, $19, $02, $18, $02, $21, $0a, $01, $01, $20, $36, $21, $08, $02, $01
		.byte	$20, $37, $21, $08, $01, $01, $20, $37
		.byte	$ff
road_row_09:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $07, $00, $01, $20, $05, $1b, $02, $1a, $02
		.byte	$19, $02, $18, $02, $21, $32, $00, $01, $20, $0d, $1b, $02, $1a, $02, $19, $02
		.byte	$18, $02, $21, $2a, $00, $01, $20, $15, $1b, $02, $1a, $02, $19, $02, $18, $02
		.byte	$21, $22, $00, $01, $20, $1d, $1b, $02, $1a, $02, $19, $02, $18, $02, $21, $1a
		.byte	$00, $01, $20, $25, $1b, $02, $1a, $02, $19, $02, $18, $02, $21, $12, $00, $01
		.byte	$20, $2d, $1b, $02, $1a, $02, $19, $02, $18, $02, $21, $0a, $00, $01, $20, $35
		.byte	$1b, $02, $1a, $01, $21, $07, $00, $01, $20, $38, $21, $07, $00, $01, $20, $38
		.byte	$21, $07, $00, $01, $20, $38, $21, $07, $00, $01, $20, $38
		.byte	$ff
road_row_10:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $24, $14, $01, $15, $01, $16, $01, $17, $01
		.byte	$20, $05, $0c, $01, $21, $32, $14, $01, $15, $01, $16, $01, $17, $01, $20, $0a
		.byte	$0c, $01, $21, $2d, $14, $01, $15, $01, $16, $01, $17, $01, $20, $0f, $0c, $01
		.byte	$21, $28, $14, $01, $15, $01, $16, $01, $17, $01, $20, $14, $0c, $01, $21, $23
		.byte	$14, $01, $15, $01, $16, $01, $17, $01, $20, $19, $0c, $01, $21, $1e, $14, $01
		.byte	$15, $01, $16, $01, $17, $01, $20, $1e, $0c, $01, $21, $19, $14, $01, $15, $01
		.byte	$16, $01, $17, $01, $20, $23, $0c, $01, $21, $14, $14, $01, $15, $01, $16, $01
		.byte	$17, $01, $20, $28, $0c, $01, $21, $0f, $14, $01, $15, $01, $16, $01, $17, $01
		.byte	$20, $2d, $0c, $01, $21, $0a, $14, $01, $15, $01, $16, $01, $17, $01, $20, $32
		.byte	$0c, $01, $21, $09, $20, $37, $0c, $01, $21, $08
		.byte	$ff
road_row_11:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $27, $14, $02, $07, $01, $16, $02, $17, $01
		.byte	$20, $05, $0a, $01, $21, $2e, $14, $02, $07, $01, $16, $02, $17, $01, $20, $0c
		.byte	$0b, $01, $21, $27, $14, $02, $07, $01, $16, $02, $17, $01, $20, $12, $0a, $01
		.byte	$21, $21, $14, $02, $07, $01, $16, $02, $17, $01, $20, $19, $0b, $01, $21, $1a
		.byte	$14, $02, $07, $01, $16, $02, $17, $01, $20, $1f, $0a, $01, $21, $14, $14, $02
		.byte	$07, $01, $16, $02, $17, $01, $20, $26, $0b, $01, $21, $0d, $14, $02, $07, $01
		.byte	$16, $02, $17, $01, $20, $2c, $0a, $01, $21, $0a, $16, $02, $17, $01, $20, $33
		.byte	$0b, $01, $21, $09, $20, $36, $0a, $01, $21, $09, $20, $37, $0b, $01, $21, $08
		.byte	$20, $37, $0a, $01, $21, $08
		.byte	$ff
road_row_12:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $2b, $14, $01, $15, $02, $16, $02, $17, $02
		.byte	$20, $05, $09, $01, $21, $2b, $14, $02, $15, $02, $16, $02, $17, $02, $20, $0c
		.byte	$09, $01, $21, $24, $14, $01, $15, $02, $16, $02, $17, $02, $20, $14, $09, $01
		.byte	$21, $1d, $14, $01, $15, $02, $16, $02, $17, $02, $20, $1b, $09, $01, $21, $16
		.byte	$14, $01, $15, $02, $16, $02, $17, $02, $20, $22, $09, $01, $21, $0f, $14, $01
		.byte	$15, $02, $16, $02, $17, $02, $20, $29, $09, $01, $21, $08, $14, $01, $15, $02
		.byte	$16, $02, $17, $02, $20, $30, $09, $01, $21, $08, $20, $37, $09, $01, $21, $08
		.byte	$20, $37, $09, $01, $21, $08, $20, $37, $09, $01, $21, $08, $20, $37, $09, $01
		.byte	$21, $08
		.byte	$ff
road_row_13:
		.byte	$20, $fe, $20, $fe, $20, $04, $22, $1d, $20, $06, $22, $1d, $21, $1a, $04, $01
		.byte	$05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32, $04, $01, $05, $01, $20, $0c
		.byte	$0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01
		.byte	$21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01
		.byte	$05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c
		.byte	$0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_14:
		.byte	$20, $fe, $20, $fe, $20, $04, $22, $1d, $20, $06, $22, $1d, $1f, $1a, $22, $02
		.byte	$20, $08, $22, $02, $1f, $1a, $21, $18, $04, $01, $05, $01, $20, $0c, $0e, $01
		.byte	$0d, $01, $21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a
		.byte	$04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01
		.byte	$20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01
		.byte	$0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a
		.byte	$04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01
		.byte	$20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01
		.byte	$0d, $01, $21, $08
		.byte	$ff
road_row_15:
		.byte	$20, $fe, $20, $fe, $20, $04, $22, $1e, $20, $04, $22, $3a, $20, $08, $22, $1c
		.byte	$1f, $18, $22, $02, $20, $0c, $22, $02, $1f, $18, $21, $16, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22
		.byte	$04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01
		.byte	$20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01
		.byte	$0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12
		.byte	$04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_16:
		.byte	$20, $fe, $20, $fe, $20, $04, $06, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $06, $1c, $22, $1c, $20, $08, $22, $36, $20, $0c, $22, $1a, $1f, $16
		.byte	$22, $02, $20, $10, $22, $02, $1f, $16, $21, $14, $04, $01, $05, $01, $20, $14
		.byte	$0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01
		.byte	$21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01
		.byte	$05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24
		.byte	$0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01
		.byte	$21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_17:
		.byte	$20, $fe, $20, $fe, $20, $04, $06, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $06, $1c, $22, $1c, $20, $08, $22, $36, $20, $0c, $22, $32, $20, $10
		.byte	$22, $18, $1f, $14, $22, $02, $20, $14, $22, $02, $1f, $14, $21, $12, $04, $01
		.byte	$05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c
		.byte	$0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_18:
		.byte	$20, $fe, $20, $fe, $20, $04, $06, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $06, $1c, $22, $1c, $20, $08, $22, $36, $20, $0c, $22, $32, $20, $10
		.byte	$22, $2e, $20, $14, $22, $2a, $20, $18, $22, $14, $1f, $10, $22, $02, $20, $1c
		.byte	$22, $02, $1f, $10, $21, $0e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_19:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $21, $1c, $06, $1a, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01
		.byte	$06, $1a, $22, $1a, $20, $0c, $22, $32, $20, $10, $22, $2e, $20, $14, $22, $2a
		.byte	$20, $18, $22, $26, $20, $1c, $22, $22, $20, $20, $22, $10, $1f, $0c, $22, $02
		.byte	$20, $24, $22, $02, $1f, $0c, $21, $0a, $04, $01, $05, $01, $20, $28, $0e, $01
		.byte	$0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_20:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $21, $36, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01, $21, $1a
		.byte	$06, $18, $04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $06, $18, $22, $18
		.byte	$20, $10, $22, $2e, $20, $14, $22, $2a, $20, $18, $22, $26, $20, $1c, $22, $22
		.byte	$20, $20, $22, $1e, $20, $24, $22, $1a, $20, $28, $22, $16, $20, $2c, $22, $0a
		.byte	$ff
road_row_21:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $21, $36, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32
		.byte	$04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $16, $06, $14, $04, $01, $05, $01, $20, $14
		.byte	$0e, $01, $0d, $01, $06, $14, $22, $14, $20, $18, $22, $26, $20, $1c, $22, $22
		.byte	$20, $20, $22, $1e, $20, $24, $22, $1a, $20, $28, $22, $16, $20, $2c, $22, $0a
		.byte	$ff
road_row_22:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $1c, $04, $01, $05, $01, $20, $04, $0e, $01
		.byte	$0d, $01, $21, $36, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32
		.byte	$04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $12
		.byte	$06, $10, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $06, $10, $22, $10
		.byte	$20, $20, $22, $1e, $20, $24, $22, $1a, $20, $28, $22, $16, $20, $2c, $22, $0a
		.byte	$ff
road_row_23:
		.byte	$20, $fe, $20, $fe, $20, $44, $21, $1a, $04, $01, $16, $01, $17, $01, $20, $06
		.byte	$1b, $01, $1a, $01, $0d, $01, $21, $32, $04, $01, $05, $01, $20, $0c, $0e, $01
		.byte	$0d, $01, $21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a
		.byte	$04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01
		.byte	$20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01
		.byte	$0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a
		.byte	$04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01
		.byte	$20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01
		.byte	$0d, $01, $21, $08
		.byte	$ff
road_row_24:
		.byte	$20, $fe, $20, $fe, $20, $84, $21, $18, $04, $01, $16, $01, $17, $01, $20, $0a
		.byte	$1b, $01, $1a, $01, $0d, $01, $21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01
		.byte	$0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26
		.byte	$04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01
		.byte	$20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01
		.byte	$0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16
		.byte	$04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01
		.byte	$20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_25:
		.byte	$20, $fe, $20, $fe, $20, $fe, $20, $06, $21, $14, $04, $01, $16, $01, $17, $01
		.byte	$20, $12, $1b, $01, $1a, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18
		.byte	$0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01
		.byte	$21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01
		.byte	$05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28
		.byte	$0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01
		.byte	$21, $08
		.byte	$ff
road_row_26:
		.byte	$20, $fe, $20, $fe, $20, $fe, $20, $46, $21, $12, $04, $01, $16, $01, $17, $01
		.byte	$20, $16, $1b, $01, $1a, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c
		.byte	$0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_27:
		.byte	$20, $fe, $20, $c2, $21, $1e, $03, $01, $20, $02, $0c, $01, $21, $3a, $04, $01
		.byte	$05, $01, $20, $04, $0e, $01, $0d, $01, $21, $36, $04, $01, $05, $01, $20, $08
		.byte	$0e, $01, $0d, $01, $21, $32, $04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01
		.byte	$21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01
		.byte	$05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18
		.byte	$0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01
		.byte	$21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01
		.byte	$05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28
		.byte	$0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01
		.byte	$21, $08
		.byte	$ff
road_row_28:
		.byte	$20, $fe, $20, $82, $21, $1e, $01, $01, $20, $02, $0a, $01, $21, $3b, $03, $01
		.byte	$20, $04, $0c, $01, $21, $39, $03, $01, $20, $06, $0c, $01, $21, $36, $04, $01
		.byte	$05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32, $04, $01, $05, $01, $20, $0c
		.byte	$0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01
		.byte	$21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01
		.byte	$05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c
		.byte	$0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_29:
		.byte	$20, $c0, $21, $1e, $00, $01, $20, $02, $09, $01, $21, $3c, $00, $01, $20, $02
		.byte	$09, $01, $21, $3c, $02, $01, $20, $02, $0b, $01, $21, $3c, $01, $01, $20, $02
		.byte	$0a, $01, $21, $3b, $03, $01, $20, $04, $0c, $01, $21, $39, $03, $01, $20, $06
		.byte	$0c, $01, $21, $36, $04, $01, $05, $01, $20, $08, $0e, $01, $0d, $01, $21, $32
		.byte	$04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01, $05, $01
		.byte	$20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01
		.byte	$0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22
		.byte	$04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01
		.byte	$20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01
		.byte	$0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12
		.byte	$04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_30:
		.byte	$21, $1e, $00, $01, $20, $02, $09, $01, $21, $3c, $00, $01, $20, $02, $09, $01
		.byte	$21, $3c, $00, $01, $20, $02, $09, $01, $21, $3c, $00, $01, $20, $02, $09, $01
		.byte	$21, $3c, $00, $01, $20, $02, $09, $01, $21, $3c, $02, $01, $20, $02, $0b, $01
		.byte	$21, $3c, $01, $01, $20, $02, $0a, $01, $21, $3b, $03, $01, $20, $04, $0c, $01
		.byte	$21, $39, $03, $01, $20, $06, $0c, $01, $21, $36, $04, $01, $05, $01, $20, $08
		.byte	$0e, $01, $0d, $01, $21, $32, $04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01
		.byte	$21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01
		.byte	$05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18
		.byte	$0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01
		.byte	$21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01
		.byte	$05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28
		.byte	$0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01
		.byte	$21, $08
		.byte	$ff
road_row_31:
		.byte	$21, $1d, $00, $01, $20, $04, $09, $01, $21, $3a, $00, $01, $20, $04, $09, $01
		.byte	$21, $3a, $00, $01, $20, $04, $09, $01, $21, $3a, $00, $01, $20, $04, $09, $01
		.byte	$21, $3a, $00, $01, $20, $04, $09, $01, $21, $3a, $00, $01, $20, $04, $09, $01
		.byte	$21, $3a, $02, $01, $20, $04, $0b, $01, $21, $3a, $01, $01, $20, $04, $0a, $01
		.byte	$21, $39, $03, $01, $20, $06, $0c, $01, $21, $36, $04, $01, $05, $01, $20, $08
		.byte	$0e, $01, $0d, $01, $21, $32, $04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01
		.byte	$21, $2e, $04, $01, $05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01
		.byte	$05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18
		.byte	$0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01
		.byte	$21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01
		.byte	$05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28
		.byte	$0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01
		.byte	$21, $08
		.byte	$ff
road_row_32:
		.byte	$21, $1c, $00, $01, $20, $06, $09, $01, $21, $38, $00, $01, $20, $06, $09, $01
		.byte	$21, $38, $00, $01, $20, $06, $09, $01, $21, $38, $00, $01, $20, $06, $09, $01
		.byte	$21, $38, $00, $01, $20, $06, $09, $01, $21, $38, $02, $01, $20, $06, $0b, $01
		.byte	$21, $38, $02, $01, $20, $06, $0b, $01, $21, $38, $01, $01, $20, $06, $0a, $01
		.byte	$21, $37, $03, $01, $20, $08, $0c, $01, $21, $35, $03, $01, $20, $0a, $0c, $01
		.byte	$21, $32, $04, $01, $05, $01, $20, $0c, $0e, $01, $0d, $01, $21, $2e, $04, $01
		.byte	$05, $01, $20, $10, $0e, $01, $0d, $01, $21, $2a, $04, $01, $05, $01, $20, $14
		.byte	$0e, $01, $0d, $01, $21, $26, $04, $01, $05, $01, $20, $18, $0e, $01, $0d, $01
		.byte	$21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01, $21, $1e, $04, $01
		.byte	$05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24
		.byte	$0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01
		.byte	$21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_33:
		.byte	$21, $1c, $00, $01, $20, $06, $09, $01, $21, $38, $02, $01, $20, $06, $0b, $01
		.byte	$21, $38, $02, $01, $20, $06, $0b, $01, $21, $38, $01, $01, $20, $06, $0a, $01
		.byte	$21, $37, $02, $01, $20, $08, $0b, $01, $21, $36, $01, $01, $20, $08, $0a, $01
		.byte	$21, $35, $02, $01, $20, $0a, $0b, $01, $21, $34, $01, $01, $20, $0a, $0a, $01
		.byte	$21, $33, $03, $01, $20, $0c, $0c, $01, $21, $31, $03, $01, $20, $0e, $0c, $01
		.byte	$21, $2f, $03, $01, $20, $10, $0c, $01, $21, $2d, $03, $01, $20, $12, $0c, $01
		.byte	$21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01
		.byte	$05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c
		.byte	$0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_34:
		.byte	$21, $1b, $02, $01, $20, $08, $0b, $01, $21, $36, $01, $01, $20, $08, $0a, $01
		.byte	$21, $35, $02, $01, $20, $0a, $0b, $01, $21, $34, $01, $01, $20, $0a, $0a, $01
		.byte	$21, $33, $02, $01, $20, $0c, $0b, $01, $21, $32, $01, $01, $20, $0c, $0a, $01
		.byte	$21, $31, $03, $01, $20, $0e, $0c, $01, $21, $2f, $03, $01, $20, $10, $0c, $01
		.byte	$21, $2d, $03, $01, $20, $12, $0c, $01, $21, $2b, $03, $01, $20, $14, $0c, $01
		.byte	$21, $29, $03, $01, $20, $16, $0c, $01, $21, $27, $03, $01, $20, $18, $0c, $01
		.byte	$21, $25, $03, $01, $20, $1a, $0c, $01, $21, $23, $03, $01, $20, $1c, $0c, $01
		.byte	$21, $21, $03, $01, $20, $1e, $0c, $01, $21, $1e, $04, $01, $05, $01, $20, $20
		.byte	$0e, $01, $0d, $01, $21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01
		.byte	$21, $16, $04, $01, $05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01
		.byte	$05, $01, $20, $2c, $0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_unused:
		.byte	$21, $1a, $00, $01, $20, $0a, $09, $01, $21, $34, $00, $01, $20, $0a, $09, $01
		.byte	$21, $34, $00, $01, $20, $0a, $09, $01, $21, $34, $00, $01, $20, $0a, $09, $01
		.byte	$21, $34, $02, $01, $20, $0a, $0b, $01, $21, $34, $02, $01, $20, $0a, $0b, $01
		.byte	$21, $34, $01, $01, $20, $0a, $0a, $01, $21, $33, $02, $01, $20, $0c, $0b, $01
		.byte	$21, $32, $01, $01, $20, $0c, $0a, $01, $21, $31, $03, $01, $20, $0e, $0c, $01
		.byte	$21, $2f, $03, $01, $20, $10, $0c, $01, $21, $2d, $03, $01, $20, $12, $0c, $01
		.byte	$21, $2a, $04, $01, $05, $01, $20, $14, $0e, $01, $0d, $01, $21, $26, $04, $01
		.byte	$05, $01, $20, $18, $0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c
		.byte	$0e, $01, $0d, $01, $21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01
		.byte	$21, $1a, $04, $01, $05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01
		.byte	$05, $01, $20, $28, $0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c
		.byte	$0e, $01, $0d, $01, $21, $08
		.byte	$ff
road_row_35:
		.byte	$21, $18, $00, $01, $20, $0e, $09, $01, $21, $30, $00, $01, $20, $0e, $09, $01
		.byte	$21, $30, $00, $01, $20, $0e, $09, $01, $21, $30, $00, $01, $20, $0e, $09, $01
		.byte	$21, $30, $00, $01, $20, $0e, $09, $01, $21, $30, $00, $01, $20, $0e, $0b, $01
		.byte	$21, $30, $02, $01, $20, $0e, $0b, $01, $21, $30, $01, $01, $20, $0e, $0a, $01
		.byte	$21, $2f, $02, $01, $20, $10, $0b, $01, $21, $2e, $01, $01, $20, $10, $0a, $01
		.byte	$21, $2d, $03, $01, $20, $12, $0c, $01, $21, $2b, $03, $01, $20, $14, $0c, $01
		.byte	$21, $29, $03, $01, $20, $16, $0c, $01, $21, $26, $04, $01, $05, $01, $20, $18
		.byte	$0e, $01, $0d, $01, $21, $22, $04, $01, $05, $01, $20, $1c, $0e, $01, $0d, $01
		.byte	$21, $1e, $04, $01, $05, $01, $20, $20, $0e, $01, $0d, $01, $21, $1a, $04, $01
		.byte	$05, $01, $20, $24, $0e, $01, $0d, $01, $21, $16, $04, $01, $05, $01, $20, $28
		.byte	$0e, $01, $0d, $01, $21, $12, $04, $01, $05, $01, $20, $2c, $0e, $01, $0d, $01
		.byte	$21, $08
		.byte	$ff
road_row_36:
		.byte	$20, $fe, $20, $02, $21, $17, $03, $01, $20, $11, $0c, $01, $21, $2c, $03, $01
		.byte	$20, $13, $0c, $01, $21, $2a, $03, $01, $20, $15, $0c, $01, $21, $28, $03, $01
		.byte	$20, $17, $0c, $01, $21, $26, $03, $01, $20, $19, $0c, $01, $21, $24, $03, $01
		.byte	$20, $1b, $0c, $01, $21, $22, $03, $01, $20, $1d, $0c, $01, $21, $20, $03, $01
		.byte	$20, $1f, $0c, $01, $21, $1e, $03, $01, $20, $21, $0c, $01, $21, $1c, $03, $01
		.byte	$20, $23, $0c, $01, $21, $1a, $03, $01, $20, $25, $0c, $01, $21, $18, $03, $01
		.byte	$20, $27, $0c, $01, $21, $16, $03, $01, $20, $29, $0c, $01, $21, $14, $03, $01
		.byte	$20, $2b, $0c, $01, $21, $12, $03, $01, $20, $2d, $0c, $01, $21, $08
		.byte	$ff
road_row_37:
		.byte	$20, $fe, $20, $82, $21, $15, $03, $01, $20, $15, $0c, $01, $21, $28, $03, $01
		.byte	$20, $17, $0c, $01, $21, $26, $03, $01, $20, $19, $0c, $01, $21, $24, $03, $01
		.byte	$20, $1b, $0c, $01, $21, $22, $03, $01, $20, $1d, $0c, $01, $21, $20, $03, $01
		.byte	$20, $1f, $0c, $01, $21, $1e, $03, $01, $20, $21, $0c, $01, $21, $1c, $03, $01
		.byte	$20, $23, $0c, $01, $21, $1a, $03, $01, $20, $25, $0c, $01, $21, $18, $03, $01
		.byte	$20, $27, $0c, $01, $21, $16, $03, $01, $20, $29, $0c, $01, $21, $14, $03, $01
		.byte	$20, $2b, $0c, $01, $21, $12, $03, $01, $20, $2d, $0c, $01, $21, $08
		.byte	$ff
road_row_38:
		.byte	$20, $fe, $20, $fe, $20, $04, $21, $13, $03, $01, $20, $19, $0c, $01, $21, $24
		.byte	$03, $01, $20, $1b, $0c, $01, $21, $22, $03, $01, $20, $1d, $0c, $01, $21, $20
		.byte	$03, $01, $20, $1f, $0c, $01, $21, $1e, $03, $01, $20, $21, $0c, $01, $21, $1c
		.byte	$03, $01, $20, $23, $0c, $01, $21, $1a, $03, $01, $20, $25, $0c, $01, $21, $18
		.byte	$03, $01, $20, $27, $0c, $01, $21, $16, $03, $01, $20, $29, $0c, $01, $21, $14
		.byte	$03, $01, $20, $2b, $0c, $01, $21, $12, $03, $01, $20, $2d, $0c, $01, $21, $08
		.byte	$ff
