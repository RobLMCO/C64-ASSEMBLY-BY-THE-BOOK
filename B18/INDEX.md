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

### Expanded verification (2027-01-01, continuation)

The previously open native-code integration tests were resumed against the same 293-page scan (SHA-256 `fa4e6feb47bd52e44eb68931abaf65cf8f10f140f0a115ca849f4d6161053d36`). Kick Assembler 5.25 and VICE x64sc 3.9 were again used; all file tests used synthetic data on disposable emulated 1541 disks, no user disk or original music. Four additional distinct units were checked; two prior units were extended, not counted again.

| PDF / printed page(s) | Unit | Expanded result |
|---|---|---|
| 46–48 / 38–40 | New BASIC ROM-patch program | **PASS.** Recovered exactly 305 helper bytes and all preceding ROM lookup/vector patches; publisher's total checksum 39,040 matched. Built the patched stock BASIC ROM image in RAM and helper at $C400 as Kick byte payloads. A typed SCREEN 1 reached $C40C through the actual BASIC tokenizer (token $95). A synthetic tokenized BASIC program entered by RUN executed SCREEN 1, WIPE, HUE 2,6, PLOT (0,0), PLOT (319,199), SCREEN 0: screen color bytes $26, lower-left bitmap byte $FE07=$80 and upper-right $E138=$01. VIC mode/character registers and bank restored to normal upon SCREEN 0. The original BASIC DATA loader and full joystick doodle-pad UI were not separately run. |
| 207–213 / 199–205 | Moving Maze native game engine | **PASS (initializer and actual IRQ path).** 197 DATA rows recovered, three code segments at $C000/$C300/$C600 (277/191/895 bytes; total 1,363), published checksum 188,431 matched. Kick packaged segments; VICE called the actual entry, installed IRQ vector $C300, copied charset RAM, and configured display/maze screen values. Real IRQ then entered $C300 and handed off to stock $EA31, incrementing counter $02 from 0 to 1. All audio muted. Full gameplay/score/joystick and linkage with Shuttle Escape not separately tested. |
| 279–280 / 271–272 | MLX SAVE helper | **PASS.** Both 12-byte native helpers assembled from the exact listed byte sequences. Recreated the BASIC OPEN/SETNAM/SETLFS fixture, invoked SAVE at $02A7, extracted the resulting D64 PRG independently: embedded load address $5000 and all five synthetic bytes matched. |
| 279–280 / 271–272 | MLX LOAD helper | **Original-address LOAD passes; relocation limitation and correction verified.** The LOAD entry $02B3 requested a different start ($5100) but the preceding OPEN left KERNAL secondary address $B9=$60; actual LOAD restored all five synthetic bytes to the file's embedded $5000 instead. Resetting $B9 to zero immediately before the KERNAL call caused the same file to load byte-for-byte at requested $5100, leaving $5000 untouched. The helper's original-address behavior is functional; do not claim relocated loading passes unchanged. Full BASIC editor UI, tape and error-message paths were not run. |
| 132–136 / 124–128 | High-Resolution Sketchpad line/fill helpers | **Broader component PASS.** The checksum-backed 3,234-byte payload ran original startup. Native line helper $956A drew (2,3)–(6,3), reverse vertical (4,6)–(4,2), and diagonal (1,1)–(5,5); exact expected bitmap bits matched in all three. Native flood-fill $96CE on an enclosed synthetic rectangle populated all expected interior bits ($7E across six rows), returned normally and drained the fill stack to zero. Full interactive UI/joystick, all mode/edge cases and the entire mnemonic listing remain unverified. This extends the existing unit. |
| 119–120 / 111–112 | Sketchpad LOAD/SAVE data subroutine | **PASS (actual sequential disk round trip).** The 292 object bytes packaged unchanged. Invoked source-style OPEN and the native SAVE/LOAD entry at $C9DC using disposable true-drive 1541 D64. The extracted SEQ file was 2,011 bytes and contained real border/background, 1,000 screen bytes, 1,000 color bytes and a compressed synthetic bitmap. LOAD into deliberately overwritten RAM restored every one of 8,001 bitmap bytes ($A000–$BF40) including sparse first/end values, every screen byte and every color-RAM low nibble. BASIC cursor blinking was disabled for the final comparison to avoid an unrelated cursor-color change; border/background also restored. Tape and file error branches not tested. This upgrades the existing partial unit to a scoped pass. |

