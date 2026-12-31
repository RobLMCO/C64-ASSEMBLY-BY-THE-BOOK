// Independent example: copy a 40-byte text row from a RAM buffer.
// B12 graphics and indexing sections; not a textbook transcription.
// Fill $c100..$c127 with screen codes; SYS 49152 copies to $c140..$c167.
// Screen codes, not PETSCII. No VIC-II state is changed. X and A clobbered.
* = $c000
    ldx #0
copy:
    lda $c100,x
    sta $c140,x
    inx
    cpx #40
    bne copy
    rts
