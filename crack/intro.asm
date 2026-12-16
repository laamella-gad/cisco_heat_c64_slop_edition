; called by: intro
kernal_clear_screen = $e544

.virtual $0001
; which ROMs and I/O are banked in
; written by: $2d01
cpu_port:		.byte	?
.endv

*=$0200

; jumped to by: $2d11
; written by: $2d09
l0200:
		brk 
*=$1000

; called by: intro
l1000:
		jmp l1048

; called by: intro
l1003:
		jmp l1021
*=$1021

; jumped to by: l1003
l1021:
		ldx #$00
		dec $1090
		bmi l1034
		jsr l1226
		jsr l1225
		jmp l1225
*=$1034

; jumped to by: $1026
l1034:
		lda #$02
		sta $1090
		jsr l1040
		jsr l103F
; called by: $103c
l103F:
		inx 
; called by: $1039
l1040:
		dec $108a, x
		bmi l1091
		jmp l1226

; jumped to by: l1000
l1048:
		lda #$1f
		sta sid_vol_filter
		lda #$f0
		sta filter_control
		and #$0f
		sta d1262
		ldx #$0f
; jumped to by: l1040
l1059:
		sta $1081, x
		dex 
		bpl l1059
		ldx #$02
; jumped to by: l1040
l1061:
		lda $14b9, x
		sta $fa
		lda $14bc, x
		sta $fb
		ldy #$00
		lda ($fa), y
		sta $108d, x
		iny 
		lda ($fa), y
		sta $10e6, x
		and #$0f
		sta $10e9, x
		dex 
		bpl l1061
		rts 
*=$1091

; jumped to by: l1040
l1091:
		ldy $108d, x
		cpy #$fe
		bne l10A1
l1098:
		lda $1084, x
		and #$fe
		sta $1084, x
		rts 

; jumped to by: $1096
l10A1:
		lda $197a, y
		sta $fa
		lda $193c, y
		sta $fb
		ldy $1081, x
		lda ($fa), y
		bmi l10D2
		cmp #$60
		bcc l10F9
; jumped to by: $10f7
l10B6:
		and #$1f
		sta $108a, x
		lda #$fe
		sta $1031, x
		jsr l1098
; jumped to by: $10db
l10C3:
		jmp l1187
*=$10d2

; jumped to by: l1098
l10D2:
		cmp #$a0
		bcc l10EC
		and #$1f
		sta $108a, x
		bcs l10C3
		brk 
*=$10ec

; jumped to by: $10d4
l10EC:
		asl 
		asl 
		asl 
		sta $13d9, x
		iny 
		lda ($fa), y
		cmp #$60
		bcs l10B6
; jumped to by: l1098
l10F9:
		sta $fc
		iny 
		lda $10e6, x
		lsr 
		lsr 
		lsr 
		lsr 
		clc 
		adc $fc
		sta $10c9, x
		sty $fc
		tay 
		lda $1437, y
		sta $10cc, x
		sta $13e2, x
		lda $11c5, y
		sta $10cf, x
		sta $12b6, x
		ldy $fc
		lda ($fa), y
		sta $1141, x
		and #$1f
		sta $108a, x
		lda ($fa), y
		bmi l1150
		and #$20
		beq l1177
		iny 
		lda ($fa), y
		sta $1147, x
		iny 
		lda ($fa), y
		sta $114a, x
		jmp l1177
*=$1150

; jumped to by: $112c
l1150:
		stx d1262
		iny 
		lda ($fa), y
		sta d1266
		and #$0f
		asl 
		sec 
		sbc #$10
		sta d12A0
		iny 
		lda ($fa), y
		bne l116E
		lda #$f0
		sta filter_control
		bne l1177
; jumped to by: $1165
l116E:
		sta d126B
		lda $12b3, x
		sta filter_control
; jumped to by: $1130, $113e, $116c
l1177:
		lda #$ff
		sta $1031, x
		sta $12b9, x
		lda #$00
		sta $10dd, x
		sta $12bd, x
; jumped to by: l1098
l1187:
		iny 
		lda ($fa), y
		cmp #$ff
		bne l11C0
		dec $10e9, x
		bpl l11BE
		lda $14b9, x
		sta $fa
		lda $14bc, x
		sta $fb
		ldy $1087, x
		iny 
		iny 
		lda ($fa), y
		cmp #$ff
		bne l11AA
		ldy #$00
