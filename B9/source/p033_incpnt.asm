// Lothar Englisch, Assembler/Monitor 64 (1984), printed pp. 32–34 / PDF pp. 36–38.
// Macro translated to Kick; POINTER fixture at $fb, RTS added.
*=$c000
.macro INC_PNT(count) {
    inc count
    bne done
    inc count+1
done:
}
// Test fixture uses $fb as POINTER.
:INC_PNT($fb)
rts // harness
