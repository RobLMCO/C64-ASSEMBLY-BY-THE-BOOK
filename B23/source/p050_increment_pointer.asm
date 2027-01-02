// B23, PDF 50 / printed 49. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Temporary forward label normalized; address fixture.

*=$c000
.label PTR=$fb
inc PTR
bne done
inc PTR+1
done:
rts
