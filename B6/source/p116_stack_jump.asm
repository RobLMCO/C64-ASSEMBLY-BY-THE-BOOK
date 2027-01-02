// Jim Butterfield, Machine Language for Commodore Machines, printed p. 116 / PDF p. 129.
// Book source, transcribed for Kick Assembler. Fragment placed at $c000; target $2469 supplied by caller.
*=$c000
lda #$24
pha
lda #$68
pha
rts
