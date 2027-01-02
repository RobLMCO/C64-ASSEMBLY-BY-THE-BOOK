// B20: SUPER Pascal Compiler and Software Development System (1986), PDF 202–212 (printed 194–204)
// Owner-supplied PDF; Candidate correction: bounded color fill, high counter on line wrap, reverse common cleanup, second-coordinate return depth. Prevalidate second endpoint before first plot; original staircase rasterization retained.
*=$c000
.const STKPOI=$2e
.const CPUPORT=$0001
.const VIDCTR=$d000
.const BITMAP=$2000
.const COLRAM=$0800
.const TMPMOD=$ff01
.const TMPPOI=$ff02
.const PLFLG=$ff03
.const TMP=STKPOI+4
.const XKOR=STKPOI+6
.const YKOR=STKPOI+8
.const COLOR=STKPOI+9
.const XKOR1=STKPOI+34
.const ZW=STKPOI+36
.const ZA=STKPOI+37
.const MSK=STKPOI+38
.const DIF0=STKPOI+39
.const DIF1=STKPOI+40
.const DIF2=STKPOI+41
.const DIF3=STKPOI+42
.const DIF4=STKPOI+43
.const DIF5=STKPOI+44
.const YKOR1=STKPOI+45
START: lda #1
ora CPUPORT
sta CPUPORT
ldy #8
lda (STKPOI),y
asl
tax
lda SPRGTAB,x
sta TMP
lda SPRGTAB+1,x
sta TMP+1
jmp (TMP)
SPRGTAB: .word GRAPHIN, GRAPHOUT, GCLEAR, COLCLEAR, DOT_ON, DOT_OFF, LINESET, LINECLR, REVERS
GRAPHIN: lda VIDCTR+17
sta TMPMOD
lda VIDCTR+24
sta TMPPOI
lda #$3b
sta VIDCTR+17
lda #$28
sta VIDCTR+24
jmp EXIT
GRAPHOUT: lda TMPMOD
sta VIDCTR+17
lda TMPPOI
sta VIDCTR+24
EXIT: lda #$fc
and CPUPORT
sta CPUPORT
clc
lda #9
adc STKPOI
sta STKPOI
bcc EXIT0
inc STKPOI+1
EXIT0: rts
GCLEAR: lda #>BITMAP
sta TMP+1
ldy #<BITMAP
sty TMP
ldx #$20
tya
GCLEAR1: sta (TMP),y
iny
bne GCLEAR1
inc TMP+1
dex
bne GCLEAR1
jmp EXIT
COLCLEAR: dey
dey
lda (STKPOI),y
asl
asl
asl
asl
sta COLOR
dey
dey
lda (STKPOI),y
and #$0f
ora COLOR
ldx #<COLRAM
stx TMP
ldx #>COLRAM
stx TMP+1
ldy #0
ldx #3
COLCL0: sta (TMP),y
iny
bne COLCL0
inc TMP+1
dex
bne COLCL0
COLCL1: sta (TMP),y
iny
cpy #$e8
bne COLCL1
jmp EXIT
DOT_OFF: jsr SET0
jmp EXIT
DOT_ON: jsr SET1
jmp EXIT
SET0: ldx #$80
.byte $2c
SET1: ldx #0
stx PLFLG
jsr TESTCOR
jsr HPOSN
jmp PLOT
PLOT: ldy #0
lda MSK
bit PLFLG
bpl PLOT0
eor #$ff
and (TMP),y
.byte $2c
PLOT0: ora (TMP),y
sta (TMP),y
rts
TEST_X_Y: jsr TESTCOR
rts
TESTCOR: dey
lda (STKPOI),y
sta XKOR+1
dey
cmp #1
bcc TEST1
bne IGNOR
lda #$3f
cmp (STKPOI),y
bcc IGNOR
TEST1: lda (STKPOI),y
sta XKOR
dey
lda (STKPOI),y
bne IGNOR
dey
lda (STKPOI),y
cmp #200
bcs IGNOR
sta YKOR
rts
IGNOR: pla
pla
pla
pla
jmp EXIT
HPOSN: and #7
sta TMP
lda XKOR+1
sta TMP+1
lda YKOR
lsr
lsr
lsr
tax
lda XKOR
and #$f8
clc
adc TMP
bcc HPOSN0
inc TMP+1
HPOSN0: clc
adc LOWTAB,x
sta TMP
lda TMP+1
adc HIGHTAB,x
adc #>BITMAP
sta TMP+1
lda XKOR
and #7
tax
lda BITTAB,x
sta MSK
rts
LINECLR: ldy #4
jsr TEST_X_Y
ldy #8
jsr SET0
jmp LINE0
LINESET: ldy #4
jsr TEST_X_Y
ldy #8
jsr SET1
LINE0: lda YKOR
sta YKOR1
lda XKOR
sta XKOR1
lda XKOR+1
sta XKOR1+1
ldy #4
jsr TEST_X_Y
lda XKOR
ldx XKOR+1
ldy YKOR
pha
lda XKOR1+1
lsr
lda XKOR1
ror
lsr
lsr
sta ZW
pla
pha
sec
// Printed non-starred zero-page operands use absolute addressing.
.byte $ed
.word XKOR1
pha
txa
.byte $ed
.word XKOR1+1
sta DIF3
bcs LINE3
pla
eor #$ff
adc #1
pha
lda #0
sbc DIF3
LINE3: sta DIF1
sta DIF5
pla
sta DIF0
sta DIF4
pla
sta XKOR1
stx XKOR1+1
tya
clc
sbc YKOR1
bcc LINE4
eor #$ff
adc #$fe
LINE4: sta DIF2
sty YKOR1
ror DIF3
sec
sbc DIF0
tax
lda #$ff
sbc DIF1
sta ZA
ldy ZW
bcs LINE5
LINE1: asl
jsr R_L
sec
LINE5: lda DIF4
adc DIF2
sta DIF4
lda DIF5
sbc #0
LINE2: sta DIF5
sty ZW
jsr PLOT
inx
bne LINE6
inc ZA
bne LINE6
jmp EXIT
LINE6: lda DIF3
bcs LINE1
jsr U_O
clc
lda DIF4
adc DIF0
sta DIF4
lda DIF5
adc DIF1
bvc LINE2
SETCELL: inc TMP
bne SETCELL0
inc TMP+1
SETCELL0: lda TMP
and #7
bne SETCELL2
inc TMP+1
lda #$38
SETCELL1: clc
adc TMP
sta TMP
bcc SETCELL2
inc TMP+1
SETCELL2: rts
U_O: bmi SETCELL
TOPCELL: lda TMP
bne TOPCELL0
dec TMP+1
TOPCELL0: dec TMP
and #7
bne SETCELL2
dec TMP+1
dec TMP+1
lda #$c8
bne SETCELL1
RGHCELL: lsr MSK
bcc RGHCELL2
ror MSK
iny
lda #8
RGHCELL1: clc
adc TMP
sta TMP
bcc RGHCELL2
inc TMP+1
RGHCELL2: rts
R_L: bpl RGHCELL
LINKS: asl MSK
bcc RGHCELL2
rol MSK
dec TMP+1
lda #$f8
bne RGHCELL1
REVERS: ldy #0
lda #>BITMAP
sty TMP
sta TMP+1
ldx #$20
REVERS1: lda (TMP),y
eor #$ff
sta (TMP),y
iny
bne REVERS1
inc TMP+1
dex
bne REVERS1
jmp EXIT
LOWTAB: .byte $00,$40,$80,$c0,$00,$40,$80,$c0,$00,$40,$80,$c0,$00,$40,$80,$c0,$00,$40,$80,$c0,$00,$40,$80,$c0,$00
HIGHTAB: .byte $00,$01,$02,$03,$05,$06,$07,$08,$0a,$0b,$0c,$0d,$0f,$10,$11,$12,$14,$15,$16,$17,$19,$1a,$1b,$1c,$1e
BITTAB: .byte 128,64,32,16,8,4,2,1
