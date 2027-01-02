// Jim Butterfield, Machine Language for Commodore Machines, printed p. 60 / PDF p. 73.
// Book source, transcribed for Kick Assembler. Fragment; $c000 placement and final RTS added for testing; decimal mode must be clear.
*=$c000
clc
lda $0380
adc $0381
sta $0382
rts // harness
