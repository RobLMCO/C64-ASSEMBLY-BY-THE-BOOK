// Jim Butterfield, Machine Language for Commodore Machines, printed pp. 132–133 / PDF pp. 145–146.
// Book source, transcribed for Kick Assembler. Corrected variant: seed $ff so bitwise AND reduction is not always zero.
*=$033c
ldx #$00
lda #$ff
loop:
and $17e0,x
inx
cpx #$64
bcc loop
rts
