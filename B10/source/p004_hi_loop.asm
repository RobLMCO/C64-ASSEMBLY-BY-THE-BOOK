// Terry Peterson, HESMON 64 (1982 copyright; 20-page alternate scan), printed pp. 3–4 / alternate PDF pp. 4–5 (18-page scan PDF pp. 3–4).
// Original replacement at $120b; initialize A=$48 X=$49 Y=$2e, interrupt with monitor.
*=$1200
start:
jsr $ffd2
txa
jsr $ffd2
tya
jsr $ffd2
lda #$48
jmp start
