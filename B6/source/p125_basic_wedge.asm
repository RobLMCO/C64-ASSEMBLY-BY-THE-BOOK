// Jim Butterfield, Machine Language for Commodore Machines, printed pp. 125–126 / PDF pp. 138–139.
// Book source, transcribed for Kick Assembler. SYS 862 installs once; reset to restore BASIC. Original absolute addresses preserved.
*=$033c
intercept:
ldy #$01
lda ($7a),y
cmp #$26
beq ampersand
chain:
jmp ($03a0)
ampersand:
jsr $0073
ldy #$00
lda #$2a
loop:
jsr $ffd2
iny
cpy #$0a
bcc loop
lda #$0d
jsr $ffd2
jmp chain
install:
lda $0308
sta $03a0
lda $0309
sta $03a1
lda #$3c
sta $0308
lda #$03
sta $0309
rts
