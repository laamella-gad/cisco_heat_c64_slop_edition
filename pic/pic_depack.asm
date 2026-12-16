; the depacked viewer's start (BASIC area)
; jumped to by: refill_bits
depacked_start = $0813

.virtual $0002
; read by: depack_main
; written by: depack_main
bits_base_lo:		.byte	?
; read by: depack_main
; written by: depack_main
bits_base_hi:		.byte	?
.endv

.virtual $00a6
; read by: depack_main
; written by: depack_main
offset_lo:		.byte	?
; read by: depack_main
; written by: depack_main, get_bits
; modified by: depack_main, dead_get_bits, get_bits
offset_hi:		.byte	?
; read by: copy_match, copy_bytes
; written by: depack_main
copy_length:		.byte	?
; read by: copy_bytes
; written by: depack_main
; modified by: copy_bytes
copy_length_hi:		.byte	?
.endv

.virtual $00f7
; read by: depack_main, copy_match, copy_bytes
; written by: depack_main, copy_match
; modified by: depack_main, copy_match, copy_bytes
copy_src:		.addr	?
.endv

.virtual $00fa
; modified by: depack_entry
move_pages:		.byte	?
; shift register of packed bits, a 1 bit marks the end
; written by: refill_bits
; modified by: dead_get_bits, get_bits, get_bit
bit_buffer:		.byte	?
; written downwards
; read by: depack_main, copy_bytes
; written by: copy_bytes
; modified by: copy_bytes
dest_ptr:		.addr	?
; packed data, read downwards
; read by: depack_main, refill_bits
; written by: depack_main
; modified by: refill_bits
src_ptr:		.addr	?
.endv

*=$0100

; jumped to by: depack_entry
depack_main:
		jsr get_bit
		bcc l0151
		jsr get_bit
		bcs l010E
		lda #$01
		bne l013C

; jumped to by: depack_main
l010E:
		jsr get_bits
		cmp #$03
		beq l011A
		clc 
		adc #$02
		bne l013C
; jumped to by: depack_main
l011A:
		jsr get_bits
		cmp #$03
		beq l0126
		clc 
		adc #$05
		bne l013C
; jumped to by: depack_main
l0126:
		inx 
		jsr get_bits
		cmp #$07
		beq l0133
		clc 
		adc #$08
		bne l013C
; jumped to by: depack_main
l0133:
		ldx #$08
		jsr get_bits
		ldy offset_hi
		sty copy_length_hi
; jumped to by: depack_main
l013C:
		sta copy_length
		lda src_ptr
		sta copy_src
		lda src_ptr + $1
		sta copy_src + $1
		jsr copy_match
		lda copy_src
		sta src_ptr
		lda copy_src + $1
		sta src_ptr + $1
; jumped to by: depack_main
l0151:
		jsr get_bit
		bcs l018F
		jsr get_bit
		bcs l0162
		ldx #$06
		jsr get_bits
		bpl l016E
; jumped to by: depack_main
l0162:
		ldx #$09
		jsr get_bits
		clc 
		adc #$40
		bcc l016E
		inc offset_hi
; jumped to by: depack_main
l016E:
		ldy #$02
		sty copy_length
		sta offset_lo
; jumped to by: depack_main
l0174:
		clc 
		lda dest_ptr
		adc offset_lo
		sta copy_src
		lda dest_ptr + $1
		adc offset_hi
		sta copy_src + $1
		lda copy_src
		bne l0187
		dec copy_src + $1
; jumped to by: depack_main
l0187:
		dec copy_src
		jsr copy_bytes
		jmp depack_main

; jumped to by: depack_main
l018F:
		jsr get_bit
		bcs l01CA
		lda #$03
; jumped to by: depack_main
l0196:
		sta copy_length
		jsr get_bit
		bcs l01B7
		ldx #$08
		lda #$20
; jumped to by: depack_main
l01A1:
		ldy #$00
; jumped to by: depack_main
l01A3:
		sta bits_base_lo
		sty bits_base_hi
		jsr get_bits
		clc 
		adc bits_base_lo
		sta offset_lo
		lda offset_hi
		adc bits_base_hi
		sta offset_hi
		bcc l0174
