// B23, PDF 35 / printed 34. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Printed macro and invocation; pointer location and RTS are fixture.

.macro ADDVAL(value, ptr) {
lda #value
clc
adc ptr
sta ptr
bcc skip
inc ptr+1
skip:
}
*=$c000
.label SCRPTR=$fb
:ADDVAL(2,SCRPTR)
rts // fixture return