; jumped to by: $11a6
l11AA:
		tya 
		sta $1087, x
		lda ($fa), y
		sta $108d, x
		iny 
		lda ($fa), y
		sta $10e6, x
		and #$0f
		sta $10e9, x
; jumped to by: $1191
l11BE:
		ldy #$00
; jumped to by: $118c
l11C0:
		tya 
		sta $1081, x
		rts 
*=$1225

; called by: $102b
; jumped to by: $102e
l1225:
		inx 
; called by: $1028
; jumped to by: l1040
l1226:
		ldy $13d9, x
		sty $fc
		lda $1141, x
		and #$40
		bne l1290
		sta $1144, x
		lda $15ac, y
		sta $fa
		lda $15ad, y
		ldy $10c6, x
		sta voice1_sustain_release, y
		lda $fa
		sta voice1_attack_decay, y
		lda $1084, x
		and #$fe
		sta voice1_control, y
		ldy $fc
		lda $15ae, y
		sta $1084, x
		lda $15af, y
		sta $13dc, x
		sta $13df, x
; read by: l1226
; written by: l1040, $1150
d1262 = * + 1
		cpx #$02	; operand set by l1040, $1150
		bne l126F
; written by: $1156
d1266 = * + 1
		lda #$c8	; operand set by $1156
		sta d129E
; written by: $116e
d126B = * + 1
		lda #$19	; operand set by $116e
		sta d1296
; jumped to by: l1226
l126F:
		lda #$00
		sta $10e0, x
		sta $10e3, x
		lda $15b1, y
		lsr 
		lsr 
		lsr 
		sta $114d, x
		lda $1141, x
		ora #$40
		sta $1141, x
		lda $15b3, y
		sta $fd, x
		jmp l1385

; jumped to by: l1226
l1290:
		cpx d1262
		bne l12A7
; written by: l1226
; modified by: l1226
d1296 = * + 1
		lda #$11	; operand set by l1226
		beq l12A7
		dec d1296
		clc 
; written by: l1226, l13E5
d129E = * + 1
		lda #$c8	; operand set by l1226, l13E5
; written by: $115f
d12A0 = * + 1
		adc #$00	; operand set by $115f
		sta d129E
		sta filter_cutoff + $1
; jumped to by: l1226
l12A7:
		lda $fd, x
		and #$0f
		beq l12C7
		jsr l13E5
		jmp l1322
*=$12c7

; jumped to by: l1226
l12C7:
		lda $1141, x
		and #$20
		bne l1322
		lda $fd, x
		and #$10
		beq l1322
		dec $114d, x
		bpl l1322
		inc $114d, x
		lda $12bd, x
		and #$03
		tay 
		lda $12c3, y
		bne l12FA
		ldy $fc
		sec 
		lda $10cc, x
		sbc $15b2, y
		sta $10cc, x
		bcs l130D
		dec $10cf, x
		bne l130D
; jumped to by: $12e5
l12FA:
		ldy $fc
		clc 
		lda $10cc, x
		adc $15b2, y
		sta $10cc, x
		bcc l130D
		inc $10cf, x
		bcs l130D
; jumped to by: $12f3, $12f8, $1306, $130b
l130D:
		inc $10dd, x
		lda $15b1, y
		and #$0f
		cmp $10dd, x
		bne l1322
		lda #$00
		sta $10dd, x
		inc $12bd, x
; jumped to by: l1226, $12cc, $12d2, $12d7, $1318
l1322:
		ldy $fc
		lda $15b0, y
		sta $fc
		lda $fd, x
		and #$40
		beq l1343
		clc 
		lda $fc
		adc $13dc, x
		sta $13dc, x
		lda $fc
		adc $13df, x
		sta $13df, x
		jmp l1385

; jumped to by: $132d
l1343:
		lda $fd, x
		and #$20
		beq l1385
		lda $10e3, x
		beq l135E
		clc 
		lda $13dc, x
		adc $fc
		sta $13dc, x
		bcc l136C
		inc $13df, x
		bcs l136C
