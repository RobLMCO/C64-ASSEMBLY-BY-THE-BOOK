// B18, printed p.47 / PDF p.55, DATA lines 70–240 (owner-provided PDF).
// Original mnemonic transcription; external host must expose character ROM and disable interrupts.
* = $c000
lda #0
sta $fb
sta $fd
lda #$d0
sta $fc
lda #$f0
sta $fe
ldx #16
loop: ldy #0
loop1: lda ($fb),y
sta ($fd),y
dey
bne loop1
inc $fc
inc $fe
dex
bne loop
rts
