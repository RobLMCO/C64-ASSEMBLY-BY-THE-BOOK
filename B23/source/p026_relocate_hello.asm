// B23, PDF 26 / printed 25. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Buddy .OFF/.OFE -> .pseudopc; C64 RAM fixture, not C128 cartridge/cassette workflow.

*=$3000
.label SCREEN=1024
ldx #LENGTH_TO_MOVE-1
copy:
lda CODE_TO_MOVE,x
sta POKE_HELLO,x
dex
bpl copy
jsr POKE_HELLO
jmp CONTINUE
CODE_TO_MOVE:
.pseudopc $0b00 {
POKE_HELLO:
ldx #0
loop:
lda MSG,x
sta SCREEN,x
inx
cpx #MSGLEN
bne loop
rts
MSG:
.byte $08,$05,$0c,$0c,$0f
.label MSGLEN=*-MSG
.label LENGTH_TO_MOVE=*-POKE_HELLO
}
CONTINUE:
rts // fixture return
