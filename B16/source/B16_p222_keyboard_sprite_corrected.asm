// B16: Robert Camp, Creating Arcade Games on the Commodore 64 (1984).
// Separate caller-side correction; SYS 954 clears stale fire status at $033C, then enters original. Reserve eight extra bytes; not compatible with optional speed extension at same address.
// Reconstructed from printed BASIC DATA (not author mnemonic source).
* = $033e
.byte $a5,$c5,$c5,$fb,$d0,$04,$ce,$01,$d0,$60,$c5,$fc
.byte $d0,$04,$ee,$01,$d0,$60,$c5,$fd,$d0,$26,$ad,$00
.byte $d0,$d0,$1d,$ad,$10,$d0,$29,$01,$d0,$0e,$ad,$10
.byte $d0,$09,$01,$8d,$10,$d0,$a9,$50,$8d,$00,$d0,$60
.byte $ad,$10,$d0,$29,$fe,$8d,$10,$d0,$ce,$00,$d0,$60
.byte $c5,$fe,$d0,$2a,$ee,$00,$d0,$f0,$1c,$a9,$50,$cd
.byte $00,$d0,$d0,$14,$ad,$10,$d0,$29,$01,$f0,$0d,$ad
.byte $10,$d0,$29,$fe,$8d,$10,$d0,$a9,$00,$8d,$00,$d0
.byte $60,$ad,$10,$d0,$09,$01,$8d,$10,$d0,$60,$c5,$50
.byte $d0,$06,$a9,$01,$8d,$3c,$03,$60,$a9,$00,$8d,$3c
.byte $03,$60,$ea,$ea

corrected_entry:
 lda #0
 sta $033c
 jmp $033e
