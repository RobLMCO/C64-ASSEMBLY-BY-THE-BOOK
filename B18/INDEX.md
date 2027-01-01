# B18: COMPUTE!'s First Book of Commodore 64 Sound and Graphics — multiple authors (1983)

293 PDF pages; printed offset +8. Article-specific lookup coordinates and code-page candidates for graphics and general sound-device programming. Musical program data and the music-composition section are not extracted.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Graphics overview | 3 | 11 |
| Character graphics | 19 | 27 |
| Graphics memory via BASIC | 28 | 36 |
| High-resolution graphics | 35 | 43 |
| Graphics memory mapping | 43 | 51 |
| Bitmap fundamentals | 52 | 60 |
| Drawing program | 75 | 83 |
| Extended background color | 78 | 86 |
| Mixed display modes | 83 | 91 |
| High-resolution drawing tools | 91 | 99 |
| Custom character sets | 139 | 147 |
| Font editor | 153 | 161 |
| Advanced character graphics | 171 | 179 |
| Sprite editing | 183 | 191 |
| Sprite animation | 187 | 195 |
| Maze graphics | 198 | 206 |
| Sound effects and interaction | 209 | 217 |
| SID programming introduction | 211 | 219 |
| SID programming follow-up | 217 | 225 |
| Machine-language editor appendix | 269 | 277 |

## Candidate code-bearing pages

56 PDF page anchors from the extracted text using a threshold of four instruction-like or BASIC-statement-like lines. Not a unique program count; recognition and pattern matching can miss or misidentify listings.

19, 22, 25, 28, 30, 32, 33, 34, 35, 36, 37, 38, 41, 55, 58, 81, 89, 90, 96, 97, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 138, 139, 140, 141, 142, 154, 156, 192, 194, 201, 202, 204, 205, 207, 208, 210, 211, 212, 213, 218, 230

## Candidate numbered captions

33 locally numbered identifiers. Article start PDF page disambiguates repeated numbering across articles; repeated captions remain candidate references, not confirmed transcriptions.

| Article start PDF page | Identifier | Reference PDF pages |
|---:|---|---|
| 11 | Program 1 | 15 |
| 11 | Program 2 | 16 |
| 11 | Program 3 | 18 |
| 11 | Program 4 | 19 |
| 11 | Program 5 | 19 |
| 11 | Program 6 | 22 |
| 11 | Program 7 | 25 |
| 27 | Program 1 | 29, 32 |
| 27 | Program 2 | 30, 33 |
| 36 | Program 2 | 39, 41 |
| 36 | Program 1 | 40 |
| 43 | Program 2 | 46, 48 |
| 43 | Program 1 | 46 |
| 43 | Program 3 | 48 |
| 51 | Program 1 | 58 |
| 51 | Program 2 | 58 |
| 83 | Program 1 | 83 |
| 83 | Program 2 | 84 |
| 86 | Program 2 | 89, 90 |
| 86 | Program 1 | 89 |
| 91 | Program 1 | 94, 96 |
| 91 | Program 2 | 94, 97 |
| 99 | Program 2 | 107, 119 |
| 99 | Program 3 | 107, 120 |
| 99 | Program 1 | 108 |
| 179 | Program 1 | 183 |
| 179 | Program 2 | 183 |
| 179 | Program 3 | 184 |
| 179 | Program 4 | 185 |
| 206 | Program 1 | 207 |
| 206 | Program 2 | 213 |
| 219 | Program 1 | 222 |
| 219 | Program 2 | 223 |

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## PDF source verification (2027-01-01)

All 56 indexed candidate code pages were manually classified from the 293-page owner-held PDF, with adjacent pages reviewed to resolve program boundaries (not a complete audit of every page in the book). Additional page anchors found include 46–48, 59, 82, 98, 107–121, 137, 143–145, 183–187 and 278–281. Kick Assembler 5.25 and VICE x64sc 3.9 (PAL, stock C64 ROMs) were used. Source mnemonics were assembled where legible; checksum-backed decimal/MLX listings were built as Kick byte payloads, which verifies binary recovery, not conversion of an entire original mnemonic listing. Original source files, binaries, and musical data remain private.

### Reviewed candidate-page dispositions

| PDF pages | Classification |
|---|---|
| 19, 22, 25 | BASIC character, color and border examples. |
| 28, 30, 32–35, 36–38, 41 | BASIC graphics, graph/typing drills, POKE graphics and game demonstrations. |
| 55, 58 | Character ROM copying and memory-bank BASIC wrapper; machine-code continuation / NMI helper on 59. |
| 81 | Bitmap Utility BASIC loader and 6510 data; continuation on 82. |
| 89, 90 | BASIC extended-background-window example and raster color-chart machine-code payload. |
| 96, 97 | Mixed-mode raster utility DATA and BASIC drivers; alternate parameters on 98. |
| 122–136, 138–142 | Sections of the same High-Resolution Sketchpad source (not separate programs). Complete decimal MLX alternative on 108–118; distinct load/save payload on 119–120. |
| 154, 156 | BASIC character-definition examples. |
| 192, 194, 201, 202, 204, 205 | BASIC sprite editor / animation and sprite shape data, not independently executable assembly. |
| 207, 208, 210–213 | Moving Maze BASIC game and machine-code data continuations; separate integration required. |
| 218 | BASIC fanfare example, not an assembly program; no musical sequence extracted or played. |
| 230 | Soundmaker 2 BASIC wrapper with machine-code SID register transfer routine. Only silent synthetic register fixtures used. |

