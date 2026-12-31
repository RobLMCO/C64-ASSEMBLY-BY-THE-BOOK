// Independent 6510 demo: convert one hex nibble to ASCII/PETSCII.
// Reference: B6 chapters 2–3 (output, flags and logic).
// POKE 49408,input: SYS 49152 : PRINT CHR$(PEEK(49409))
// This example masks the low nibble first; all 256 byte values are accepted.
* = $c000
    lda $c100
    and #$0f
    cmp #10
    bmi digit
    clc
    adc #7
digit:
    clc
    adc #$30
    sta $c101
    rts
