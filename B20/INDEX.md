# B20: SUPER Pascal Compiler and Software Development System — H. Schnepf (1986; third printing January 1987)

Companion-language development reference with a built-in 6510 assembler. 239 PDF pages, printed page offset +8; existing text layer screened.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Assembler overview | 4 | 12 |
| Development-system menu | 21 | 29 |
| Text editor | 33 | 41 |
| Pascal source editing | 45 | 53 |
| Assembly source editing | 48 | 56 |
| Mixed-language programs | 53 | 61 |
| Pascal compiler | 59 | 67 |
| Assembly language routine interface | 111 | 119 |
| Compilation workflow | 120 | 128 |
| 6510 assembler | 127 | 135 |
| Instruction set | 129 | 137 |
| Address modes | 130 | 138 |
| Assembler directives | 134 | 142 |
| Assembly options | 136 | 144 |
| Utilities | 143 | 151 |
| System internals | 163 | 171 |
| Example programs | 173 | 181 |
| Graphics library | 194 | 202 |
| Disk interface | 210 | 218 |
| Error reference | 211 | 219 |

## Candidate code-bearing pages

48 pages with four or more 6510/Pascal instruction-like lines; recognition and syntax matching can miss or misidentify listings. These are candidate page anchors, not unique programs. 

13, 58, 61, 63, 68, 73, 74, 94, 97, 115, 117, 118, 137, 138, 140, 141, 148, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 198, 199, 200, 201, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 215, 216, 217

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page and runtime verification (2027-01-01)

Verified source: Super_Pascal_1986_Abacus.pdf; 239 physical PDF pages, SHA-256 `1159a008e6b96bc3a71ec3a1496807681e36b0992f12569233b62677b75690ec`. All 48 candidate anchors were classified from the PDF text layer; relevant adjacent pages and selected ambiguous printed source/lookup-table pages were visually checked. The original Super Pascal compiler/runtime disk is not part of these tests. Synthetic stack frames and RAM/I/O banking reproduce the documented assembly interface ($2E stack pointer, PDF 120). Source bodies and binaries remain private.

### Candidate-page disposition

| PDF page(s) | Disposition |
|---|---|
| 13, 58, 137, 138, 140, 141 | Mnemonic, opcode and address-mode tables/reference |
| 61 (with 60) | Conditional carriage-return output fragment and disk-source chaining; not a complete callable source unit |
| 63 | Embedded screen-border-color machine routine, tested below |
| 68, 73, 74, 94, 97, 115, 117, 118 | Pascal language syntax, examples, and external/mixed-language declarations |
| 148 (with 149) | Complete screen-switch example and its printed assembler-output listing |
| 183, 184 | Embedded string-search routine, tested below; jump-to-Pascal-main depends on external symbol |
| 185–196 | Pascal editor program continuation |
| 198–201 | Pascal RPN calculator and runtime jump to $C200; target runtime not supplied/tested |
| 203–212 (with 202, 213) | Mixed-language graphics package: dispatcher, bitmap switch/clear, color fill, coordinate/dot/line/inverse routines, tables and Pascal wrappers |
| 215–217 | Pascal Hilbert-curve example using graphics package |

### Kick Assembler 5.25 / VICE x64sc 3.9 PAL checks

