; called by: viewer_main
kernal_clear_screen = $e544

; restores A, X and Y and returns from the interrupt
; jumped to by: irq
kernal_irq_exit = $ea81

.virtual $0286
; written by: viewer_main
text_color:		.byte	?
.endv

.virtual $0314
; written by: viewer_main
irq_vector:		.addr	?
.endv

.virtual $0400
; written by: viewer_main
screen_ram:
		.fill	1000
.endv

*=$0800

unused_0800:
		.fill	2048, $00

; pushes $101e and returns into viewer_main
viewer:
		lda #$10
		pha 
		lda #$1e
		pha 
		rts 

coder_text:
		.text	"- CODED BY STEALTH/TSM -"

viewer_main:
		ldx #$03
		lda #$00
		sta text_color
		sta vic_control_1
; jumped to by: viewer_main
l1029:
		sta border_color, x
		dex 
		bpl l1029
		jsr kernal_clear_screen
		sei 
		lda #$7f
		ldx #$81
		ldy #$1b
		sta cia1_irq_control
		stx vic_irq_enable
		sty vic_control_1
		lda #$32
		ldx #$ee
		ldy #$10
		sta vic_raster
		stx irq_vector
		sty irq_vector + $1
		lda #$d8
		ldx #$19
		ldy #$97
		sta vic_control_2
		stx vic_memory_setup
		sty cia2_port_a
		cli 
		ldx #$00
; jumped to by: viewer_main
l1063:
		lda colour_ram_colours, x
		sta color_ram, x
		lda colour_ram_colours + $100, x
		sta color_ram + $100, x
		lda colour_ram_colours + $200, x
		sta color_ram + $200, x
		lda colour_ram_colours + $300, x
		sta color_ram + $300, x
		lda screen_colours, x
		sta screen_ram, x
		lda screen_colours + $100, x
		sta screen_ram + $100, x
		lda screen_colours + $200, x
		sta screen_ram + $200, x
		lda screen_colours + $300, x
		sta screen_ram + $300, x
		inx 
		bne l1063
		ldx #$00
; jumped to by: viewer_main
l1098:
		lda #$3b
		sta d011_table + $27, x
		sta d011_table + $4f, x
		sta d011_table + $77, x
		sta d011_table + $9f, x
		sta d011_table + $c7, x
		ldy #$00
; jumped to by: viewer_main
l10AB:
		lda d011_table + $1, y
		sta d011_table, y
		lda d011_table + $29, y
		sta d011_table + $28, y
		lda d011_table + $51, y
		sta d011_table + $50, y
		lda d011_table + $79, y
		sta d011_table + $78, y
		lda d011_table + $a1, y
		sta d011_table + $a0, y
		iny 
		cpy #$27
		bne l10AB
		lda #$02
; jumped to by: viewer_main
l10D0:
		pha 
		jsr wait_lines
		pla 
		sec 
		sbc #$01
		bne l10D0
		inx 
		cpx #$27
		bne l1098
wait_forever:
		jmp wait_forever

; wait for raster $30, then a short delay
; called by: viewer_main
wait_lines:
		ldy #$30
		tya 
; jumped to by: wait_lines
l10E5:
		cmp vic_raster
		bne l10E5
; jumped to by: wait_lines
l10EA:
		dey 
		bne l10EA
		rts 

; from raster $32: one $d011 value per line for 200 lines
irq:
		ldx #$00
		ldy vic_raster
; jumped to by: irq
l10F3:
		iny 
		lda d011_table, x
; jumped to by: irq
l10F7:
		cpy vic_raster
		bne l10F7
		sta vic_control_1
		inx 
		cpx #$c8
		bne l10F3
		lda #$01
		sta vic_irq_status
		jmp kernal_irq_exit

; 5 rows of 40, 200 used
; read by: viewer_main, irq
; written by: viewer_main
d011_table:
		.fill	238, $3b
		.byte	$00
unused_11fb:
		.fill	3589, $00

bitmap:
		.binary	"pic_bitmap.bin"

; read by: viewer_main
screen_colours:
		.binary	"pic_screen.bin"

; read by: viewer_main
colour_ram_colours:
		.binary	"pic_colours.bin"

; Koala background byte, not used by the viewer (border and background are set to 0)
background:
		.byte	$f0
unused_4711:
		.fill	22767, $00

*=$c000

unused_c000:
		.fill	4096, $00

.virtual $d011
; written by: viewer_main, irq
vic_control_1:		.byte	?
; read by: wait_lines, irq
; written by: viewer_main
vic_raster:		.byte	?
.endv

.virtual $d016
; written by: viewer_main
vic_control_2:		.byte	?
.endv

.virtual $d018
; written by: viewer_main
vic_memory_setup:		.byte	?
; written by: irq
vic_irq_status:		.byte	?
; written by: viewer_main
vic_irq_enable:		.byte	?
.endv

.virtual $d020
; written by: viewer_main
border_color:		.byte	?
.endv

.virtual $d800
; written by: viewer_main
color_ram:
		.fill	1000
.endv

.virtual $dc0d
; written by: viewer_main
cia1_irq_control:		.byte	?
.endv

.virtual $dd00
; the VIC bank in bits 0-1
; written by: viewer_main
cia2_port_a:		.byte	?
.endv
