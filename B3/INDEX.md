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

## Source-page execution review (2027-01-01; batch 2)

All 69 indexed PDF anchors have now been OCR-examined (not all page images or all unindexed source pages). This batch adds 21 distinct original code units/variants, including isolated examples requiring an independent harness. All 21 assembled in Kick Assembler 5.25 and ran in VICE x64sc 3.9. Fifteen passed their stated checks, four failed stated behavior, and two had limited/mixed results. Local corrections to both multiply byte-order defects were separately assembled and tested; they are not counted as original listings.

| Source unit | PDF page(s) | Kick | VICE result and actual evidence |
|---|---|---|---|
| USRX | 99 | PASS | PASS, real BASIC ROM vectors. Inputs 10, 255, 32762 yielded 15, 260, 32767 after float/integer conversion via ADRAY vectors. Independent monitor harness, not interactive BASIC caller on p102. |
| RESPONSE | 133–134 | PASS | PASS; stored/printed the correct 23-character response via real KERNAL CHROUT; terminated at CR. |
| RESPONSE Merlin variant | 311 and continuation | PASS | PASS; its 24-byte buffer variant reproduced 23-character screen output and returned at CR. |
| ASL doubling | 145 | PASS | PASS, fragment; $40 -> $80 in $FB. Harness supplied return because source has no RTS. |
| LSR division | 145–146 | PASS | PASS, fragment; 6 -> 3, carry clear. Harness supplied return. |
| ODDTEST | 146–147 | PASS | PASS; odd 7 gives 3 and flag 1; changed input 6 gives 3 and flag 0. |
| PACKDATA | 151–152 | PASS | PASS; $FB/$FC/$FD=$04/$06/$46. The prose's reference to $FC as packed destination is inconsistent with code and actual result. |
| UNPACKIT | 153 | PASS | PASS; $FF -> low/high $0F/$0F; $A5 -> $05/$0A. |
| BIT example | 154 | PASS | PASS, fragment; branch decision verified for bit 0 set/clear using independent NOGOOD sentinel. |
| ADDNCARRY | 158 | PASS | PASS; $8D+$FF -> low $8C, carry set. |
| ADDNCARRY2 | 159 | PASS | PASS; $FB/$FC=$8C/$01. |
| ADD16 | 160 | PASS | PASS; $00FF+1 -> $0100; $FFFF+1 -> zero, carry set. |
| SUB16 | 161 | PASS | PASS; $0100-1 -> $00FF; 0-1 -> $FFFF with carry clear. |
| MULT16 | 162–163 | PASS | FAIL; 250×2 yielded bytes $01/$F4 at declared low/high destinations $02A8/$02A9, i.e. reversed result. Local correction of low/high destinations gave $F4/$01. |
| MULT16B | 164–165 | PASS | FAIL; 10×10 yielded $00/$64 in declared low/high $FD/$FE. Local destination correction gave $64/$00. |
| DIV8/16 | 166 | PASS | LIMITED: printed 540÷5 -> quotient $6C, remainder 0; but 1024÷2 gave $FF, remainder $02 rather than 512, remainder 0. One-byte quotient cannot represent all advertised 16-bit divisions. |
| Address modification fragment | 227 | PASS | PASS; operand advances $02A7 -> $02A8 -> $02A9; $02FF -> $0300 proved carry into high operand byte. |
| Graphics block-fill subroutine | 243–244, repeated 261 | PASS | PASS, relocated variable fixture; 259-byte fill to $4000–$4102, adjacent sentinels intact; partial-only and zero-length tested. Not whole graphics program. |
| Graphics MULT16 subroutine | 244, repeated 261–262 | PASS | LIMITED, relocated variable fixture; 16×17 and 256×2 resulted in $0110 and $0200 in MPRL/MPRH while PRODL/H remained zero. Graphics caller contract and full integration require further review. |
| SID volume mask fragment | 279 | PASS | FAIL, real SID I/O fixture; initial writes $A5 and $55 both resulted in accumulator $0F, not $AF or $5F. SID $D418 is write-only; reading it cannot reliably preserve filter bits. Source did not include a RAM shadow. |
| MULT16 Appendix B Merlin variant | 315 | PASS | FAIL; source explicitly reads address $0250, not immediate 250 (image checked). Changing $0250 from 7 to 250 gave reversed results $00/$0E and $01/$F4, respectively. Both input mechanism and byte order differ from the intended worked example. |

