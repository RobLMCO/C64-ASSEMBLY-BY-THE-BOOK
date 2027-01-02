// Glen Bredon, Merlin 64 (1984), printed pp. 66–67 / PDF pp. 76–77.
// Merlin TR macro translated; fixture addresses and RTS added.
*=$c000
.label LOC=$c100
.label DEST=$c110
.macro TR(loc,dest) {
    lda loc
    sta dest
}
:TR(LOC,DEST)
rts // harness
