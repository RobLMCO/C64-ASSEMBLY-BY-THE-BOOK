// B23, PDF 14 / printed 13. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Original RTS transfer; destination is a synthetic test fixture.

*=$c000
lda #>(PICTURESHOW-1)
pha
lda #<(PICTURESHOW-1)
pha
rts
PICTURESHOW:
lda #$5a // fixture target
rts