**Cumulative B18 status:** 14 distinct native-code units checked; 10 scoped passes, one broader but still partial Sketchpad integration check, and three units with reproduced original-source defects or limitations (Copydown banking, Soundmaker duplicate register offset, MLX relocated LOAD). Each original defect/limitation has a locally tested correction. This resolves the named native-code gaps from the preceding pass at the scoped integration level, not all BASIC programs or every gameplay/UI/error path. No source body, ROM, disk or binary is published.


### Moving Maze game-engine functional retest (2027-01-01)

The original three native payloads (PDF 209–213; 1,363 bytes across $C000/$C300/$C600; checksum 188,431) were rebuilt with Kick Assembler 5.25 and tested under actual VICE x64sc 3.9 PAL and NTSC with the original initializer and a synthetic screen-digit fixture; sprites were disabled for predictable collision-free tests, audio muted. No BASIC host source or binary was published.

* **PASS, score/fuel arithmetic and neutral joystick:** after 16 completed native game-update intervals, the fuel digits went from 02000 to 01984, score 00000 to 00016, and player position remained 30/148.
* **PASS, right/fire input while running:** the emulated port-2 I/O simulation changed from released to right+fire; the self-modified IRQ interval threshold switched from 2 to 1, while the player-movement and droid interval thresholds switched from 1 to 2. Native update frequency doubled; X moved from 30 to 54, Y remained 148. This checks acceleration and speed scaling, not collision paths or real hardware controllers.
* **PASS, refill helper:** the actual $C89B helper changed 02000 to 03500, reset stored X to 25 and VIC Y to 148, advanced the maze's starting character, and reduced the refill increment parameter from 15 to 14.
* **PASS, game-over control path:** starting from one fuel unit, native countdown exhausted the digits, restored the KERNAL IRQ vector $EA31, and set the BASIC game-over flag $02 to $FF. The displayed digits wrap to 99999 internally before the BASIC game-over screen should clear them; the BASIC host itself was not executed.
* **DISCREPANCY, documented fuel rate:** after the first neutral update, successive groups of updates were approximately 29–30 per emulated second, on both tested TV standards, not the printed 60 units/second with fire released. The PAL 16-interval total was approximately 526,000 cycles, with one fuel unit consumed per update; the IRQ threshold halves the normal update frequency. The right+fire transition doubled that observed rate as documented, to approximately 60 per second. A retiming correction was not applied.

The previously counted Moving Maze scoped pass is reclassified as a documentation discrepancy, not a new assembly unit. Full BASIC loader, randomized wall generation, physical controller, collision rendering, and Shuttle Escape linkage remain unverified. **Current cumulative B18: 14 distinct native units, 9 scoped passes, 4 defects/discrepancies, 1 partial.**

## Actual source publication — batch 1 (2027-01-02)

[Downloadable source and verification notes](source/README.md): nine original source files covering eight historical units, two corrections; all eleven assembled using Kick Assembler 5.25 and retested using VICE 3.9. Seven original files pass scoped checks, two reproduce defects, and both corrections pass. Prior private test counts above remain historical; six historical units are still awaiting publication.

## Actual source publication — batch 2 (2027-01-02)

[Six remaining historical units and seven additional assembly source files](source/README.md) have now been published and assembled/retested. Source publication for the fourteen historically tested B18 units is complete (15 originals and three corrected variants, all assembled). Fresh checks cover the actual BASIC tokenizer dispatch, Sketchpad startup/plot/erase, a whole synthetic 1541 sequential SAVE/LOAD round trip, actual Moving Maze IRQ, and original/corrected MLX disk I/O. Moving Maze's previously observed documentation discrepancy remains without speculative correction; the full Sketchpad interactive UI remains partial. Historical test totals are unchanged.
