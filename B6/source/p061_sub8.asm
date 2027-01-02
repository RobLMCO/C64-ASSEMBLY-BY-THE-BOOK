// Jim Butterfield, Machine Language for Commodore Machines, printed p. 61 / PDF p. 74.
// Book source, transcribed for Kick Assembler. Fragment; $c000 placement and final RTS added for testing; decimal mode must be clear.
*=$c000
sec
lda $0380
sbc $0381
sta $0382
rts // harness
