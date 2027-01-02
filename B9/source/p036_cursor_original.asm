// Lothar Englisch, Assembler/Monitor 64 (1984), printed pp. 36–39 / PDF pp. 40–43.
// Original swapped cursor stores retained; output character bytes explicit.
*=$c000
.label SETCRSR=$e56c
.label STROUT=$ab1e
.macro CURSOR(line,col) {
    ldx #col
    ldy #line
    stx $d6
    sty $d3
    jsr SETCRSR
}
.macro PRTSTR(txt) {
    lda #<txt
    ldy #>txt
    jsr STROUT
}
:CURSOR(10,10)
:PRTSTR(TEXT1)
:CURSOR(0,20)
:PRTSTR(TEXT2)
rts
TEXT1:
.byte $54,$45,$58,$54,$20,$4c,$49,$4e,$45,$20,$23,$20,$31,$00
TEXT2:
.byte $54,$45,$58,$54,$20,$4c,$49,$4e,$45,$20,$23,$20,$32,$00
