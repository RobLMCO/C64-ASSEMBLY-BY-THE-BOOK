// B20: SUPER Pascal Compiler and Software Development System (1986), PDF 183–184 (printed 175–176)
// Owner-supplied PDF; Pascal body placed at $C000 with documented STKPOI; original early exit retained.
*=$c000
.const STKPOI=$2e
.const POI=STKPOI+4
.const HBAS=STKPOI+6
.const TEMP=STKPOI+8
START: ldy #4
LOOP: lda (STKPOI),y
sta POI-1,y
dey
bne LOOP
lda (HBAS),y
sta TEMP
sec
lda (POI),y
sbc TEMP
bcc EXIT
sbc (STKPOI),y
bcc EXIT
sta TEMP+1
clc
lda (STKPOI),y
tax
adc POI
sta POI
bcc LOOP1
inc POI+1
LOOP1: ldy TEMP
inx
LOOP2: lda (POI),y
cmp (HBAS),y
bne INCTEST
dey
bne LOOP2
beq EXIT
INCTEST: inc POI
bne INCTEST1
inc POI+1
INCTEST1: dec TEMP+1
bpl LOOP1
ldx #0
EXIT: txa
ldy #5
sta (STKPOI),y
tya
clc
adc STKPOI
sta STKPOI
bcc EXIT1
inc STKPOI+1
EXIT1: rts
