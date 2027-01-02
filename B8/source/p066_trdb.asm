// Glen Bredon, Merlin 64 (1984), printed pp. 66–67 / PDF pp. 76–77.
// Nested transfer translated, preserving high-byte-first expansion; fixture addresses and RTS added.
*=$c000
.label LOC=$c100
.label DEST=$c110
.macro TR(loc,dest) {
    lda loc
    sta dest
}

.macro TRDB(loc,dest) {
    :TR(loc+1,dest+1)
    :TR(loc,dest)
}
:TRDB(LOC,DEST)
rts // harness
