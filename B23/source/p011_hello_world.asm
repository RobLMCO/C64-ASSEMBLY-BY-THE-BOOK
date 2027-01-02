// B23, PDF 11 / printed 10. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Buddy temporary labels and .ASC translated. BASIC launch command not included.

*=10000
.label PRINT=$ffd2
ldx #0
loop:
lda MESSAGE,x
jsr PRINT
inx
cpx #MESSAGELEN
bne loop
rts
MESSAGE:
.byte $48,$45,$4c,$4c,$4f,$20,$57,$4f,$52,$4c,$44
.label MESSAGELEN=*-MESSAGE
