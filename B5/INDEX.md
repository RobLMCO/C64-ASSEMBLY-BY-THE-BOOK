# B5: Commodore 64 Assembly Language Arcade Game Programming — Steve Bress (1985)

Source: first edition/printing, TAB Books; 276 PDF pages. All 31 Appendix C listing identifiers and file types were checked against its file table (printed pages 119–120). Page anchors come from numbered listing captions; binary files are indexed only, not distributed. No proprietary game code, graphics, music or binary data are copied.

| Listing | Source identifier | Format | PDF page | Printed page |
|---|---|---|---|---|
| C-1 | MACLIB | SRC | 131 | 121 |
| C-2 | SYSDEF | SRC | 141 | 131 |
| C-3 | INTER-DEMO | SRC | 142 | 132 |
| C-4 | INT DEMO.O | BIN | 143 | 133 |
| C-5 | SOUND | SRC | 143 | 133 |
| C-6 | SOUND DEMO | BIN | 149 | 139 |
| C-7 | COMMON | SRC | 152 | 142 |
| C-8 | SNDDEF | SRC | 153 | 143 |
| C-9 | DATA | SRC | 154 | 144 |
| C-10 | EDIT SND | SRC | 155 | 145 |
| C-11 | SOUND EDIT | BIN | 161 | 151 |
| C-12 | KO-COM | BAS | 163 | 153 |
| C-13 | COM-KO | BAS | 163 | 153 |
| C-14 | DISPLAY PIC | BAS | 163 | 153 |
| C-15 | MVIT | BIN | 164 | 154 |
| C-16 | PIC A CASTLE | BIN | 164 | 154 |
| C-17 | SPRITE MAKER | BAS | 175 | 165 |
| C-18 | SLIB.O | BIN | 176 | 166 |
| C-19 | CLSP2 | BIN | 177 | 167 |
| C-20 | SCREEN-MAKE | BAS | 177 | 167 |
| C-21 | CLBACK1 | BIN | 179 | 169 |
| C-22 | CLSP1 | BIN | 179 | 169 |
| C-23 | PHOENIX V1.4N | BIN | 179 | 169 |
| C-24 | BOGHOP | SRC | 217 | 207 |
| C-25 | BOGHOP.O | BIN | 243 | 233 |
| C-26 | BOGDEF | SRC | 251 | 241 |
| C-27 | BOGDAT | SRC | 253 | 243 |
| C-28 | XXPLOT | SRC | 257 | 247 |
| C-29 | LOOKUP | BIN | 258 | 248 |
| C-30 | BOGSPR | BIN | 259 | 249 |
| C-31 | OOPLOT | SRC | 262 | 252 |

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B5_CH7_PG30_DEMO_SPRITE.asm](B5_CH7_PG30_DEMO_SPRITE.asm) | PASS | PASS | Verified 63 bytes of $FF at $2000–$203E; guard $203F remained $A5. Pointer $07F8=$80; X/Y=100/110; sprite 0 enabled, high-X and multicolor bits clear, color low nibble 7, VIC bank 0. Register and RAM verification only; no screenshot/physical display comparison. |
| [B5_CH7_PG33_DEMO_RASTER.asm](B5_CH7_PG33_DEMO_RASTER.asm) | PASS | PASS | PAL VIC-II monitor trace: border write $06 at raster $60 cycle $12, restoration to color $0E at raster $61 cycle $10 (61 cycles later; readback $FE). Returned at raster $61 cycle $16. Actual raster timing checked; no screenshot/physical display comparison. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).