| Printed / physical PDF page(s) | Test unit | Assembly | Functional outcome |
|---|---|---|---|
| 55 / 63 | SCREENCOLOR assembly body | PASS | PASS: fixture border color 6 read back from $D020, stack pointer $40FF advanced to $4100, RAM banking restored to $34 |
| 140–141 / 148–149 | SWITCH inner routine | PASS as printed, but wrong address emitted | FAIL as printed: visible source contains $D0000+17, resulting in absolute $0011 operand; printed machine bytes on next page instead specify $D011. Local corrected address tested in VICE; display-enable bit toggled off/on. Infinite outer timing loop not executed. |
| 175–176 / 183–184 | COMPARE search routine | PASS | FAIL one edge case: search of ABAB for AB from offset 1 returned position 3; ordinary absent pattern returned 0; pattern longer than input returned stale X ($7B) because it branches to EXIT before X initialization. Local X=0 initialization passed all three checks. Parameter stack advanced five bytes. |
| 196 / 204 | GRAPHIN/GRAPHOUT entry routines | PASS | PASS in documented banking fixture: VIC $D011/$D018 readback changed from $1B/$15 to $3B/$29, then restored to $1B/$15; the read-only low bit of $D018 reads as 1. |
| 196 / 204 | GCLEAR + shared EXIT | PASS | PASS: VICE dumped all 8,192 bytes ($2000–$3FFF) as zero following initialization to $A5; adjacent $1FFF and $4000 unchanged; stack pointer $41FE advanced by nine to $4207. |
| 197 / 205 | COLCLEAR | PASS | FAIL: actual VICE watchpoint stopped at first observed out-of-region write to $0BE8, immediately outside 1,000-byte screen matrix $0800–$0BE7; observed $26 overwritten there while $0BE7 was still $A5. Printed branches do not correctly terminate the last partial page. Emulator stopped before any further potentially corrupting writes; no corrected body certified. |
| 198–199, 204 / 206–207, 212 | HPOSN and PLOT set/clear mechanism | PASS, BITMAP/BTIMAP spelling normalized | PASS: synthetic (319,199) yielded $3F3F and bit mask 1; setting changed $AA to $AB, clearing restored $AA. This is a direct-call test, not the full parameter validation/dispatcher. |
| 203 / 211 | REVERS bitmap inversion | PASS | PASS as a direct routine: VICE dump of all 8,192 bytes confirmed all $A5 prefilled bytes became $5A and the one $AA dot-test byte became $55. The printed direct RTS bypasses shared EXIT; Pascal caller cleanup not certified. |

**Result:** 8 isolated assembly units built; 5 passed the described runtime checks, 3 failed as printed (address error, stale search return, color-fill overrun). Two of the three have locally tested corrections; no corrections are published as source. The original print typo in SWITCH is independently corroborated by the manual's own object-code listing and the actual Kick output bytes. Graphics dispatcher, full coordinate validation, line-drawing and whole mixed-language applications are not yet functionally verified; do not infer whole-library certification from the isolated checks. Full system execution needs the compatible Super Pascal software and additional integration tests.

## Graphics-package integration continuation (2027-01-01)

The complete assembly portion of the graphics module (printed 194–204 / PDF 202–212, same verified SHA-256 above) was transcribed locally, including its dispatcher and line routines. This is **one additional integrated assembly unit**, not another count of the previously tested isolated routines. Kick Assembler 5.25 rejected the print-faithful translation: five diagnostics concerning four distinct printed mistakes. The dispatch table definition SPRGRTAB does not match the references SPRGTAB (PDF 203); TETCOR does not match TESTCOR (PDF 206); BTIMAP does not match BITMAP (PDF 207); ASK is not a 6510 mnemonic (PDF 211). Magnified original pages confirm all four. A separate local spelling-normalized version (ASK interpreted as ASL, the counterpart of the right-direction LSR) compiled successfully; assembler directive and addressing-dialect translations were also necessary. The tests below use that normalized version with otherwise unchanged algorithm/branches, and actual VICE x64sc 3.9 PAL.

### Dispatcher and algorithm checks

Each independent invocation uses documented nine-byte Pascal argument layout, synthetic stack pointer $41FA and RAM banking $34, with a controlled two-level caller. Expected normal return is the inner caller, stack pointer $4203 and memory-bank port $34. Bitmap tests compare the full 8,192-byte VICE dump, decode changed pixels using the standard C64 bitmap layout, and check guard bytes outside the bitmap.

