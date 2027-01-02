// Glen Bredon, Merlin 64 (1984), printed p. 44 / PDF p. 54.
// Native membership fragment; fixture supplies FOUND and REJECT as return paths.
*=$c000
COMPARE:
ldx #EODATA-DATA-1
LOOP:
cmp DATA,x
beq FOUND
dex
bpl LOOP
jmp REJECT
DATA:
.byte $e3,$bc,$34,$98
EODATA:
// Added targets: return 1 for found and 0 for rejected.
FOUND:
lda #1
rts
REJECT:
lda #0
rts
