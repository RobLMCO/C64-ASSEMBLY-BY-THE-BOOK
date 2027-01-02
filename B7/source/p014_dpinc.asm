// Commodore, The Commodore 64 Macro Assembler Development System (1982), printed p. 14 / PDF p. 22.
// Macro converted to Kick syntax; address and RTS harness added.
*=$c000
.macro DPINC(count) {
    inc count
    bne done
    inc count+1
done:
}
// Test fixture uses $c100 as COUNT.
:DPINC($c100)
rts // harness
