# B11: Machine Language for Beginners — Richard Mansfield (1983)

257-page PDF; the scan has gaps, including material for other computer models, and discontinuous printed numbering after printed page 166. The index uses available pages only; no missing portions reconstructed.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Getting started | 1 | 15 |
| Instruction fundamentals | 7 | 21 |
| Machine-language monitor | 23 | 37 |
| Address modes | 37 | 51 |
| Arithmetic | 53 | 67 |
| Instruction set | 63 | 77 |
| Using BASIC routines | 91 | 105 |
| Program construction | 97 | 111 |
| Replacing BASIC operations | 121 | 135 |
| Opcode reference | 149 | 163 |
| C64 memory map (available portion of Appendix B) | 193 | 181 |
| Assembler reference | 223 | 193 |
| Disassembler reference | 237 | 201 |
| Numeric tables | 243 | 207 |
| Supermon 64 (available portion of Appendix F) | 319 | 217 |
| Wedge utility | 335 | 233 |

## Caption-derived numbered references

30 distinct matched identifiers from the existing PDF text layer. These are candidate caption matches, not confirmed code transcriptions. Repeated references may occur; OCR can misread identifiers.

| Identifier (as extracted) | PDF pages |
|---|---|
| Program 1-1 | 11 |
| Program 1-2 | 11 |
| Program 1-3 | 11 |
| Program 1-4 | 12 |
| Program 1-5 | 12 |
| Program I-6 | 12 |
| Program 2-1 | 24 |
| Program 2-2 | 25 |
| Program 2-3 | 29 |
| Program 2-4 | 30 |
| Program 2-6 | 33 |
| Program 2-7 | 34 |
| Program 2-8 | 34 |
| Program 2-9 | 35 |
| Program 2-10 | 35 |
| Program 2-11 | 36 |
| Program 4-1 | 51 |
| Program 4-2 | 58 |
| Program 4-3 | 64 |
| Program 5-1 | 74 |
| Program 6-1 | 87 |
| Program 7-1I | 109 |
| Program 8-1 | 123, 125 |
| Program 8-2 | 126 |
| Program 8-3 | 133 |
| Program 8-4 | 133 |
| Program 8-5 | 134 |
| Program C-2 | 197 |
| Program D-1 | 201 |
| Program D-2 | 204 |

## Candidate code-bearing PDF pages

Scanned the existing PDF text layer on all 257 pages; 13 pages yielded no text (including blank pages and illustrated dividers). 86 pages match at least four instruction-like or BASIC-statement-like lines. These are page anchors, not unique listings or proof of complete OCR.

11, 12, 17, 18, 24, 25, 29, 30, 31, 33, 41, 46, 60, 61, 62, 70, 72, 73, 80, 85, 86, 89, 90, 91, 92, 93, 94, 97, 98, 100, 103, 107, 108, 124, 133, 134, 135, 136, 139, 140, 141, 142, 143, 144, 145, 146, 150, 151, 152, 153, 154, 158, 159, 160, 161, 164, 165, 166, 167, 168, 169, 170, 171, 173, 174, 175, 176, 177, 178, 179, 180, 197, 202, 205, 206, 215, 217, 218, 234, 235, 239, 240, 242, 244, 246, 247

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and local verification (2027-01-01)

Initial classification of all 86 indexed candidate page text anchors plus relevant numbered-caption pages in the 257-page source scan (SHA-256 `3a826d91e323fdd4e6ae637a4e1d8e31a32f2b994be6e2c34b22f1479d9a1d00`). The book covers several 6502 computers; PET, VIC-20, Atari and Apple examples are not presumed to be native C64 programs. Tested **18 distinct C64/portable 6502 units; 18 assembled or packaged as exact DATA object bytes in Kick Assembler 5.25; 10 passed the bounded VICE x64sc 3.9 PAL checks; 8 failed stated objectives**. Separate fixture wrappers supplied return points, RAM, register setup and simulated keyboard queue. Printed scans were visually checked where the principal source defects were found. No book source bodies or binaries are published.

