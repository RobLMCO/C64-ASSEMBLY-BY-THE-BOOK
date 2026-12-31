// Independent raster-line demo for B5 chapter 7, printed p33.
// SYS 49152 from normal C64 BASIC, standard VIC-II raster.
// Change border at line $60 for a single raster line, then restore.
// Needs actual hardware/emulator to observe timing; no interrupt hooks.
* = $c000
    lda $d020
    pha
waitStart:
    lda $d011
    bmi waitStart
    lda $d012
    cmp #$60
    bne waitStart
    lda #$06
    sta $d020
waitEnd:
    lda $d012
    cmp #$60
    beq waitEnd
    pla
    sta $d020
    rts
