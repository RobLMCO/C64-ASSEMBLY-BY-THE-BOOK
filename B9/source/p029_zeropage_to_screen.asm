// Lothar Englisch, Assembler/Monitor 64 (1984), printed pp. 29–30 / PDF pp. 33–34.
// Original addresses and instruction order.
*=$c000
.label LINE=10
.label SCRMEM=$400
.label CLRMEM=$d800
.label COLOR=1
ldx #0
LOOP:
lda $00,x
sta SCRMEM+(40*LINE),x
lda #COLOR
sta CLRMEM+(40*LINE),x
inx
bne LOOP
rts
