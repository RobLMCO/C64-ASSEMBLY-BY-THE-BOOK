// B23, PDF 16 / printed 15. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Original self-modifying fragment with fixture destination and return.

*=$c000
lda #<DESTINATION
sta TARGET
lda #>DESTINATION
sta TARGET+1
jsr $0000
.label TARGET=*-2
rts // fixture return
DESTINATION:
lda #$6b // fixture marker
rts