| Command / PDF pages | Actual observed behavior |
|---|---|
| GRAPHIN/GRAPHOUT, 203–204 | PASS: both dispatcher entries returned and consumed parameters, restored banking; VIC $D011/$D018 changed from $1B/$15 to $3B/$29 then restored. |
| GCLEAR, 203–204 | PASS: all 8,192 bitmap bytes cleared, boundaries intact, normal cleanup. |
| DOT / UNDOT, 203, 205–207, 212 | PASS across six calls: corners (0,0) and (319,199) changed exactly one requested bit, undot cleared one bit of a prefilled bitmap, and invalid x=320, y=200, and negative coordinates caused no bitmap change. All returned normally with stack/bank cleanup. |
| LINESET/LINECLR, 203, 205–212 | Short horizontal/vertical forward/reverse and horizontal clear each changed exactly ten expected pixels; full-height verticals changed exactly 200; zero-length line changed one pixel. Both short diagonal directions reached their endpoints but produced 19 connected staircase pixels rather than a ten-pixel diagonal; their intermediate pixel sets differ when direction is reversed. This is a rasterization characteristic, not independently classified as a defect because the manual does not specify a one-pixel raster rule. |
| LINESET, long horizontal and mixed-axis, 208–211 | FAIL: (0,0)→(319,0) and reverse full-width line at y=199 terminated after only 64 pixels; (319,0)→(120,199) stopped at (248,71), and (0,0)→(319,10) stopped at (71,2). The computed high byte ZA is not consumed at low-byte counter overflow. A steep line with fewer than 256 total steps reached its endpoint. |
| LINESET, invalid endpoints, 206–208 | Invalid first coordinate safely returned with no bitmap changes; invalid **second** coordinate FAIL: skips inner caller and returns directly to outer sentinel, while leaving first point (1,1) plotted. The shared invalid-coordinate handler pops four bytes, but the second validation is called only one nested level deep. |
| REVERS via dispatcher, 203, 211 | FAIL despite correct inversion of all 8,192 bytes: direct RTS leaves parameter pointer $41FA and bank $35, bypassing common EXIT. Prior isolated bitmap inversion remains a pass; integrated call cleanup fails. |
| COLCLEAR, 205 | Prior direct-body VICE watchpoint already established out-of-range write; not repeated destructively. |

**27 normalized original dispatcher invocations:** 19 unqualified scoped passes, two direction-dependent diagonal staircase observations (endpoints reached; precise raster rule unspecified), six failed cases (four long lines, second-endpoint unwind, reverse cleanup). These are runtime scenarios, not 27 independent source listings.

### Local correction verification (not published as source)

A distinct local candidate was built and executed. Extending line-loop completion to consume the already-calculated high counter byte restored all four long-line endpoints: both full-width horizontals exactly 320 pixels, long negative diagonal 399 connected staircase pixels through (120,199), and long shallow line 330 pixels through (319,10). A 320-pixel reverse-direction long clear also worked; full-height, zero-length, and steep-line regression checks still passed. Routing the reverse exit through common cleanup inverted every byte to $5A and restored $4203/$34. Replacing the color loop with three full pages plus the final 232 bytes produced exactly 1,000 bytes of $26 with unchanged guard bytes $07FF/$0BE8, verified by full memory dump and watchpoint. Using the printed TEST_X_Y wrapper for second-coordinate validation restored correct return depth, but the first plotted pixel remains; this is only a **partial correction**, not a fully atomic invalid-line rejection.

No original program bodies, corrected source, binaries or private PDF have been published. Full Super Pascal compiler/runtime integration and Hilbert application remain unverified; the isolated C64 machine-code package tests do not claim those were executed.


## Published source and regression verification (2027-01-02)

[Actual ASM listings, corrected variants, hashes and VICE evidence](source/README.md). Four distinct original bodies cover the nine historically tested native units. Eight new ASM files (four originals, two focused corrections, one graphics syntax-normalization intermediate, one fully retested graphics correction); seven build. The original graphics source intentionally preserves the printed errors. Newly verified improvements include full-width line drawing, bounded color fill, common reverse cleanup and atomic invalid-second-endpoint rejection. Full Pascal runtime integration remains unverified.
