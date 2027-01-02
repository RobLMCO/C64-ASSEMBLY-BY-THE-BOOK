// Jim Butterfield, Machine Language for Commodore Machines, printed p. 116 / PDF p. 129.
// Book source, transcribed for Kick Assembler. Fragment placed at $c000; TABLE1/TABLE2 addresses supplied as test-fixture assumptions, not printed data.
*=$c000
.label TABLE1=$c100
.label TABLE2=$c110
lda TABLE1,x
pha
lda TABLE2,x
pha
rts
