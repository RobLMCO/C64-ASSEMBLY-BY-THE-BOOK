# B6: Machine Language for the Commodore 64 and Other Commodore Computers — Jim Butterfield (1984)

Source: Brady Communications Company, 350-page scan. The table of contents and program-location references are finding aids, not exact copies. The original section locators below used a nominal 13-page offset; subsequent review found repeated pages, so later PDF offsets need individual confirmation.

| Topic | Printed page | PDF page |
|---|---|---|
| Machine-language fundamentals | 1 | 14 |
| Output and loops | 23 | 36 |
| Flags, logic and input | 39 | 52 |
| Arithmetic and subroutines | 57 | 70 |
| Address modes | 71 | 84 |
| BASIC interoperability | 91 | 104 |
| Stack and interrupts | 111 | 124 |
| Timing, I/O and debugging | 131 | 144 |
| Instruction set reference | 147 | 160 |
| Machine characteristics | 155 | 168 |
| Memory maps | 161 | 174 |
| Character sets | 215 | 228 |
| Exercises | 225 | 238 |
| Floating point format | 231 | 244 |
| Recovery techniques | 233 | 246 |
| Supermon construction | 237 | 250 |
| Interface adapter chips | 245 | 258 |
| Disk reference | 309 | 322 |

## Candidate code-bearing pages

Automated scan of all 350 PDF pages (OCR for image-only sources). The following 22 PDF pages contain at least four instruction-like or BASIC-statement-like lines. These are candidate page anchors, not unique program counts or confirmed transcriptions; OCR and pattern matching may miss or misidentify listings.

3, 25, 48, 73, 74, 76, 77, 129, 136, 137, 139, 146, 152, 156, 162, 164, 165, 172, 174, 262, 263, 266

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B6_CH3_DEMO_HEX_NIBBLE.asm](B6_CH3_DEMO_HEX_NIBBLE.asm) | PASS | PASS | Ran all 256 possible input bytes through VICE; $C101 matched uppercase hexadecimal character for the low nibble in every case; input at $C100 unchanged. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Book-page verification — 2027-01-01

All 22 previously indexed candidate PDF pages were reviewed against the user's 350-page scan, with adjoining pages consulted where a routine crossed a page break. The scan contains repeated printed pages; a fixed printed-page offset is not reliable throughout the document. The verified source locations below are physical PDF page numbers (one-based), with printed numbers given separately. These are test-unit counts, not a claim that the whole book has only eleven routines.

### Candidate-page disposition

| PDF page(s) | Finding |
|---|---|
| 3 | Opcode reference table; no standalone program. |
| 25 (continuation 26) | Byte exchange; executable. |
| 48 (see 45–48) | Character-output loop and BASIC DATA packaging; one assembly routine. |
| 73 | Eight-bit and sixteen-bit addition fragments; separately tested. |
| 74 | Eight-bit subtraction fragment; tested. |
| 76, 77 | Shift/rotate illustrations; no complete standalone listing. |
| 129 | Stack-directed jump and table-driven dispatch fragment. |
| 136, 137 | CHRGET description and symbolic routine; tested at C64 zero-page addresses. |
| 139 (see 138–139) | BASIC ampersand command wedge and vector installer. |
| 146, 156 (see 145–146 or 155–156) | Same timing/AND loop; duplicate scan, counted once. |
| 152, 162 (see 152–153 or 162–163) | Same BASIC launcher and assembly file-transfer loop; duplicate scan, counted once. |
| 164, 165 | Instruction-set recap; no standalone program. |
| 172, 174 | Instruction reference; no standalone program. |
| 262, 263, 266 (see 260–266) | Supermon BASIC generator DATA, not independent assembly source; needs separate full generator verification. |

### Executable test units

Kick Assembler 5.25 assembled **11/11** local test units. VICE x64sc 3.9 (PAL, stock BASIC/KERNAL ROM) gave **10 functional passes and 1 functional failure**. Short teaching fragments were made callable with a minimal local wrapper/return, and symbolic operands or dispatch-table data were supplied only where necessary. Tests of these fragments are not claims that they are published standalone PRGs. A separate py65 CPU test checked arithmetic and CHRGET edge cases. The original published source and generated binaries are not redistributed here.

