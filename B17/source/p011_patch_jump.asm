// B17, PDF 11 / printed 9. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Independent printed examples combined; fixture RTS.

*=$c000
lda #$50
sta MODIFICA+2
rts // fixture: inspect operand without executing JMP
MODIFICA:
jmp $6000
