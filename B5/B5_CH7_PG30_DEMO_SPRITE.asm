// Independent sprite demo for B5 chapter 7, printed p30.
// SYS 49152 in default VIC bank 0, default screen $0400.
// Sprite 0 uses $2000 (reserve this RAM); leaves sprite visible.
// POKE 53269,PEEK(53269)AND254 disables sprite 0.
* = $c000
    lda $d015
    and #$fe
    sta $d015
    ldx #$00
    lda #$ff
fillSprite:
    sta $2000,x
    inx
    cpx #63
    bne fillSprite
    lda #$80
    sta $07f8
    lda #100
    sta $d000
    lda #110
    sta $d001
    lda $d010
    and #$fe
    sta $d010
    lda $d01c
    and #$fe
    sta $d01c
    lda #$07
    sta $d027
    lda $d015
    ora #$01
    sta $d015
    rts