; jumped to by: depack_main
l01B7:
		jsr get_bit
		bcs l01C2
		lda #$00
		ldx #$05
		bne l01A1

; jumped to by: depack_main
l01C2:
		lda #$20
		ldy #$01
		ldx #$0a
		bne l01A3

; jumped to by: depack_main
l01CA:
		jsr get_bit
		bcs l01D8
		jsr get_bit
		lda #$00
		adc #$04
		bne l0196
; jumped to by: depack_main
l01D8:
		jsr get_bit
		bcs l01E5
		jsr get_bits
		clc 
		adc #$06
		bne l0196
; jumped to by: depack_main
l01E5:
		ldx #$08
		jsr get_bits
		bne l0196
		lda #$00
		sta offset_hi
; unused copy of get_bits that would run on into $01fa
dead_get_bits:
		asl bit_buffer
		beq l01FD
		rol 
		rol offset_hi
		dex 
		bne dead_get_bits
; jumped to by: dead_get_bits
l01FD = $01fd
*=$0334

; X bits into A (and $a7)
; called by: depack_main
get_bits:
		lda #$00
		sta offset_hi
; jumped to by: get_bits
l0338:
		asl bit_buffer
		beq refill_bits
		rol 
		rol offset_hi
		dex 
		bne l0338
		ldx #$02
		rts 

; next packed byte; at the end ($07e7): $01=$37, cli, jmp $0813
; jumped to by: get_bits
refill_bits:
		ldy #$3c
; hidden ldy #$78 inside a bit: get_bit enters here, so refill returns to $0378 (rts)
; jumped to by: get_bit
refill_from_get_bit = * + 1
		bit $78a0
		sty refill_return_lo
		pha 
		ldy #$00
		lda (src_ptr), y
		ldy src_ptr
		bne l0358
		dec src_ptr + $1
; jumped to by: refill_bits
l0358:
		dec src_ptr
		cpy #$e7
		beq l0366
; jumped to by: refill_bits
l035E:
		sec 
		rol 
		sta bit_buffer
		pla 
; self-modified jmp target
; written by: refill_bits
refill_return_lo = * + 1
		jmp $033c	; operand set by refill_bits

; jumped to by: refill_bits
l0366:
		ldy src_ptr + $1
		cpy #$07
		bne l035E
		lda #$37
		sta $01
		cli 
		jmp depacked_start

; one bit into carry
; called by: depack_main
get_bit:
		asl bit_buffer
		beq refill_from_get_bit
		rts 

; back reference: copy_length bytes from dest_ptr + offset
; called by: depack_main
copy_match:
		sec 
		lda copy_src
		sbc copy_length
		sta copy_src
		bcs copy_bytes
		dec copy_src + $1
; also flashes the bytes into screen RAM at $0400
; called by: depack_main
; jumped to by: copy_match
copy_bytes:
		ldy copy_length
		beq l03A3
		lda dest_ptr
		sec 
		sbc copy_length
		sta dest_ptr
		bcs l0393
		dec dest_ptr + $1
; jumped to by: copy_bytes
l0393:
		lda (copy_src), y
; jumped to by: copy_bytes
l0395:
		dey 
		sta $0400, y
		sta (dest_ptr), y
		tya 
		bne l0393
		cpy copy_length_hi
		bne l03A3
		rts 

; jumped to by: copy_bytes
l03A3:
		lda (copy_src), y
		dec dest_ptr + $1
		dec copy_src + $1
		dec copy_length_hi
		bpl l0395
		brk 

depack_entry:
		lda $09b3, x	; operand set by depack_entry
; first: moves the packed data up a page at a time ($fa pages), then starts depack_main
; modified by: depack_entry
move_dest_hi = * + 2
		sta $07e8, x	; operand set by depack_entry
		inx 
		bne depack_entry
		inc depack_entry + 2
		inc move_dest_hi
		dec move_pages
		bne depack_entry
		ldx #$02
		jmp depack_main

; copied along, unused (the end looks like a BASIC "SYS 2067" line)
leftover_03c6:
		.byte	$04, $00, $14, $08, $c6, $07, $9e, $20, $32, $30, $36, $37, $20, $54, $fd, $57
		.byte	$c5, $c3, $75, $ff, $9a, $78
