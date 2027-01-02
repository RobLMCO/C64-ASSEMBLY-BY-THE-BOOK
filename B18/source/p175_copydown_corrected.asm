// B18, printed pp.175,177–178 / PDF pp.183,185–186 (owner-provided PDF).
// Correction: defer switching character ROM into CPU memory until after reading VIC/CIA destination registers. Relative loop offsets unchanged.
* = $c000
.byte $78,$ad,$0e,$dc,$29,$fe,$8d,$0e,$dc,$ad,$18,$d0
.byte $29,$0e,$0a,$0a,$85,$a7,$a9,$d0,$85,$fc,$ad,$00
.byte $dd,$29,$03,$49,$03,$0a,$0a,$0a,$0a,$0a,$0a,$05
.byte $a7,$85,$fe,$a5,$01,$29,$fb,$85,$01,$a9,$00,$85
.byte $fb,$85,$fd,$a8,$a2,$08,$b1,$fb,$91,$fd,$c8,$d0
.byte $f9,$e6,$fc,$e6,$fe,$ca,$d0,$f2,$a5,$01,$09,$04
.byte $85,$01,$ad,$0e,$dc,$09,$01,$8d,$0e,$dc,$58,$60
