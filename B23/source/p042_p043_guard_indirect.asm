// B23, PDF 42-43 / printed 41-42. Owner-supplied PDF; Kick Assembler 5.25 syntax.
// Original instruction logic except explicitly identified fixture or correction.
// Original conditional guard transcribed twice in distinct fixture locations; targets and markers are fixture data.

*=$c000
jmp (INDIRECT)
*=$c0ff // fixture: page-boundary candidate
.if (((*+1)&$ff)==0) {
nop
}
INDIRECT:
.word DESTINATION
DESTINATION:
lda #$7b // fixture marker
rts

*=$c120 // fixture: second invocation, identical guard logic
jmp (INDIRECT2)
*=$c1fd // fixture: nonboundary candidate
.if (((*+1)&$ff)==0) {
nop
}
INDIRECT2:
.word DESTINATION2
DESTINATION2:
lda #$8c // fixture marker
rts
