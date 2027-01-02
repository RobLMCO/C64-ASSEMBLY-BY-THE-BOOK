// B18, printed p.51 / PDF p.59, DATA line 340 (owner-provided PDF).
// Original 10-byte machine routine; host stores previous NMI vector at $cffe.
* = $cff4
pha
lda #4
sta $0288
pla
jmp ($cffe)
