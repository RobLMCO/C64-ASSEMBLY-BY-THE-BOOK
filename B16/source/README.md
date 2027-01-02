# B16 — Creating Arcade Games on the Commodore 64 (Robert Camp, 1984)

These .asm files reproduce the eleven known native machine-language DATA payloads and variants from the owner's scan, SHA-256 `08d6064bac2ebd2a0823303b98c5ed5c86c7ecf1a1a29f951857a5d29d0f5298`. They are Kick Assembler byte-directive reconstructions of printed object bytes, not invented mnemonic listings. The original BASIC loaders, graphics and complete games are separate. The repository owner confirmed redistribution permission. No new license is asserted over the book.

Build an individual file with `java -jar KickAss.jar B16_*.asm -o output.prg` (replace the wildcard by one filename). Load the resulting PRG at its encoded address; use the specified SYS and the appropriate documented host initialization. Do not load all the overlapping cassette-buffer routines together. Two separately identified corrected entry points reserve eight additional bytes after the original; the original SYS remains unchanged.

## Fresh checks — Kick Assembler 5.25, PAL VICE x64sc 3.9, 2027-01-02

All 13 files assembled, and their load addresses and payload bytes matched the visual transcriptions. The two corrections passed targeted tests. The original results are 8 scoped passes, 2 discrepancies (stale fire flags), 1 partial.

| Source | Printed / PDF pages | Bytes | Result |
|---|---|---:|---|
| [Keyboard character, original](B16_p215_keyboard_character_original.asm) | 215 / 223 | 96 | DISCREPANCY: up/right output pairs 00/28 and 28/00, but prior fire state 01 persists; idle resets it. |
| [Keyboard character, corrected](B16_p215_keyboard_character_corrected.asm) | 215 / 223 | 104 | PASS: SYS 927 preserves movement, clears stale flag for either direction, sets it for fire. |
| [Fast keyboard character](B16_p218_fast_keyboard_character.asm) | 218–219 / 226–227 | 181 | PASS: pointer $04FF moves to $04D7/$0527/$04FE/$0500 with respective keys, and draw cell verified. |
| [Joystick character](B16_p220_joystick_character.asm) | 220–221 / 228–229 | 146 | PASS: up/down/left/right, diagonal up-left (-41), fire and idle fixtures. |
| [Keyboard sprite, original](B16_p222_keyboard_sprite_original.asm) | 222–223 / 230–231 | 124 | DISCREPANCY: up and right/seam work, fire flag remains 01 after direction input. |
| [Keyboard sprite, corrected](B16_p222_keyboard_sprite_corrected.asm) | 222–223 / 230–231 | 132 | PASS: SYS 954 clears stale flag, retains direction and 255→256 seam, sets fire on requested key. This entry overlaps the alternative speed-extension entry; do not combine. |
| [Keyboard sprite speed](B16_p224_keyboard_sprite_speed.asm) | 224 / 232 | 137 | PASS: X $40→$44/$43/$42 at SYS 954/957/960. |
| [Joystick sprite](B16_p225_joystick_sprite.asm) | 225 / 233 | 109 | PASS: four directions, diagonal, idle with synthetic active-low CIA inputs; fire handled separately by host. |
| [Joystick sprite speed](B16_p227_joystick_sprite_speed.asm) | 226–227 / 234–235 | 122 | PASS: X $40→$44/$43/$42 at SYS 937/940/943. |
| [Two-sprite IRQ (Gregg Peele)](B16_p227_two_sprite_irq.asm) | 227–229 / 235–237 | 515 | PASS: printed sum 71433; actual IRQ entries $C034 16,423 cycles apart, return $EA31 with stack pointer $ED unchanged; sprites moved from 125/125 to opposing Y then opposing X, mask 03 and pointers C0/C1. |
| [Paddle reader](B16_p231_paddle_reader.asm) | 231 / 239 | 64 | PARTIAL: returns and restores CIA DDRA $2F; all unconnected analog results FF. Physical controller range not tested. |
| [Magneto character](B16_p330_magneto_character.asm) | 330 / 338 | 181 | PASS: upward movement held at $04A0, down to $04C8 with previous cell erased and new cell drawn. Full BASIC game not tested. |
| [Automatic Proofreader](B16_p352_automatic_proofreader.asm) | 352–353 / 360–361 | 133 | PASS: printed sum 17539; actual typed SYS 886 installs $0396, original vector $F157 preserved. Typed test line 10 A=1 gave reverse-video checksum 16, accumulator reset 0. |

The 2027-01-01 private-source checks in [the book index](../INDEX.md) include additional movement/IRQ boundary fixtures and seven separate BASIC-host checks. The optional printed joystick fire condition on p.225 should check bit 4 **clear**, not set; this is a host documentation issue rather than a native source defect. No physical joystick/paddle test or complete BASIC game is claimed.