### Remaining candidate page groups

- 138, 141: NAME GAME interaction listing/description; complete program and keyboard input not yet tested.
- 200, 204, 207–208: BASIC graphics/joystick/bitmap examples, not assembly units.
- 219, 221: BLACKBOARD bitmap plotting program; 223–225 SKETCHER extension. Neither whole program yet assembled or tested.
- 236–238, 241: character-set copying and custom-character alteration programs; whole programs pending.
- 244, 251 and 261, 265, 267, 269: large graphics/headline/sprite program sections; isolated block-fill and multiply tests above do not verify full programs, plotting, sprites or graphics display.
- 286–287, 290: MUSIC.S interrupt, keyboard and note-timing program; not yet tested as a full program.
- 309–311 and 315: Appendix B variants/repetitions. ADD8BIT, DATMOV and QUEST were tested from their earlier copies, RESPONSE alternate was tested separately, MULT16 variant tested above. 321: graphics routine continuation; full integration still pending.

Cumulative B3 source verification: **31 distinct original units/variants or isolated fragments assembled and executed, 25 pass, 4 fail, 2 limited**; two local multiply corrections pass in addition. Candidate-page OCR coverage is complete but executable-program integration testing remains incomplete. No original code or binaries are posted.

## Source-page execution review (2027-01-01; batch 3)

Three additional **complete** original graphics programs were transcribed locally from the owner’s same 344-page PDF, assembled with Kick Assembler 5.25 and executed in VICE x64sc 3.9 PAL, using its actual KERNAL, CIA, VIC-II and character ROM. This batch includes whole-program memory verification rather than isolated subroutines. One passed all checks, two failed their advertised results as printed; both local corrections passed. Neither original code nor generated memory dumps/binaries are published.

| Program | PDF (printed pp.) | Kick | VICE actual observation |
|---|---|---|---|
| MOVECHRS | 235–238 (221–224) | PASS | **PASS**: all 4,096 bytes copied from stock character ROM to $3000–$3FFF, bit-for-bit identical in the emulator memory dump; boundary sentinels at $2FFF/$4000 unchanged. CPU port restored to $37, CIA timer running, VIC character-base field selects $3000 in bank 0, BASIC top pointers set to $30. Returned normally. |
| MYCHRS | 238–241 (224–227) | PASS | **FAIL**: intended 8-byte custom glyph for character 26 was placed correctly, but the printed loop writes 9 bytes. The adjacent glyph's first byte at $30D8 changed from $3C to $AD (following source opcode). Comparing all 4,096 bytes with stock ROM found nine changes. Local correction of loop bound to 8 preserved adjacent glyph and all other 4,088 bytes, with VIC character selection and I/O restored. |
| BLACKBOARD | 215–221 (201–207) | PASS | **FAIL**: as printed, line 183 adds memory address $00, not immediate 0, to plot-address high byte. With real C64 CPU DDR $2F, all 718 expected pixels were written exactly $2F00 above the intended bitmap. Actual 8,000-byte bitmap at $2000–$3F3F remained all zero. Local immediate-zero correction produced an exact byte-by-byte mathematical match: 718 pixels, one horizontal line plus two adjacent vertical columns, with all 1,000 color-map bytes $10 and all four boundary sentinels intact. Both original and correction reached intended infinite-loop endpoint with bitmap mode enabled; no screenshot/physical hardware comparison claimed. Test caller masked ROM IRQ to remove cursor activity. |

