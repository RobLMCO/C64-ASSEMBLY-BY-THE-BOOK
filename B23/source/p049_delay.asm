// B23, PDF 49 / printed 48. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Temporary backward label normalized; load address fixture.

*=$c000
WAIT:
ldx #0
ldy #0
loop:
dex
bne loop
dey
bne loop
rts
