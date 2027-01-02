// Glen Bredon, Merlin 64 (1984), printed p. 68 / PDF p. 78.
// Two printed macro calls translated; fixture placement and RTS added.
*=$c000
.label TEMP=$10
.macro SWAP(a,b,temp) {
    lda a
    sta temp
    lda b
    sta a
    lda temp
    sta b
}
:SWAP($6,$7,TEMP)
:SWAP($1000,$6,TEMP)
rts // harness