The BLACKBOARD plotting code explicitly uses MPRL/MPRH for the multiplication result and the actual corrected image confirms this is the intended product convention for this caller. This clarifies the previously limited graphics multiply finding for this particular program; the separate SHOWCHRS/sprite variants and appendix caller still need independent review.

Cumulative B3 source verification: **34 distinct original units/variants/fragments assembled and exercised; 26 pass, 6 fail, 2 limited** (four separate local correction tests now pass). Remaining untested complete programs include NAME GAME, SKETCHER, SHOWCHRS and its Appendix B variant, larger sprite graphics and the MUSIC.S example. All 69 indexed anchors remain OCR-reviewed; no blanket full-book pass is asserted.

## Source-page execution review (2027-01-01; batch 4)

SKETCHER (PDF 223–226, printed 209–212), the full drawing extension to BLACKBOARD, was built with Kick Assembler 5.25 and run in VICE x64sc 3.9 PAL. The previously commented joystick-register address was resolved from the book's symbol definition; source control flow and its inherited plotting routine were retained. An independent caller masked ROM IRQ and set actual CIA port register bits to simulate active-low joystick inputs, then stopped on the program's own polling-loop entry each time. This is a CIA-register fixture, not a test of a physical controller.

- **As printed: assembly PASS, functional FAIL.** Original startup and movement logic correctly stored position (160,100) → (161,100) → (161,101) → (160,100) for right, down and diagonal up-left inputs. But all 5 expected drawn pixels appeared at the same erroneous $2F00 offset found in BLACKBOARD; the full intended 8,000-byte bitmap had zero set pixels. The fire-button input restarted initialization but the correct bitmap was still blank.
- **Local correction: PASS.** With the inherited high-byte addition corrected to immediate zero, the identical CIA fixtures drew exactly the 5 expected pixels in the actual bitmap, with no set pixels in the monitored off-target region. Fire-button input cleared the drawing and correctly restored the initial two-pixel mark, position (160,100). The self-modifying branch table, movement logic, plot routine and reinitialization path were exercised together; no visual-hardware certification or exhaustive input coverage claimed.

Cumulative B3 verification: **35 distinct original units/variants/fragments assembled and exercised, 26 pass, 7 fail, 2 limited**. Five separate local correction tests have passed. Remaining complete programs needing verification: NAME GAME, SHOWCHRS and Appendix B variant, the larger sprite graphics programs, and MUSIC.S (not tested in this nonmusic pass). Source bodies and binaries remain private.

## Source-page execution review (2027-01-01; batch 5)

**THE NAME GAME** (PDF 136–139; printed 122–125) was completely transcribed locally and assembled in Kick Assembler 5.25. **PASS** in VICE x64sc 3.9 PAL: actual KERNAL CHRIN and CHROUT routines were exercised through the real keyboard queue. Two runs verified the direct successful-input path and a rejected-input/retry path. The latter first displayed rejection, a demand to retry and the question a second time; both subsequently displayed the intended final greeting, emptied the queue, and returned normally with the correct seven-byte name-plus-carriage-return in the 40-byte buffer and its remaining bytes unchanged as spaces. Screen output was inspected via actual 1,000-byte screen RAM dumps. Very long lines and physical keyboard behavior were not tested; the printed input loop has no explicit buffer-limit check before storing characters. No copyrighted program body or output dump is published.

Cumulative B3 verification: **36 original units/variants or isolated fragments assembled and executed; 27 pass, 7 fail, 2 limited**. Remaining whole-program work: SHOWCHRS and its Appendix B variant, larger sprite graphics, and the music example excluded from this nonmusic verification pass.

## Source-page execution review (2027-01-01; batch 6)