| Test unit | Printed / PDF pages | Kick | VICE | Evidence |
|---|---|---|---|---|
| Byte exchange | 12–13 / 25–26 | PASS | PASS | Values $36 and $91 exchanged before BRK; no monitor-ROM assumption. |
| Character output | 32–35 / 45–48 | PASS | PASS | HELLO appears in C64 screen memory; loop terminates after six characters including carriage return. |
| 8-bit addition | 60 / 73 | PASS | PASS | $FF + 1 yielded $00 with carry; 65,536 operand pairs checked in CPU test. |
| 16-bit addition | 60 / 73 | PASS | PASS | $FFFF + 1 yielded $0000 with carry; 10,049 boundary/seeded pairs checked in CPU test. |
| 8-bit subtraction | 61 / 74 | PASS | PASS | 0 - 1 yielded $FF with carry clear; 65,536 operand pairs checked in CPU test. |
| Stack-directed jump | 116 / 129 | PASS | PASS | Execution reached $2469, stack balanced. |
| Stack-table dispatch | 116 / 129 | PASS | PASS | Two fixture table entries reached $2469 and $3578. |
| CHRGET | 123–124 / 136–137 | PASS (C64 addressing adaptation) | PASS | Pointer crossed a page boundary, skipped a space, returned digit $39 with carry clear; 256 CPU cases confirmed output/flags. Explicit zero-page operands prevent a forward-reference encoding from shifting the self-modifying pointer. |
| BASIC command wedge | 125–126 / 138–139 | PASS | PASS (isolated integration) | Installer set BASIC vector to $033C, preserved previous vector; ampersand path printed exactly 10 stars, advanced text pointer, and chained through a test sentinel. Ordinary character path preserved text pointer and did not print stars. Full BASIC program execution was not independently exercised. |
| 100-byte AND/timing loop | 132–133 / 145–146 or 155–156 | PASS | **FAIL as printed** | All-$FF input returned accumulator $00 instead of $FF, because initial A is zero. Loop finished with X=$64. CPU instruction-cycle count was 1,177 including RTS (excluding caller JSR and interrupts), not the printed 1,171. The loop reads $17E0–$1843 inclusive. A local correction initializing A to $FF returned $33 on a mixed-data fixture, as expected. |
| File-transfer loop | 139–140 / 152–153 or 162–163 | PASS | PASS | A separately constructed KERNAL channel-open/close harness read a real 1541 D64 sequential file through the book's assembly routine and produced all nine fixture characters on the C64 screen. No data loss at EOF. A separate mocked KERNAL test checked status preservation. The printed BASIC menu itself was not tested. |

The previously verified independent hex-nibble demonstration remains a separate executable in this repository. No new book-derived source files have been published; validation results are recorded by page and test unit.

### Full BASIC interpreter integration retest (2027-01-01, continuation)

The original ampersand-command wedge (printed pp. 125–126; PDF pp. 138–139, 350-page source SHA-256 `1577c598da1fd4144e9484a526e22a32683c888f4e246f4feb8e627f6074d596`) was rebuilt at its original $033C–$0374 addresses using Kick Assembler 5.25. The three-line printed BASIC driver was tokenized using VICE petcat 3.9, with a separate installer call and end-of-program sentinel supplied as harness lines. The test invoked RUN through the actual C64 keyboard buffer on stock PAL VICE x64sc 3.9; the interpreter reached the end sentinel in 2,198,649 total monitor cycles, and the installed BASIC vector was $033C. Screen RAM independently confirmed the first numerical result (34), a line of exactly ten asterisks at $0540, the following result (11), a second line of exactly ten asterisks at $0590, and the printed closing message at $05B8–$05C1. **PASS, full printed BASIC-driver integration**, rather than the earlier isolated vector fixture. This retest upgrades the existing wedge unit's coverage; no additional distinct assembly unit is counted. The Supermon generator remains separate and requires reliable transcription of its full DATA stream and relocation checks; no generated monitor binary or book source is published.


### Full file-transfer BASIC menu follow-up (2027-01-01)

The printed BASIC menu (p. 139, PDF 152) and complete native file routine (pp. 139–140, PDF 152–153) were privately tokenized with petcat 3.9 and assembled at the printed $0A00–$0A1E addresses using Kick Assembler 5.25. Actual PAL VICE x64sc 3.9 ran the full BASIC program via its keyboard buffer; a terminal SYS sentinel was added only to observe completion and the variable-start pointers were set beyond the native routine as instructed. Three disposable true-drive 1541 fixtures were independently checked:

| Original or corrected menu route | Result | Evidence |
|---|---|---|
| Original disk → screen | PASS | Real BASIC input prompts accepted D, IN, S; all nine synthetic input bytes appeared on screen, terminal sentinel reached, and the open-file count returned to zero. |
| Original disk → disk | **FAIL intended output** | Input IN and requested output OUT accepted; the program reached the terminal sentinel and closed all files, but the actual D64 directory had no OUT. The original line 220 uses the input filename variable rather than the separately entered output filename. Input IN remained byte-identical. |
| Corrected disk → disk | PASS | Local variable substitution in the OPEN filename expression created separate OUT SEQ. The independently extracted nine bytes matched IN exactly; input still unchanged, and all files closed. |

The tape output expression uses the same wrong filename variable, identified by visual review, but the tape transport was not executed. This is one additional BASIC host integration with a reproduced output-path discrepancy and a successful local correction; the prior native file-transfer loop passes and B6 native totals remain **11 attempted, 10 pass, 1 defect**. The Supermon generator's seven source pages (PDF 260–266) were re-rendered and OCR'd; most DATA rows contained recognition ambiguity, and the complete generator was not reconstructed or executed. No original source or binaries were published.


### Downloadable book source — 2027-01-01

[Actual assembly files, correction, and verification evidence](source/README.md). The eleven original native units have now been published with the owner’s confirmed redistribution permission, plus the separately identified corrected AND-loop variant. All twelve assemble with Kick Assembler 5.25; ten of eleven original units pass the new bounded VICE retests, the original AND loop fails as printed, and the correction passes. Earlier historical statements about private-only source reflect the earlier campaign.
