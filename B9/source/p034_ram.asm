// Lothar Englisch, Assembler/Monitor 64 (1984), printed p. 34 / PDF p. 38.
// Macro body with fixture RTS. Disables interrupts and maps BASIC ROM out; restore $01 and interrupt state before returning to BASIC.
*=$c000
sei
lda $01
and #%11111110
sta $01
rts // harness