| Printed page(s) | PDF page(s) | Unit | Kick | VICE | Actual observation |
|---|---|---|---|---|---|
| x | 12 | Program 1-4, C64 screen fill | PASS | PASS | 20 assembled bytes matched printed DATA exactly; four screen pages $0400–$07FF filled with $01 at checked boundaries; color display and BASIC loader not exercised. |
| 19–22 | 33–36 | Programs 2-6–2-11, representations of the same addition exercise | PASS | FAIL general objective | With carry clear returned/stored 7; with carry set returned/stored 8. No initial carry clear in source. |
| 46 | 60 | Counter-wrap fragment | PASS | PASS | X returned to 0 following wrap; monitor BRK represented by test return. |
| 58 | 72 | 16-bit add screen row | PASS | PASS | $07F0 + $0028 yielded $0818. |
| 58–59 | 72–73 | 16-bit subtract screen row | PASS | PASS | $0818 - $0028 returned $07F0. |
| 60 | 74 | Program 5-1, double compare | PASS | PASS | $00FF vs $0100 branched to LOWER $1004; equal $0100 to $1005; $0100 vs $00FF to HIGHER $1006. Fixture supplied landing points. |
| 84 | 98 | Parameterized delay loop | PASS | PASS | X=5 and X=10 both completed with X=Y=0; second took longer. Exact delay duration not certified. |
| 94 | 108 | Commodore GETIN loop | PASS | PASS | Fixture keyboard queue $51 returned $51; queue count became zero. Physical keyboard not exercised. |
| 95 | 109 | Program 7-1, KERNAL character output | PASS | FAIL length | Ten intended screen codes correctly written, followed by spurious screen code $60; loop count 11 reads first instruction opcode $A0 as an extra character. |
| 119 | 133 | Program 8-3, C64 BASIC search loader | PASS (114 DATA bytes packaged) | PASS | Generated tokenized BASIC test with query line 0, matching REM lines 10,30 and nonmatching PRINT line 20: real BASIC ROM/KERNAL screen output showed line numbers 10 and 30 only, then returned. BASIC loader protection steps not exercised. |
| 121–122 | 135–136 | CLR array fragment | PASS | FAIL range | Intended decimal addresses 1985–1999; 1985 unchanged, 1986–2000 cleared. Local corrected loop cleared exactly 1985–1999 and preserved 2000. |
| 126 | 140 | STEP -2 loop | PASS | FAIL control | With carry initially set, loop exited after two decrements at X=98. DEX does not set/clear carry, so BCC cannot be used as its loop condition; carry-clear case would not terminate by X alone. |
| 131 | 145 | IF/THEN/ELSE fragment | PASS | PASS | Input decimal 15 -> 20, other value 14 -> 10 in location 57. |
| 144 | 158 | LEFT$ fragment | PASS | FAIL | Fixture ABCDEFGHIJ returned FEDCB instead of ABCDE. Local forward-index correction returned ABCDE. |
| 145 | 159 | LEN fragment | PASS | FAIL | Returned length 9 for ten-character fixture because of final decrement; removing final DEY produced 10. Printed numerical line annotations are also inconsistent; the instruction sequence was tested with resolved labels. |
| 145 | 159 | MID$ fragment | PASS | FAIL | Returned IHGFE instead of DEFGH. Local forward-index correction yielded DEFGH. |
| 146 | 160 | RIGHT$ fragment | PASS | FAIL | Returned FEDCB instead of FGHIJ. Local incrementing index correction yielded FGHIJ for the tested ten-character string; shorter-string edge cases not verified. |
| 147 | 161 | SPC offset fragment | PASS | PASS | Y=3 became Y=13. |

**Remaining review classifications and scope:** first chapters contain BASIC converters/quizzes and machine-specific examples (11, 17–18, 24–31, 41, 46); these are not counted as native C64 source passes. Additional addressing/control-flow examples and fragments at pp. 61–62, 70, 80, 85–86, 89–94, 97, 100, 103, 107, 124, 139–144, 146, 150–154, 160–161 remain pending; some use PET/Apple/Atari-specific memory maps, placeholder subroutines or unresolved branch targets. In particular the generic use of zero-page addresses 0 and 1 as ordinary counters/pointers must not be assumed safe on the C64 (6510 processor port). The pp. 133–134 Apple and VIC-20 search variants, Atari search code and PET source are not C64 tests. Opcode tables pp. 164–180 and index pp. 239–247 are not runnable listings. BASIC assembler/disassembler and monitor utilities pp. 197, 202, 205–206, 215, 217–218, the Supermon object dump and PET-oriented wedge examples pp. 234–235 remain separate pending tasks. This is not a claim that every unindexed page or longer program has been tested.

## Additional nonmusic instruction-fragment verification (2027-01-01)

The same verified 257-page source was used. Nine additional original instructional fragments were privately assembled in Kick Assembler 5.25 and actually run in PAL VICE x64sc 3.9. Original branch destinations were represented by labels at the same logical boundaries, with the surrounding harness providing an RTS and known memory/register inputs; portable routines were located in safe RAM. These are scoped instruction-level tests, not total program certification.

| PDF page | Unit | Kick / VICE result |
|---:|---|---|
| 61 | Alternate count-up wrap, BEQ/JMP | PASS: X wrapped to zero and reached the specified forward branch destination. |
| 80 | Register transfer | PASS: A, X, and Y all contained decimal 65 at return. |
| 90 | INX/CPX count-up | PASS: X reached 10. |
| 90 | Nested delay loop | PASS: X and Y both reached zero after the nested counter sequence. |
| 94 | Four-page mass copy | PASS: distinct fixture bytes $11/$22/$33/$44 copied to each destination page at checked boundary addresses; guard bytes $7FFF/$8400 unchanged. Tested RAM copy, not PET display hardware. |
| 141 | STEP 3 count-up to 50 | FAIL stated BASIC equivalence: equality-only termination requires wrapping; actual X ended at 50, but after 102 loop iterations (rather than a 17-iteration range ending when the next value exceeds 50). |
| 141 | STEP 10 nested count-up | PASS: X reached 50, Y=10. |
| 142 | VIC/64 key-wait fragment | FAIL: stock no-key value $40 in location 197 gave immediate return with A=$40 because the printed comparison tests $FF. The C64's no-key value is $40 (as correctly described earlier on PDF 91). |
| 144 | Relocatable unconditional branch idiom | PASS: Y=0 selected the forward path, returned A=5. |

Cumulative B11: **27 original source units attempted, 17 scoped passes, 10 reproduced discrepancies**. Remaining illustrative fragments, BASIC utilities, other computer maps and unindexed source are not certified. No book code bodies or binaries published.