**SHOWCHRS**, printed pp. 228–237 / PDF 242–251: complete original program privately assembled using Kick Assembler 5.25 and run from $8000 to its intended permanent loop in VICE x64sc 3.9 PAL. **FAIL intended glyph rendering.** All 2,048 character-ROM bytes copied exactly to $8800–$8FFF, all 1,000 screen-map bytes were correctly initialized to $10, and the CPU port was $36. However, the 8,000-byte bitmap at $A000–$BF3F remained entirely blank, instead of drawing the stock 8×8 glyph at (156,96). The printed plotting routine uses the value at zero-page address 0 rather than an immediate zero during upper-byte address addition, so the bitmap writes miss their target. A private local correction of that operand, assembled and run with the identical fixture, produced all 14 expected nonzero bitmap bytes and zero mismatches across the whole bitmap, while preserving the exact character and screen-map tests. This checks the actual emulator graphics memory rather than the physical display. The larger BIGCHRS Appendix B program remains pending, as do larger sprite programs. No book source bodies or binaries published.

Cumulative B3: **37 original units/variants attempted; 27 scoped passes, 8 failures, 2 limited**; local correction counted separately and not as another original unit.

## Source-page execution review (2027-01-01; batch 7)

**BIGCHRS.S**, Appendix B, printed pp. 303–313 / PDF 317–327: the complete expanded glyph program assembled privately in Kick Assembler 5.25 and executed on stock PAL VICE x64sc 3.9 to its intended permanent loop. **PASS under the stock boot fixture:** all 2,048 character ROM bytes copied exactly, all 1,000 screen-map bytes equaled the intended $10, and the entire 8,000-byte bitmap exactly matched an independently constructed 2×2 expansion of the original 8×8 ROM glyph at (156,96). The result contains 34 nonzero bitmap bytes, with no unexpected pixels. The high-byte addition uses the following workspace byte (LINE+1) rather than an explicit zero; that location was zero in the tested fixture. A private alternate using explicit zero also passed, but arbitrary preexisting workspace contents and all glyph/position inputs were not certified. No code bodies or binaries published.

Cumulative B3: **38 original units/variants attempted; 28 scoped passes, 8 failures, 2 limited.** Remaining larger sprite programs and other unindexed references are outside this checkpoint; music excluded.


## Source-page execution review (2027-01-01; batch 8)

**DESCENT OF A SPRITE**, printed pp. 245–258 / PDF 259–272: the complete nonmusic source (numbered through line 607) was privately transcribed and normalized for Kick Assembler 5.25, assembled at its original $9000 address, and run in stock PAL VICE x64sc 3.9 to the original terminal infinite loop. The emulator's actual character ROM, graphics memory, sprite RAM and VIC-II registers were inspected. Both the printed version and the single locally corrected variant copied all 2,048 character ROM bytes exactly, initialized all 1,000 screen-map bytes correctly, generated the full expected 64-byte sprite image, enabled both expansion bits and sprite 0, set its colour to 10 and reached final sprite coordinates (62,142), with the sprite pointer 0.

**Original assembly PASS, intended integrated result FAIL:** the full 8,000-byte bitmap was blank, rather than the expanded lettering from the source's 19-character message. Its plot-address calculation once again adds the value at CPU zero-page address 0 instead of an immediate zero (line 211, PDF 264). The privately corrected operand produced the exact independently calculated 8,000-byte bitmap based on the stock character ROM and doubled glyph dimensions: 368 nonzero bytes, 1,524 set pixels, zero mismatches. All sprite, screen-map and character-ROM checks also passed after the correction. The source does not restore the initial graphics mode; the intended terminal loop was reached, rather than a return to BASIC. This checks actual final memory/register state; frame-by-frame visual timing or physical display comparison was not performed.

Cumulative B3: **39 distinct original source units/variants attempted; 28 scoped passes, 9 failures, 2 limited**. The corrected variant is not counted separately. Chapter 14's complete sprite program has now been checked; its preceding sprite-register explanations are reference, and Chapter 15's music-specific program remains excluded. Remaining unindexed pages and interactive BASIC hosts have not been certified. No original source or generated binaries are published.
