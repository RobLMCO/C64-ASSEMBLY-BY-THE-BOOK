// B18, owner-provided PDF. Printed pp.38–40 / PDF pp.46–48; exact 305 DATA bytes and original patch table in comments, no stock ROM. Host copies its own BASIC ROM into underlying RAM, applies patches, banks out BASIC ($01=54). Total checksum 39040.
* = $c400
.byte $20,$18,$c4,$8a,$0a,$aa,$4c,$3d,$a4,$50,$46,$53
.byte $20,$9e,$b7,$e0,$01,$90,$05,$f0,$13,$4c,$48,$b2
.byte $a9,$1b,$8d,$11,$d0,$a9,$15,$8d,$18,$d0,$a9,$97
.byte $8d,$00,$dd,$60,$a9,$3b,$8d,$11,$d0,$a9,$08,$8d
.byte $18,$d0,$a9,$94,$d0,$ee,$a2,$20,$a9,$e0,$85,$fc
.byte $a0,$00,$84,$fb,$98,$91,$fb,$c8,$d0,$fb,$e6,$fc
.byte $ca,$d0,$f6,$60,$20,$7b,$c4,$8a,$0a,$0a,$0a,$0a
.byte $85,$02,$20,$fd,$ae,$20,$7b,$c4,$8a,$05,$02,$a0
.byte $c0,$84,$fc,$a0,$00,$84,$fb,$a2,$02,$91,$fb,$c8
.byte $d0,$fb,$e6,$fc,$ca,$10,$f6,$91,$fb,$c8,$c0,$e8
.byte $90,$f9,$60,$20,$9e,$b7,$e0,$10,$b0,$11,$60,$20
.byte $eb,$b7,$86,$02,$a9,$c7,$38,$e5,$02,$85,$02,$c9
.byte $c8,$90,$03,$4c,$48,$b2,$a5,$15,$f0,$0a,$c9,$01
.byte $d0,$f5,$a5,$14,$c9,$40,$b0,$ef,$a9,$00,$85,$fb
.byte $a9,$e0,$85,$fc,$a5,$14,$29,$f8,$18,$65,$fb,$85
.byte $fb,$a5,$15,$65,$fc,$85,$fc,$a5,$02,$29,$07,$18
.byte $65,$fb,$85,$fb,$90,$02,$e6,$fc,$a5,$02,$4a,$4a
.byte $4a,$0a,$aa,$bd,$f7,$c4,$18,$65,$fb,$85,$fb,$bd
.byte $f8,$c4,$65,$fc,$85,$fc,$a5,$14,$29,$07,$aa,$a0
.byte $00,$78,$a9,$34,$85,$01,$b1,$fb,$1d,$29,$c5,$91
.byte $fb,$a9,$36,$85,$01,$58,$60,$00,$00,$40,$01,$80
.byte $02,$c0,$03,$00,$05,$40,$06,$80,$07,$c0,$08,$00
.byte $0a,$40,$0b,$80,$0c,$c0,$0d,$00,$0f,$40,$10,$80
.byte $11,$c0,$12,$00,$14,$40,$15,$80,$16,$c0,$17,$00
.byte $19,$40,$1a,$80,$1b,$c0,$1c,$00,$1e,$80,$40,$20
.byte $10,$08,$04,$02,$01

// Original BASIC ROM-in-RAM patches (address: decimal bytes):
// $a0be: 72,85,197
// $a01c: 75,196
// $a0e5: 80,76,79,212
// $a030: 130,196
// $a109: 87,73,80,197
// $a040: 53,196
// $a0f1: 83,67,82,69,69,206
// $a036: 11,196
// $a43a: 76,0,196
