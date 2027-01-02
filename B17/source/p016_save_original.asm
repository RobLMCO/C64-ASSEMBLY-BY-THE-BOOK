// B17, PDF 16 / printed 14. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Preserves missing index and incorrect KERNAL address as printed. Intentionally fails assembly. BNE +1 expressed as a label.

*=$c000
clc
bcc SAVEROUTINE
INFO:
.word 12345,54321
.byte $45,$53,$45,$4d,$50,$49,$4f,$20,$31,0 // ESEMPIO 1
SAVEROUTINE:
ldx #0
LOOP1:
lda INFO+4,
beq OUT
inx
bne LOOP1
OUT:
cpx #0
bne SETNAME
rts
SETNAME:
txa
pha
NADD:
lda INFO+4
ldx NADD+1
ldy NADD+2
pla
jsr $ffbd
lda #1
tax
tay
jsr $ffba
lda INFO
sta 251
lda INFO+1
sta 252
ldx INFO+2
ldy INFO+3
lda #251
jsr $ffdb
rts
