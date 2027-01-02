// B16: Robert Camp, Creating Arcade Games on the Commodore 64 (1984).
// Separate caller-side correction; SYS 927 instead of 831 clears stale fire status at $033E, then enters original. Reserve eight extra bytes after original; no change to original payload.
// Reconstructed from printed BASIC DATA (not author mnemonic source).
* = $033f
.byte $a5,$c5,$c5,$fb,$d0,$0d,$a9,$00,$8d,$3c,$03,$a9
.byte $28,$8d,$3d,$03,$60,$ea,$ea,$c5,$fc,$d0,$0d,$a9
.byte $01,$8d,$3c,$03,$a9,$00,$8d,$3d,$03,$60,$ea,$ea
.byte $c5,$fd,$d0,$0d,$a9,$00,$8d,$3c,$03,$a9,$01,$8d
.byte $3d,$03,$60,$ea,$ea,$c5,$fe,$d0,$0d,$a9,$28,$8d
.byte $3c,$03,$a9,$00,$8d,$3d,$03,$60,$ea,$ea,$c5,$50
.byte $d0,$08,$a9,$01,$8d,$3e,$03,$60,$ea,$ea,$a9,$00
.byte $8d,$3c,$03,$8d,$3d,$03,$8d,$3e,$03,$60,$ea,$ea

corrected_entry:
 lda #0
 sta $033e
 jmp $033f
