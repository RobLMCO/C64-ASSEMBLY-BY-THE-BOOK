// B23, PDF 32 / printed 31. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Only native tail routine; BASIC export/symbol resolution not reproduced.

*=$c000
CHARACTER:
.byte 0 // reserved byte
PRINT_X_ROUTINE:
lda CHARACTER
jmp $ffd2
