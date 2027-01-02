// B16: Robert Camp, Creating Arcade Games on the Commodore 64 (1984).
// Gregg Peele, Program 8-19, printed pp.227–229 / PDF 235–237. Source checksum 71433 matched; 256 sentinel excluded. SYS 49152 installs IRQ; host selects sprite colors at 49228/49233 and supplies sprite bitmap at $3000.
// Reconstructed from printed BASIC DATA (not author mnemonic source).
* = $c000
.byte $a9,$7d,$8d,$e0,$cf,$a9,$00,$8d,$e1,$cf,$a9,$7d
.byte $8d,$e2,$cf,$a9,$00,$8d,$e3,$cf,$a9,$7d,$8d,$00
.byte $d0,$8d,$01,$d0,$8d,$02,$d0,$8d,$03,$d0,$a9,$00
.byte $8d,$10,$d0,$78,$a9,$34,$8d,$14,$03,$a9,$c0,$8d
.byte $15,$03,$58,$60,$a2,$00,$20,$41,$c0,$a2,$01,$20
.byte $41,$c0,$4c,$31,$ea,$a9,$03,$8d,$15,$d0,$a9,$c0
.byte $8d,$f8,$07,$a9,$01,$8d,$27,$d0,$a9,$02,$8d,$28
.byte $d0,$a9,$c1,$8d,$f9,$07,$bd,$00,$dc,$29,$0f,$9d
.byte $e4,$cf,$38,$a9,$0f,$fd,$e4,$cf,$9d,$e8,$cf,$a0
.byte $00,$c8,$98,$dd,$e8,$cf,$d0,$f9,$e0,$01,$d0,$02
.byte $a2,$02,$98,$0a,$a8,$b9,$87,$c0,$48,$b9,$86,$c0
.byte $48,$60,$01,$c2,$d5,$c1,$d9,$c1,$01,$c2,$e1,$c1
.byte $e5,$c1,$ec,$c1,$01,$c2,$dd,$c1,$fa,$c1,$f3,$c1
.byte $01,$c2,$a9,$32,$dd,$01,$d0,$b0,$0c,$bd,$01,$d0
.byte $38,$bd,$01,$d0,$e9,$01,$9d,$01,$d0,$60,$a9,$e5
.byte $dd,$01,$d0,$90,$0c,$bd,$01,$d0,$18,$bd,$01,$d0
.byte $69,$01,$9d,$01,$d0,$60,$38,$bd,$e0,$cf,$e9,$41
.byte $9d,$e4,$cf,$bd,$e1,$cf,$e9,$01,$1d,$e4,$cf,$90
.byte $0d,$a9,$41,$9d,$e0,$cf,$a9,$01,$9d,$e1,$cf,$4c
.byte $f7,$c0,$18,$bd,$e0,$cf,$69,$01,$9d,$e0,$cf,$bd
.byte $e1,$cf,$69,$00,$9d,$e1,$cf,$38,$bd,$e0,$cf,$e9
.byte $00,$9d,$e4,$cf,$bd,$e1,$cf,$e9,$01,$1d,$e4,$cf
.byte $90,$13,$e0,$02,$f0,$22,$ad,$10,$d0,$09,$01,$8d
.byte $10,$d0,$bd,$e0,$cf,$9d,$00,$d0,$60,$e0,$02,$f0
.byte $1e,$ad,$10,$d0,$29,$fe,$8d,$10,$d0,$bd,$e0,$cf
.byte $9d,$00,$d0,$60,$ad,$10,$d0,$09,$02,$8d,$10,$d0
.byte $bd,$e0,$cf,$9d,$00,$d0,$60,$ad,$10,$d0,$29,$fd
.byte $8d,$10,$d0,$bd,$e0,$cf,$9d,$00,$d0,$60,$38,$bd
.byte $e0,$cf,$e9,$19,$9d,$e4,$cf,$bd,$e1,$cf,$e9,$00
.byte $1d,$e4,$cf,$b0,$0d,$a9,$18,$9d,$e0,$cf,$a9,$00
.byte $9d,$e1,$cf,$4c,$7f,$c1,$38,$bd,$e0,$cf,$e9,$01
.byte $9d,$e0,$cf,$bd,$e1,$cf,$e9,$00,$9d,$e1,$cf,$38
.byte $bd,$e0,$cf,$e9,$00,$9d,$e4,$cf,$bd,$e1,$cf,$e9
.byte $01,$1d,$e4,$cf,$90,$13,$e0,$02,$f0,$22,$ad,$10
.byte $d0,$09,$01,$8d,$10,$d0,$bd,$e0,$cf,$9d,$00,$d0
.byte $60,$e0,$02,$f0,$1e,$ad,$10,$d0,$29,$fe,$8d,$10
.byte $d0,$bd,$e0,$cf,$9d,$00,$d0,$60,$ad,$10,$d0,$09
.byte $02,$8d,$10,$d0,$bd,$e0,$cf,$9d,$00,$d0,$60,$ad
.byte $10,$d0,$29,$fd,$8d,$10,$d0,$bd,$e0,$cf,$9d,$00
.byte $d0,$60,$20,$9e,$c0,$60,$20,$b2,$c0,$60,$20,$c6
.byte $c0,$60,$20,$4e,$c1,$60,$20,$9e,$c0,$20,$4e,$c1
.byte $60,$20,$b2,$c0,$20,$4e,$c1,$60,$20,$b2,$c0,$20
.byte $c6,$c0,$60,$20,$9e,$c0,$20,$c6,$c0,$60,$60
