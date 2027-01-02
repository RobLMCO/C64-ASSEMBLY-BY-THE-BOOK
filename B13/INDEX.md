# B13: Mapping the Commodore 64 — Sheldon Leemon (1984)

292-page PDF; printed page offset +14. Address-map reference; page anchors do not reproduce routine bodies.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Zero page | 3 | 17 |
| Stack page | 45 | 59 |
| BASIC and KERNAL workspace | 49 | 63 |
| Screen RAM, sprite pointers and BASIC text | 79 | 93 |
| BASIC ROM and free RAM | 85 | 99 |
| VIC-II, SID, I/O and color memory | 119 | 133 |
| KERNAL ROM | 203 | 217 |
| Program entry | 249 | 263 |
| Screen locations | 253 | 267 |
| Color RAM locations | 254 | 268 |
| Screen codes | 261 | 275 |
| Keyboard codes | 263 | 277 |

## Candidate code-bearing PDF pages

Scanned the existing PDF text layer on all 292 pages; 4 pages yielded no text (including blank pages and illustrated dividers). 20 pages match at least four instruction-like or BASIC-statement-like lines. These are page anchors, not unique listings or proof of complete OCR.

28, 34, 55, 67, 68, 71, 74, 75, 96, 143, 145, 148, 151, 152, 153, 155, 158, 165, 206, 214

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and local verification (2027-01-01)

Reviewed all 20 indexed candidate pages in the 292-page PDF (SHA-256 `879aa5ea7a3629f53b2184f902bd0d9c98e009566556934c1ba98f2b89d3b92f`), following continuations on pp. 207 and 164 where relevant. This is an address-map reference, not a collection of individually numbered assembly listings. The tests below are of the actual source routines, kept local; independent harnesses supply entry/exit points, memory banking and test inputs. All four assembled with Kick Assembler 5.25 and passed the specific checks in PAL VICE x64sc 3.9. Three DATA-encoded examples remain pending; BASIC-only examples were classified, not executed.

| Printed page(s) | PDF page(s) | Unit | Kick 5.25 | VICE 3.9 | Verified observation/limit |
|---|---|---|---|---|---|
| 41 | 55 | F1 quote/insert-mode escape installer and keyscan hook (BASIC DATA) | PASS — 42 bytes match printed values | PASS | Installer updated $028F–$0290 to $036B and preserved prior vector; direct hook fixture with key code 4 cleared flags $C7/$D4/$D8, code 5 preserved them. The full BASIC loader and physical keyboard IRQ path were not exercised. |
| 137 | 151 | Raster high-bit wait, two-instruction fragment | PASS | PASS | A test-only RTS reached return at raster line 256, accumulator $9B. This verifies the stated off-screen wait condition on PAL. |
| 192–193 | 206–207 | Character-ROM to RAM copy (BASIC DATA) | PASS — 33 bytes match printed values | PASS | Entire $D000–$DFFF character ROM copied into RAM at $F000–$FFFF; a separate machine-code comparison of all 4,096 bytes matched; memory mapping restored to $37. Full BASIC visual demonstration not exercised. |
| 192–193 | 206–207 | Restore-screen-pointer NMI hook (BASIC DATA) | PASS — 10 bytes match printed values | PASS | Direct hook fixture preserved A=$7A, restored screen pointer $0288 to $04 and chained through saved vector. Physical RESTORE/NMI sequence not exercised. |
| 60–61 | 74–75 | 64word BASIC-token keyboard hook (BASIC DATA) | Pending | Pending | Requires full loader relocation and keyboard fixtures. |
| 138–139 | 152–153 | Raster color chart (BASIC DATA) | Pending | Pending | Requires timed visual/raster fixture; infinite display loop. |
| 150–151 | 164–165 | Mixed graphics modes/IRQ (BASIC DATA) | Pending | Pending | Requires raster-interrupt setup and visual fixture. |

**Other indexed pages:** 28, 34, 67–68, 71, 96, 143, 145, 148, 155, 158 and 214 contain BASIC examples rather than standalone 6510 mnemonic assembly; none are marked as assembled. The page 151 BASIC portion is likewise separate from its raster-wait fragment. The four passing units are not a claim that every machine-code example elsewhere in the book has been tested.

## Continued source verification (2027-01-01)

The three previously pending DATA-encoded routines were packaged from the visually checked, user-owned source bytes in Kick Assembler 5.25 and executed in PAL VICE x64sc 3.9. This completes bounded functional checks for all seven identified machine-code units in the 20 candidate anchors: seven built, six passed, one failed its stated objective. These DATA packages are object-byte reproductions for local testing, not new mnemonic source listings; no source bodies or binaries are published.

| Printed pages | PDF pages | Source unit | Build | VICE | Actual observation/limit |
|---|---|---|---|---|---|
| 60–61 | 74–75 | 64word keyboard-token hook | PASS (212 bytes; four documented relocation offsets applied for $C000 base) | FAIL toggle-off | Stock keyboard setup vector $028F/$0290 = $EB48; first toggle installed $C020. Direct shifted-A fixture reached the stock routine with six queued bytes (delete plus five expected keyword characters). Second toggle incorrectly set vector $48DC, instead of restoring $EB48. The two printed restore constants were checked against the scan; a local corrected fixture restored $EB48 exactly. Physical keys and full BASIC loader not exercised. |
| 138–139 | 152–153 | Raster color chart polling loop | PASS (37 exact DATA bytes) | PASS bounded | Actual VIC-II raster lines 90, 98 and 106 produced successive background colors 1, 2 and 3, with X counting 15, 14, 13. The routine is an intended continuous display loop, not a subroutine return; the accompanying BASIC chart artwork was not run. |
| 150–151 | 164–165 | Three-region raster interrupt routine | PASS (127 exact DATA bytes) | PASS bounded | Hardware IRQ installed vector $C032, preserving prior $EA31 in its workspace. Actual IRQ execution cycled X=2,1,0,2 at raster lines 50,130,172,50; next compare values loaded were 129,170,49,129; VIC bitmap/text/multicolor bits and background values transitioned as expected. This checks the live raster interrupt and registers, not a pixel-by-pixel comparison of the BASIC graphics demo. |

Earlier pending rows above are superseded by these concrete results. BASIC-only examples, and potentially unindexed references elsewhere in the book, remain outside this assembly-specific batch.


## Published source (2027-01-02)

[Seven original source units and one separately corrected variant, with fresh assembly and emulator evidence](source/README.md). Six are DATA-byte wrappers, one is the printed raster-wait mnemonic fragment. All eight assemble. Six original scoped passes, one original failed toggle-off vector, corrected stock-ROM version passes. BASIC host programs remain outside this assembly-specific publication.
