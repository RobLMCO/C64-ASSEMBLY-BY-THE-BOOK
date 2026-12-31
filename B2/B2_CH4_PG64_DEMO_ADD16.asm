// Independent demo for B2 example 4-6, printed p64 / PDF p78.
// KickAssembler; SYS 49152. Result at $C100/$C101, carry $C102.
// Add $2F91 to $19D8 in binary mode. Expected $4969, carry 0.
* = $c000
    cld
    clc
    lda #$91
    adc #$d8
    sta $c100
    lda #$2f
    adc #$19
    sta $c101
    lda #$00
    adc #$00
    sta $c102
    rts
