// Lothar Englisch, Assembler/Monitor 64 (1984), printed pp. 46–48 / PDF pp. 50–52.
// Original callback, built at $c000; host supplies assembler buffer and preopens logical file 1. ADC #-10 expressed as $f6.
*=$c000
.label LENGTH=$4e
.label OP=$4b
.label ADDR=$56
.label OBJBUF=$15b
.label CHKOUT=$ffc9
.label CLRCH=$ffcc
.label PRINT=$ffd2
.label CLOSE=$ffc3
.label LF=1
lda LENGTH
cmp #$c0
beq CLOSEF
ldx #LF
jsr CHKOUT
ldx #0
lda LENGTH
cmp #$80
beq STARTADDR
OUT:
lda OP,x
OUT1:
jsr WROB
cpx LENGTH
beq EX1
inx
cpx #3
bcc OUT
lda OBJBUF-3,x
jmp OUT1
EX1:
jmp CLRCH
CLOSEF:
lda #LF
jmp CLOSE
STARTADDR:
lda ADDR
jsr WROB
lda ADDR+1
jsr WROB
jmp CLRCH
WROB:
pha
lsr
lsr
lsr
lsr
jsr ASCII
pla
and #%1111
ASCII:
clc
adc #$f6
bcc ASC1
adc #6
ASC1:
adc #$3a
jmp PRINT