; jumped to by: $134c
l135E:
		sec 
		lda $13dc, x
		sbc $fc
		sta $13dc, x
		bcs l136C
		dec $13df, x
; jumped to by: $1357, $135c, $1367
l136C:
		inc $10e0, x
		lda $fc
		and #$0f
		cmp $10e0, x
		bne l1385
		lda #$00
		sta $10e0, x
		lda $10e3, x
		eor #$01
		sta $10e3, x
; jumped to by: l1226, $1340, $1347, $1376
l1385:
		ldy $10c6, x
		lda $1084, x
		sta voice1_control, y
		lda $13df, x
		sta voice1_pulse_width + $1, y
		lda $13dc, x
		sta voice1_pulse_width, y
		lda $1141, x
		and #$20
		beq l13CC
		lda $1147, x
		and #$01
		beq l13B2
		lda $12b9, x
		eor #$ff
		sta $12b9, x
		bne l13CC
; jumped to by: $13a6
l13B2:
		clc 
		lda $13e2, x
		adc $1147, x
		sta $13e2, x
		sta voice1_frequency, y
		lda $12b6, x
		adc $114a, x
		sta $12b6, x
		sta voice1_frequency + $1, y
		rts 

; jumped to by: $139f, $13b0
l13CC:
		lda $10cc, x
		sta voice1_frequency, y
		lda $10cf, x
		sta voice1_frequency + $1, y
		rts 
*=$13e5

; called by: l1226
l13E5:
		tay 
		lda $1498, y
		sta $fa
		lda $14a8, y
		sta $fb
		ldy $1144, x
		lda ($fa), y
		and $1031, x
		sta $1084, x
		iny 
		lda ($fa), y
		bmi l1404
		clc 
		adc $10c9, x
; jumped to by: l13E5
l1404:
		and #$7f
		sta $1429
		iny 
		lda ($fa), y
		beq l1411
		sta d129E
; jumped to by: l13E5
l1411:
		iny 
		lda ($fa), y
		cmp #$fe
		bcc l1424
		beq l141E
		ldy #$00
		beq l1424

; jumped to by: l13E5
l141E:
		lda $fd, x
		and #$f0
		sta $fd, x
; jumped to by: l13E5
l1424:
		tya 
		sta $1144, x
		ldy #$37	; operand set by l13E5
		lda $1437, y
		sta $10cc, x
		lda $11c5, y
		sta $10cf, x
		rts 
*=$2800

intro:
		sei 
		lda #$00
		sta border_color
		sta background_color
		lda #$03
		sta d2939
		lda #$08
		sta d293A
		jsr l1000
		jsr kernal_clear_screen
		jsr l2A00
; jumped to by: intro
l281C:
		lda #$12
		sta vic_memory_setup
		jsr l286A
		lda #$08
; jumped to by: intro
l2826:
		cmp vic_raster
		bne l2826
		jsr l2995
		jsr l29B5
		jsr l1003
		jsr l2A18
		lda cia1_port_b
		cmp #$ef
		bne l2841
		jmp l2CF6

; jumped to by: intro
l2841:
		lda #$19
		sta vic_memory_setup
		lda #$11	; operand set by l2A18
		sta vic_control_2
		lda #$0a
		sta background_color_1
		lda #$02
		sta background_color_2
		lda #$33
; jumped to by: intro
l2857:
		cmp vic_raster
		bne l2857
		jsr l2D71
		lda #$b4
; jumped to by: intro
l2861:
		cmp vic_raster
		bne l2861
		jmp l281C
*=$286a

; called by: intro
l286A:
		lda $2913
		sta vic_control_2
		ldx #$00
; jumped to by: l286A
l2872:
		ldy vic_raster
; jumped to by: l286A
l2875:
		cpy vic_raster
		beq l2875
		tya 
		and #$07
		ora #$18
		sta vic_control_1
		inx 
		cpx $2869
		bne l2872
		ldx #$01
; jumped to by: l286A
l288A:
		ldy #$80
; jumped to by: l286A
l288C:
		dey 
		bne l288C
		dex 
		bne l288A
		lda #$38
		sec 
		sbc $2869
		tax 
; jumped to by: l286A
l2899:
		ldy vic_raster
