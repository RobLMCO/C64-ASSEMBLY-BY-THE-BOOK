// B23, PDF 42 / printed 41. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Buddy alternating ELSE translated into equivalent Kick conditionals. Set FLAG=0 for second build.

.var FLAG=1
*=$c000
.if (FLAG!=0) {
lda #$41
jsr $ffd2
} else {
lda #$31
jsr $ffd2
}
.if (FLAG!=0) {
lda #$42
jsr $ffd2
} else {
lda #$32
jsr $ffd2
}
.if (FLAG!=0) {
lda #$43
jsr $ffd2
} else {
lda #$33
jsr $ffd2
}
lda #$21
jmp $ffd2
