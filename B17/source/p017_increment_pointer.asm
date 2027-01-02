// B17, PDF 17 / printed 15. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Original complete example.

*=$5000
.label POINTER=251
.label CHROUT=$ffd2
ldy #0
inc POINTER
bne NOTEQUAL
inc POINTER+1
NOTEQUAL:
lda (POINTER),y
jsr CHROUT
rts
