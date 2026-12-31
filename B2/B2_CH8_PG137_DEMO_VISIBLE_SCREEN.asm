// Independent demo for B2 example 8-4, printed p137 / PDF p151.
// SYS 49152 with the standard C64 screen at $0400.
// Fill exactly 1000 visible cells with spaces; do not touch sprite pointers.
* = $c000
    ldx #$00
    lda #$20
fill:
    sta $0400,x
    sta $04fa,x
    sta $05f4,x
    sta $06ee,x
    inx
    cpx #$fa
    bne fill
    rts
