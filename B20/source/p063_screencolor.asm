// B20: SUPER Pascal Compiler and Software Development System (1986), PDF 63 (printed 55)
// Owner-supplied PDF; Pascal body relocated to $C000 with documented STKPOI; directives translated.
*=$c000
.const CPUPORT=$01
.const SCREE_RG=$d020
.const STKPOI=$2e
sei
lda CPUPORT
ora #3
sta CPUPORT
ldy #0
lda (STKPOI),y
sta SCREE_RG
lda CPUPORT
and #$fc
sta CPUPORT
cli
inc STKPOI
bne EXIT
inc STKPOI+1
EXIT: rts
