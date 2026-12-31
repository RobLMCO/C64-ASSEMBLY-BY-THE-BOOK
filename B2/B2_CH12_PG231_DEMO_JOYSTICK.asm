// Independent demo for B2 example 12-1, printed p231 / PDF p245.
// SYS 49152, then PEEK(49408): bit 0 up, 1 down, 2 left, 3 right, 4 fire.
// C64 joystick 2 is active-low at CIA1 port A; leave port direction alone.
* = $c000
    lda $dc00
    eor #$ff
    and #$1f
    sta $c100
    rts
