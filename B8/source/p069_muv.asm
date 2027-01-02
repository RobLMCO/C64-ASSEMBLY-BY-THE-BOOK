// Glen Bredon, Merlin 64 (1984), printed p. 69 / PDF p. 79.
// Printed calls expanded; fixture symbols PNTR, DEST, FLAG supplied.
*=$c000
.label PNTR=$fb
.label DEST=$c110
.label FLAG=$c120
// MUV.(PNTR),Y;DEST
lda (PNTR),y
sta DEST
// MUV.#3;FLAG,X
lda #3
sta FLAG,x
rts // harness
