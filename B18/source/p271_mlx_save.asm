// B18, owner-provided PDF. Printed p.271 / PDF p.279 line 185; 12 byte mnemonic transcription. Host must open file and set $fb/$fc=start, $fe/$ff=end exclusive.
* = $02a7
lda #$fb
ldx $fe
ldy $ff
jsr $ffd8
sta $fd
rts
