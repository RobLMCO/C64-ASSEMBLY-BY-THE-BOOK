// B18, owner-provided PDF. Correction to PDF p.279 line 187: use secondary address zero for relocated LOAD. 14 bytes (two more than original); adapt host storage before installing.
* = $02b3
lda #0
sta $b9
ldx $fb
ldy $fc
jsr $ffd5
sta $fd
rts
