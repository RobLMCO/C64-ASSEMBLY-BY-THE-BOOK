// B23, PDF 36 / printed 35. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Printed macro plus invocation $c000; two fixture markers.

.macro JMPEQ(target) {
bne skip
jmp target
skip:
}
*=$c000
lda #$b1 // zero fixture target
rts
*=$c100
:JMPEQ($c000)
lda #$b2 // nonzero fixture marker
rts
