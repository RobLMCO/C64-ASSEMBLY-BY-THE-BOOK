// B18, owner-provided PDF. Printed p.271 / PDF p.279 line 187; 12 byte mnemonic transcription. OPEN may leave $b9 nonzero, retaining embedded address.
* = $02b3
lda #0
ldx $fb
ldy $fc
jsr $ffd5
sta $fd
rts
