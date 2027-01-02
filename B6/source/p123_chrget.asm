// Jim Butterfield, Machine Language for Commodore Machines, printed pp. 123–124 / PDF pp. 136–137.
// Book source, transcribed for Kick Assembler. C64 address $0073; xxxx placeholder represented by $ffff, patch operand at $7a/$7b before use. Loading overwrites live BASIC CHRGET.
*=$0073
CHRGET:
inc $7a // CHRGOT+1
bne CHRGOT
inc $7b // CHRGOT+2
CHRGOT:
lda $ffff
cmp #$3a
bcs EXIT
cmp #$20
beq CHRGET
sec
sbc #$30
sec
sbc #$d0
EXIT:
rts
