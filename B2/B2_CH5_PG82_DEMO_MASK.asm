// Independent demo for B2 chapter 5, bit masks and logical operations.
// SYS 49152; $C100 = input, $C101 = masked, $C102 = toggled.
// The input $B2 yields $A0 and $B6. No I/O registers changed.
* = $c000
    lda #$b2
    sta $c100
    and #$e0
    sta $c101
    lda $c100
    eor #$04
    sta $c102
    rts
