// Commodore, The Commodore 64 Macro Assembler Development System (1982), printed p. 16 / PDF p. 24.
// Corrected BCC for unsigned less-than. Same harness.
*=$c000
// One literal-operand expansion of LSS; $20 is a fixture argument.
cmp #$20
bcc exit
lda #0 // harness, no branch
rts
exit:
lda #1 // harness, branch taken
rts
