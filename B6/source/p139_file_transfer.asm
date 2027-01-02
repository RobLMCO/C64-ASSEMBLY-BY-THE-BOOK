// Jim Butterfield, Machine Language for Commodore Machines, printed pp. 139–140 / PDF pp. 152–153.
// Book source, transcribed for Kick Assembler. SYS 2560. Host must open channels 1 and 2, reserve $0a00–$0a1e, initialize status, and close channels. Printed BASIC host filename variable defect is separate.
*=$0a00
loop:
ldx #$01
jsr $ffc6
jsr $ffe4
ldx $90
php
pha
jsr $ffcc
ldx #$02
jsr $ffc9
pla
jsr $ffd2
jsr $ffcc
plp
beq loop
rts
