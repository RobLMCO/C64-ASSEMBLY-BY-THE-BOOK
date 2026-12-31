// Independent demo for B3 chapter 8, printed p129 (bit operations).
// SYS 49152; unpack upper and lower nibbles from $AB.
// $C100 = $0A, $C101 = $0B. No I/O registers touched.
* = $c000
    lda #$ab
    lsr
    lsr
    lsr
    lsr
    sta $c100
    lda #$ab
    and #$0f
    sta $c101
    rts
