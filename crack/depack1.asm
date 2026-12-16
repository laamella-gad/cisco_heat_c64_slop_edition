
*=$0100

depack:
		lda $7340, y
		sta $071c, y
		iny 
		bne depack
; jumped to by: depack
l0109:
		jsr l0723
		beq l0154
		jsr l0723
		bne l0143
		jsr l0722
		adc #$02
		cmp #$04
		bcc l0143
		bne l0125
		jsr l0723
		adc #$04
		bne l0143
; jumped to by: depack
l0125:
		jsr l0721
		adc #$06
		cmp #$0d
		bne l013F
		iny 
		jsr l0721
		adc #$0d
		cmp #$1c
		bne l013F
		ldy #$07
		jsr l0724
		adc #$1c
; jumped to by: depack
l013F:
		inc $0400
		nop 
; jumped to by: depack
l0143:
		sta $11
		ldx $fe
		lda $ff
		jsr l078A
		lda $49
		sta $ff
		lda $48
		sta $fe
; jumped to by: depack
l0154:
		jsr l0723
		sta $02
		beq l016F
		asl 
; jumped to by: depack
l015D = * + 1
		bit $03a9
; jumped to by: depack
l015F:
		sta $11
		jsr l0721
		ldx $02
		bne l016A
		adc #$08
; jumped to by: depack
l016A:
		jsr l0761
		beq l0109
; jumped to by: depack
l016F:
		jsr l0723
		beq l015D
		jsr l0722
		adc #$04
		cmp #$06
		bcc l015F
		bne l0186
		jsr l0722
		adc #$06
		bne l015F
; jumped to by: depack
l0186:
		ldy #$05
		jsr l0724
		adc #$0a
		cmp #$0f
		beq l019E
		cmp #$10
		bne l015F
		ldy #$05
		jsr l0724
		adc #$2a
		bne l015F
; jumped to by: depack
l019E:
		ldy #$09
		jsr l0724
		ldx $10
		stx $12
		bcc l015F
		lda #$e2
		sta $2d
		lda #$d3
		sta $2e
		jmp l2800
; called by: depack
l0721 = $0721
; called by: depack
l0722 = $0722
; called by: depack
l0723 = $0723
; called by: depack
l0724 = $0724
; called by: depack
l0761 = $0761
; called by: depack
l078A = $078a
; jumped to by: depack
l2800 = $2800
