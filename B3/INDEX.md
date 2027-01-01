# B3: Commodore 64/128 Assembly Language Programming — Mark Andrews (1985)

Source: first edition, third printing (1986); 344 PDF pages. Image-only scan: all 344 pages were OCR-read. Chapter starting pages are transcribed as locators, one-based PDF pages are based on the observed printed-page offset of 14. Many programs have unnumbered headings; code-bearing pages below are candidates detected by OCR, not a count of distinct programs. No original source code is reproduced.

| Section | Topic | Printed page | PDF page |
|---|---|---|---|
| Chapter 1 | Assembly-language foundations | 3 | 17 |
| Chapter 2 | Numeric bases | 19 | 33 |
| Chapter 3 | Computer architecture | 35 | 49 |
| Chapter 4 | Writing programs and assemblers | 45 | 59 |
| Chapter 5 | Running programs | 69 | 83 |
| Chapter 6 | Addressing | 91 | 105 |
| Chapter 7 | Branches and loops | 109 | 123 |
| Chapter 8 | Bit operations | 129 | 143 |
| Chapter 9 | Arithmetic | 143 | 157 |
| Chapter 10 | Memory map | 163 | 177 |
| Chapter 11 | High-resolution graphics and joystick | 185 | 199 |
| Chapter 12 | Graphics drawing | 201 | 215 |
| Chapter 13 | Character sets | 219 | 233 |
| Chapter 14 | Sprites | 241 | 255 |
| Chapter 15 | Sound and interrupts | 261 | 275 |
| Appendix A | 6510 instruction set | 281 | 295 |
| Appendix B | Additional programs | 295 | 309 |

## OCR-detected code-bearing pages

These 69 page anchors contain at least three recognizable numbered 6510/BASIC instruction lines. They can include continuation pages, examples, or repeated listings; OCR can miss other pages. Confirm characters against the page image before assembling. No source instructions are reproduced.

| Printed page | PDF page | OCR instruction-line matches |
|---|---|---|
| 8 | 22 | 5 |
| 27 | 41 | 5 |
| 30 | 44 | 7 |
| 31 | 45 | 7 |
| 32 | 46 | 5 |
| 49 | 63 | 4 |
| 57 | 71 | 4 |
| 58 | 72 | 6 |
| 61 | 75 | 6 |
| 62 | 76 | 5 |
| 77 | 91 | 4 |
| 85 | 99 | 8 |
| 88 | 102 | 4 |
| 93 | 107 | 6 |
| 95 | 109 | 6 |
| 96 | 110 | 3 |
| 97 | 111 | 8 |
| 98 | 112 | 8 |
| 105 | 119 | 11 |
| 110 | 124 | 8 |
| 115 | 129 | 5 |
| 117 | 131 | 6 |
| 119 | 133 | 6 |
| 120 | 134 | 20 |
| 124 | 138 | 30 |
| 127 | 141 | 3 |
| 131 | 145 | 3 |
| 132 | 146 | 8 |
| 133 | 147 | 7 |
| 138 | 152 | 13 |
| 139 | 153 | 14 |
| 140 | 154 | 5 |
| 144 | 158 | 6 |
| 145 | 159 | 9 |
| 146 | 160 | 8 |
| 147 | 161 | 9 |
| 149 | 163 | 24 |
| 150 | 164 | 9 |
| 151 | 165 | 8 |
| 152 | 166 | 27 |
| 186 | 200 | 13 |
| 190 | 204 | 4 |
| 193 | 207 | 4 |
| 194 | 208 | 5 |
| 205 | 219 | 30 |
| 207 | 221 | 25 |
| 209 | 223 | 22 |
| 210 | 224 | 29 |
| 211 | 225 | 34 |
| 213 | 227 | 5 |
| 222 | 236 | 22 |
| 223 | 237 | 29 |
| 224 | 238 | 4 |
| 227 | 241 | 10 |
| 230 | 244 | 30 |
| 237 | 251 | 21 |
| 247 | 261 | 27 |
| 251 | 265 | 23 |
| 253 | 267 | 35 |
| 255 | 269 | 33 |
| 265 | 279 | 4 |
| 272 | 286 | 4 |
| 273 | 287 | 12 |
| 276 | 290 | 24 |
| 295 | 309 | 10 |
| 296 | 310 | 13 |
| 297 | 311 | 17 |
| 301 | 315 | 23 |
| 307 | 321 | 31 |

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B3_CH8_PG129_DEMO_BIT_FIELDS.asm](B3_CH8_PG129_DEMO_BIT_FIELDS.asm) | PASS | PASS | $C100/$C101 = $0A/$0B from input $AB. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page execution review (2027-01-01; batch 1)

The owner's 344-page scan was retrieved (SHA-256 `1ddd207f3b3119c584996bcc78ccbd4dd7e818d878e2f9a0fe67c8d7c71f5714`). The first 24 indexed physical-page candidates were OCR-examined, including the continuation on PDF 120. Ten distinct code units/variants were locally translated and assembled with Kick Assembler 5.25, then run with VICE x64sc 3.9 (PAL stock C64 ROM). The monitor invoked each routine at $8000 with an independent caller and inspected actual memory/registers at return. Assembler-specific directives, labels, and line numbers were normalized. Code bodies and generated binaries are not posted here.

| Source routine | Printed/PDF page(s) | Kick | VICE | Observed outcome |
|---|---|---|---|---|
| HI.TEST | 8 / 22 | PASS | PASS | Real KERNAL output produced screen codes $08/$09. |
| ADDNRS (Merlin and Commodore copies) | 49, 57–58, 61–62 / 63, 71–72, 75–76 | PASS | PASS | 2+2 stored $04 in $02A7. Repeated listings count once. |
| PRINTIT | 77 / 91 | PASS | PASS | KERNAL output produced screen code $18. |
| ADDNRS zero-page variant | 93 / 107 | PASS | PASS | $FB=$04. |
| ADD8BIT error checking | 96–97 / 110–111 | PASS | PASS | 10+20 -> $1E, error=0; 255+1 set error=1 and preserved destination sentinel. |
| DATMOV | 98 / 112 | PASS | PASS | All 24 source bytes including CR copied to $02A7; guard $02BF unchanged. |
| STACKADD | 105–106 / 119–120 | PASS | PASS | $FD=$31, $FE=$54 (49 and 35+49); returned with balanced stack. |
| QUEST | 110 / 124 | PASS | PASS | All 23 screen-code bytes matched source phrase; X=$17. |
| BRANCHIT | 115 / 129 | PASS | PASS | Input 10 -> X=$0F; input $FF -> X remains $77 with carry set. |
| BRANCHIT long-branch example | 117 / 131 | PASS | PASS, fixture | Input 10 followed local path; $FF followed far-jump path to independent sentinel routine. The book explicitly leaves the jump destination open. |

Page disposition: PDF 41, 44–46 are BASIC conversions/PEEK/POKE examples, not 6510 assembly. PDF 109 repeats the absolute-address ADDNRS routine. PDF 99 and 102 contain the USR machine-code example and its BASIC caller, pending integration testing. PDF 133–134 contain the RESPONSE extension, pending translation/testing. Physical candidates from PDF 138 onward remain pending, and all other pages may contain additional examples not caught by OCR. These ten passes apply to the reviewed units only; this is not yet a complete book verification.
