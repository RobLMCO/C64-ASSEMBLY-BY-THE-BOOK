// B17, PDF 10 / printed 8. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Fragment; addresses and RTS supplied by test harness.

*=$c000
.label RISULTATO=$c100
.label EXTRA=$c102
clc
lda RISULTATO
adc EXTRA
sta RISULTATO
lda RISULTATO+1
adc EXTRA+1
sta RISULTATO+1
rts // fixture return
