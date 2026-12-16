
.virtual $0001
; which ROMs and I/O are banked in
; written by: mover
cpu_port:		.byte	?
.endv

*=$0200

mover:
		ldx #$00
; jumped to by: mover
; read by: mover
; modified by: mover
l0202:
		lda $3000, x	; operand set by mover
; modified by: mover
d0207 = * + 2
		sta $0801, x	; operand set by mover
		inx 
		bne l0202
		inc l0202 + 2
		inc d0207
		lda l0202 + 2
		bne mover
		lda #$37
		sta cpu_port
		cli 
		jmp l080D
; jumped to by: mover
l080D = $080d
