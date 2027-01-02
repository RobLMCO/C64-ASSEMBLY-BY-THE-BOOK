// Glen Bredon, Merlin 64 (1984), printed p. 67 / PDF p. 77.
// Nested macro in Kick syntax; fixture value $11 and RTS added.
*=$c000
.label CH=$d3
.macro POKE(addr,value) {
    lda #value
    sta addr
}
.macro HTAB(value) {
    :POKE(CH,value)
}
:HTAB($11)
rts // harness
