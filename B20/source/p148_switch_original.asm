// B20: SUPER Pascal Compiler and Software Development System (1986), PDF 148–149 (printed 140–141)
// Owner-supplied PDF; Printed source has $D0000+17; explicitly truncate to 16 bits to preserve erroneous $0011 operand and absolute addressing.
*=$0800
.const CPUPORT=1
.const VICREG17=($d0000+17)&$ffff
.const MARKER=$ff00
START: ldy #0
sty MARKER
LOOP0: jsr SWITCH
dec MARKER
LOOP1: jsr DUMMY
dex
bne LOOP1
dey
bne LOOP1
jmp LOOP0
SWITCH: lda CPUPORT
ora #1
sta CPUPORT
// Unstarred addresses in Super Pascal use absolute addressing.
.byte $ad
.word VICREG17
eor #$10
.byte $8d
.word VICREG17
lda CPUPORT
and #$fc
sta CPUPORT
DUMMY: rts
