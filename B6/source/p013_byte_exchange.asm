// Jim Butterfield, Machine Language for Commodore Machines, printed p. 13 / PDF p. 26.
// Book source, transcribed for Kick Assembler. Monitor example; stops at BRK.
*=$033c
lda $0380
ldx $0381
sta $0381
stx $0380
brk
