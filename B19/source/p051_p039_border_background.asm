// B19, German PDF 51 / Italian PDF 39. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Identical disassembly in both editions; stop at BRK.

*=$3000
lda #$00
sta $d020
lda #$00
sta $d021
brk
