// Jim Butterfield, Machine Language for Commodore Machines, printed p. 60 / PDF p. 73.
// Book source, transcribed for Kick Assembler. Fragment; $c000 placement and final RTS added for testing; decimal mode must be clear.
*=$c000
clc
lda $03a0
adc $03b0
sta $03c0
lda $03a1
adc $03b1
sta $03c1
rts // harness
