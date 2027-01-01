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