### Build and execution checks

| PDF / printed page(s) | Unit | Status and observed evidence |
|---|---|---|
| 55 / 47, repeated on 59 / 51 | Character ROM copy | **PASS.** The 33-byte mnemonic build ran under a fixture enforcing character-ROM banking and interruption safety. Saved all 4,096 bytes from destination RAM $F000–$FFFF; exact match against VICE's character ROM. BASIC loader not separately executed. |
| 59 / 51 | RESTORE/NMI screen-pointer helper | **PASS.** Assembled the 10-byte helper at $CFF4. With a test previous vector, $0288 became $04, accumulator $42 and stack were preserved, and control reached the old vector. Full physical NMI delivery was not exercised. |
| 81–82 / 73–74 | Bitmap Utility | **PASS.** Recovered 292 object bytes; printed loader checksum 38,745 (including terminator) matched. Rebuilt as Kick byte payload. Entered all four commands using a real BASIC-ROM text-pointer fixture: 0 cleared bitmap RAM, 1 filled color screen with $10, 2 set pixel (0,0) to bit $80, 3 cleared that bit. |
| 90 / 82 | Raster color chart | **PASS.** 37 object bytes loaded; observed the real VIC raster at scan lines 90 and 98 with background colors 1 and 2, respectively. The intended repeating display loop was stopped at a breakpoint. |
| 96–98 / 88–90 | Mixed-mode raster utility, two variants | **PASS (IRQ initialization and first interrupt).** Both 127-byte parameter variants packaged. Real KERNAL IRQ vector changed to $C032, previous IRQ vector $EA31 preserved, VIC raster IRQ enabled, and execution reached handler at raster line 49. Full screen rendering and all later IRQ phases not separately checked. |
| 108–118, 120–145 / 100–110, 112–137 | High-Resolution Sketchpad | **PARTIAL PASS.** All 539 MLX rows passed the publisher's address-plus-byte checksum after verifying one OCR misread against the source listing. 3,234 bytes packaged (includes padding). Actual program entry accepted RETURN and reached the main loop at $9167, generated address/mask tables, and the plotting helper at $94C2 set pixel (9,10) at $A14A to $40, color byte $8C29 to $35, and cleared the pixel leaving color unchanged. Full mnemonic assembly, joystick UI, line/fill algorithms and disk/tape operations not exhaustively verified. |
| 119–120 / 111–112 | Separate Sketchpad LOAD/SAVE data subroutine | **PARTIAL PASS.** Recovered 292 bytes and built a Kick byte payload. Pointer helper at $CAEC advanced $A0FF to $A100 with carry clear; $BF3F to $BF40 with carry clear; $BF40 to $BF41 with carry set. Full file transfer/compression and BASIC loader not exercised. |
| 183, 185–186 / 175, 177–178 | Copydown | **FAIL in nondefault VIC configuration; correction verified.** 84 object bytes and printed checksum 10,131 matched a mnemonic build. With bank 0 and character base $3000 the original appeared to work. With VIC bank 1 and character base $6000 requested, original still overwrote $3000: it banks out I/O before reading the VIC/CIA registers, so character ROM bytes are read instead. Reordering the banking locally produced a full byte-for-byte match of the first 2,048 character-ROM bytes at the requested $6000 destination. |
| 184, 186–187 / 176, 178–179 | Separate character-set raster interrupt | **PASS (initialization / first branch).** 96 object bytes, checksum 10,328 matched. Installation set IRQ vector $C076 and enabled VIC IRQ; real interrupt reached $C094 with character register $17 and background color 1, matching fixture values. No full display/UI sign-off. |
| 230 / 222 | Soundmaker 2 SID register shadow transfer | **FAIL as printed; correction verified.** The offset table on BASIC line 160 duplicates offset 11 and omits 22 (confirmed against the PDF image). Kick mnemonic build and VICE write trace using synthetic muted register values recorded 25 actual stores but only 24 distinct addresses; $D40B was written twice and $D416 omitted. Replacing the second 11 with 22 locally produced 25 distinct writes, covering $D400–$D418 exactly once. No music was generated or tested. |

**Summary:** 10 distinct machine-code units checked in this pass (including the two mixed-mode parameter variants as one unit): six passed their stated scoped functional checks, two passed partial component checks, and two printed defects were reproduced and corrected in the test environment. This is not a claim that all programs in the book are verified. The additional New BASIC ROM-patch program (PDF 46–48), Moving Maze machine-code game integration (PDF 207–213 plus continuation as applicable), MLX editor BASIC program with embedded helpers (278–281), and full Sketchpad interactive/LOAD-SAVE verification remain open; all BASIC-only articles were classified rather than executed. All corrections remain local and no original program data or binaries have been published.
