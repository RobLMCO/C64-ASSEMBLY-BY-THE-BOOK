// Jim Butterfield, Machine Language for Commodore Machines, printed pp. 32–33 / PDF pp. 45–46.
// Book source, transcribed for Kick Assembler. SYS 828; data is printed in hexadecimal.
*=$033c
ldx #$00
loop:
lda $034a,x
jsr $ffd2
inx
cpx #$06
bne loop
rts
.byte $48,$45,$4c,$4c,$4f,$0d