; jumped to by: l286A
l289C:
		cpy vic_raster
		beq l289C
		tya 
		and #$07
		ora #$18
		sta vic_control_1
		dex 
		bne l2899
		lda #$1d
		sta vic_control_1
; jumped to by: l286A
l28B1:
; written by: l286A
; modified by: l286A
d28B2 = * + 1
; written by: l286A
; modified by: l286A
d28B3 = * + 2
		lda $28fe	; operand set by l286A
		cmp #$ff
		beq l28CE
		clc 
		adc #$02
		sta $2869
		inc d28B2
		bne l28C6
		inc d28B3
; jumped to by: l286A
l28C6:
		lda #$00
		sta vic_control_2
		jmp l290F

; jumped to by: l286A
l28CE:
		lda #$db
		sta d28B2
		lda #$28
		sta d28B3
		jmp l28B1
*=$290f

; jumped to by: l286A
l290F:
		jsr l2914
		rts 
*=$2914

; called by: $290f
l2914:
		lda $2913
		sec 
; written by: l2995
d2919 = * + 1
		sbc #$05	; operand set by l2995
		sta $2913
		bcc l2921
		clc 
		rts 

; jumped to by: l2914
l2921:
		sec 
		lda $2913
		and #$07
		sta $2913
		clc 
		ldx #$00
; jumped to by: l2914
l292D:
		lda $0569, x
		sta $0568, x
		inx 
		cpx #$28
		bne l292D
; jumped to by: l2914
l2938:
; written by: intro, l2914
; modified by: l2914
d2939 = * + 1
; written by: intro, l2914
; modified by: l2914
d293A = * + 2
		lda $084c	; operand set by intro, l2914
		beq l2955
		ldx $296f
		beq l2962
		ora #$c0
		sta $058f
		lda #$00
		sta $296f
		inc d2939
		bne l2954
		inc d293A
; jumped to by: l2914
l2954:
		rts 

; jumped to by: l2914
l2955:
		lda #$03
		sta d2939
		lda #$08
		sta d293A
		jmp l2938

; jumped to by: l2914
l2962:
		ora #$80
		sta $058f
		lda #$01
		sta $296f
		jmp l2954
*=$2995

; called by: intro
l2995:
		lda $2987	; operand set by l2995
		cmp #$ff
		bne l29A9
		lda #$70
		sta l2995 + 1
		lda #$29
		sta l2995 + 2
		jmp l2995

; jumped to by: l2995
l29A9:
		sta d2919
		inc l2995 + 1
		bne l29B4
		inc l2995 + 2
; jumped to by: l2995
l29B4:
		rts 

; called by: intro
l29B5:
		ldx #$00
; jumped to by: l29B5
l29B7:
		lda color_ram + $169, x
		sta color_ram + $168, x
		inx 
		cpx #$27
		bne l29B7
; jumped to by: l29B5
l29C2:
; read by: l29B5
; written by: l29B5
; modified by: l29B5
d29C3 = * + 1
; written by: l29B5
; modified by: l29B5
d29C4 = * + 2
		lda $29fb	; operand set by l29B5
		cmp #$ff
		beq l29D8
		sta color_ram + $18f
		inc d29C3
		lda d29C3
		bne l29D7
		inc d29C4
; jumped to by: l29B5
l29D7:
		rts 

; jumped to by: l29B5
l29D8:
		lda #$e4
		sta d29C3
		lda #$29
		sta d29C4
		bne l29C2
		brk 
*=$2a00

; called by: intro
l2A00:
		ldx #$00
		lda #$0f
; jumped to by: l2A00
l2A04:
		sta color_ram, x
		sta color_ram + $100, x
		inx 
		bne l2A04
		lda #$a0
; jumped to by: l2A00
l2A0F:
		sta $0500, x
		inx 
		cpx #$ff
		bne l2A0F
		rts 

; called by: intro
l2A18:
		ldx #$83	; operand set by l2A18
		lda $2e9a, x
		sec 
		sbc #$03
		eor #$ff
		and #$07
		ora #$10
		sta $2847
		clc 
		lda $2e9a, x
		sec 
		sbc #$03
		lsr 
		lsr 
		lsr 
		tax 
		ldy #$00
