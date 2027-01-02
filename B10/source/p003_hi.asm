// Terry Peterson, HESMON 64 (1982 copyright; 20-page alternate scan), printed p. 3 / alternate PDF p. 4 (18-page scan PDF p. 3).
// Initialize A=$48 X=$49 Y=$2e in monitor. BRK not executed in VICE test.
*=$1200
start:
jsr $ffd2
txa
jsr $ffd2
tya
jsr $ffd2
brk
