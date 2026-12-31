// Independent 8-bit unsigned multiplication example; B4 chapter 4.
// SYS 49152. Multiply 13*17, return 16-bit answer $00DD at $C100/$C101.
// Repeated addition is deliberately simple rather than performance tuned.
* = $c000
    cld
    lda #$00
    sta $c100
    sta $c101
    ldx #17
addAgain:
    clc
    lda $c100
    adc #13
    sta $c100
    lda $c101
    adc #$00
    sta $c101
    dex
    bne addAgain
    rts
