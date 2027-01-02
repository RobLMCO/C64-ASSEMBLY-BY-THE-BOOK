// Jim Butterfield, Machine Language for Commodore Machines, printed pp. 132–133 / PDF pp. 145–146.
// Book source, transcribed for Kick Assembler. Original accumulator seed is zero; retained as printed.
*=$033c
ldx #$00
lda #$00
loop:
and $17e0,x
inx
cpx #$64
bcc loop
rts