; jumped to by: l2A18
l2A36:
		lda $2a7a, x
		sta $0400, y
		lda $2aaa, x
		sta $0428, y
		lda $2ada, x
		sta $0450, y
		lda $2b0a, x
		sta $0478, y
		lda $2b3a, x
		sta $04a0, y
		lda $2b6a, x
		sta $04c8, y
		lda $2b9a, x
		sta $04f0, y
		lda $2bca, x
		sta $0518, y
		inx 
		iny 
		cpy #$28
		bne l2A36
		inc l2A18 + 1
		lda l2A18 + 1
		cmp #$d1
		bne l2A7B
		lda #$00
		sta l2A18 + 1
; jumped to by: l2A18
l2A7B:
		rts 
*=$2cf6

; jumped to by: intro
l2CF6:
		jsr lFDA3
		jsr lFF5B
		jsr lFD15
		lda #$34
		sta cpu_port
		sei 
		ldx #$00
; jumped to by: $2d0f
l2D06:
		lda $2d14, x
		sta l0200, x
		inx 
		cpx #$60
		bne l2D06
		jmp l0200
*=$2d71

; called by: intro
l2D71:
		ldx #$00
; jumped to by: l2D71
l2D73:
		ldy vic_raster
; jumped to by: l2D71
l2D76:
		cpy vic_raster
		beq l2D76
		tya 
		and #$07
		ora #$10
		sta vic_control_1
		inx 
		cpx $2d70
		bne l2D73
		ldx #$08
; jumped to by: l2D71
l2D8B:
		ldy #$63
; jumped to by: l2D71
l2D8D:
		dey 
		bne l2D8D
		dex 
		bne l2D8B
		lda #$38
		sec 
		sbc $2d70
		tax 
; jumped to by: l2D71
l2D9A:
		ldy vic_raster
; jumped to by: l2D71
l2D9D:
		cpy vic_raster
		beq l2D9D
		tya 
		and #$07
		ora #$10
		sta vic_control_1
		dex 
		bne l2D9A
		lda #$15
		sta vic_control_1
; read by: l2D71
; written by: l2D71
; modified by: l2D71
d2DB3 = * + 1
; written by: l2D71
; modified by: l2D71
d2DB4 = * + 2
		lda $2e17	; operand set by l2D71
		cmp #$ff
		clc 
		adc #$01
		beq l2DCB
		sta $2d70
		inc d2DB3
		lda d2DB3
		bne l2DCA
		inc d2DB4
; jumped to by: l2D71
l2DCA:
		rts 

; jumped to by: l2D71
l2DCB:
		lda #$d8
		sta d2DB3
		lda #$2d
		sta d2DB4
		jmp l2DCA

.virtual $d011
; written by: l286A, l2D71
vic_control_1:		.byte	?
; read by: intro, l286A, l2D71
vic_raster:		.byte	?
.endv

.virtual $d016
; written by: intro, l286A
vic_control_2:		.byte	?
.endv

.virtual $d018
; written by: intro
vic_memory_setup:		.byte	?
.endv

.virtual $d020
; written by: intro
border_color:		.byte	?
; written by: intro
background_color:		.byte	?
; written by: intro
background_color_1:		.byte	?
; written by: intro
background_color_2:		.byte	?
.endv

.virtual $d400
; written by: $13bc, $13c8, $13cf, $13d5
voice1_frequency:		.word	?
; written by: $1391, $1397
voice1_pulse_width:		.word	?
; written by: l1226, $138b
voice1_control:		.byte	?
; written by: l1226
voice1_attack_decay:		.byte	?
; written by: l1226
voice1_sustain_release:		.byte	?
.endv

.virtual $d415
; written by: l1226
filter_cutoff:		.word	?
; written by: l1040, $1169, $1174
filter_control:		.byte	?
; written by: l1040
sid_vol_filter:		.byte	?
.endv

.virtual $d800
; read by: l29B5
; written by: l29B5, l2A00
color_ram:
		.fill	1000
.endv

.virtual $dc01
; keyboard rows, joystick port 1
; read by: intro
cia1_port_b:		.byte	?
.endv
; called by: $2cfc
lFD15 = $fd15
; called by: $2cf6
lFDA3 = $fda3
; called by: $2cf9
lFF5B = $ff5b
