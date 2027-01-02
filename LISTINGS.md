# Source listing indexes

These indexes are derived from the C64 reference PDFs in the owner’s library. Each locator uses a **one-based PDF page**, and where available the printed page. The files are privately held; no private Drive links or PDF contents are published. Original demonstrations are clearly distinguished from the books’ numbered programs.

- [B1](./B1/INDEX.md): 84 listing locators (January 1 review)
- [B2](./B2/INDEX.md): 129 listing locators
- [B3](./B3/INDEX.md): 17 section locators and 69 OCR code-bearing page anchors
- [B4](./B4/INDEX.md): 80 listing locators
- [B5](./B5/INDEX.md): 31 listing locators

- [B6](./B6/INDEX.md): 18 section locators and 22 candidate code pages
- [B7](./B7/INDEX.md): 20 section locators and 4 candidate code pages
- [B8](./B8/INDEX.md): 22 section locators and 7 candidate code pages
- [B9](./B9/INDEX.md): 17 section locators and 9 candidate code pages
- [B10](./B10/INDEX.md): 14 section locators and 1 candidate code page

- [B11](./B11/INDEX.md): 16 section locators, 30 candidate numbered caption identifiers, 86 candidate code pages
- [B12](./B12/INDEX.md): 22 section locators, 0 candidate numbered caption identifiers, 65 candidate code pages
- [B13](./B13/INDEX.md): 12 section locators, 0 candidate numbered caption identifiers, 20 candidate code pages
- [B14](./B14/INDEX.md): 16 section locators, 0 candidate numbered caption identifiers, 130 candidate code pages
- [B15](./B15/INDEX.md): 21 section locators, 146 candidate numbered caption identifiers, 207 candidate code pages
- [B16](./B16/INDEX.md): 17 section locators, 103 candidate numbered caption identifiers, 124 candidate code pages

- [B17](./B17/INDEX.md): 12 section locators and 3 candidate code pages
- [B18](./B18/INDEX.md): 20 section locators, 33 candidate numbered identifiers and 56 candidate code pages
- [B19](./B19/INDEX.md): 18 section locators across the two language editions

- [B20](./B20/INDEX.md): 20 section locators and 48 candidate Pascal/6510 code pages
- [B21](./B21/INDEX.md): 23 section locators and 40 candidate C code pages
- [B22](./B22/INDEX.md): 20 section locators and 8 candidate extended BASIC code pages

- [B23](./B23/INDEX.md): 20 section locators and 8 candidate 6510 code pages
- [B24](./B24/INDEX.md): 85 section locators and 53 candidate BASIC code pages across two editions

Initial index totals across 24 reference titles (before January 1 review): 316 numbered listing locators, 312 additional candidate numbered caption identifiers, 430 section locators and 960 candidate code-bearing pages. These are different kinds of anchors and may overlap. Candidate caption matches and code page hits need manual confirmation; textless pages are identified in each new index.

Source books reserve publication rights. The indexes are finding aids. DEMO files are independently authored examples illustrating the documented topics; they are not purported transcriptions. The existing B1 program remains unchanged.

The source review includes distinct language and edition variants within their parent title; an alternate HESMON scan was reconciled. Three application/game manuals without direct coding references were omitted.

## Assembly and VICE verification (2026-12-31)

**2026-12-31 verification:** Kick Assembler 5.25 and VICE x64sc 3.9 were run against every existing source listing. Ten assembly demonstrations assembled and passed the emulator checks; the Tic Tac Toe draft failed assembly. Two BASIC V2 listings tokenized and ran in VICE; the original sound listing returned to READY but failed the sound objective because volume never became nonzero. The independent SID exercise passed. Source files are unchanged. Location-only references are not executable listings and are not marked as verified.

[Per-listing results, build hashes, and repeat instructions](DEMO_VALIDATION.md).


## Source-PDF verification status (2027-01-01)

The B6 procedure has now been applied to all 23 other reference-title indexes with results recorded in each. The following is a **checkpoint, not whole-book certification**. Testing used Kick Assembler 5.25 and PAL VICE x64sc 3.9; original mnemonic source was adapted privately where necessary, and printed object-byte DATA payloads were separately packaged and checked. Each index specifies source page, actual observations, prerequisites and scope. A pass is a bounded, documented functional or expected diagnostic check; a partial result records a narrower component check. The defects/discrepancies column includes original assembly failures and runtime or documentation-objective failures, not local corrected retests. No source bodies, binaries, or private PDF links were published.

**Initial batch (excluding previously tested B6): 331 machine-code test units/variants attempted, 286 passes, 38 defects/discrepancies, 7 partial/limited. In addition, four printed B1 BASIC examples passed tokenizer and SID-register checks.** These totals count test units per book (including fragments and variants), not unique numbered listings across books; some books repeat examples or include separate BASIC hosts. Corrections are not included in original-unit counts. B6 separately had 11 units (10 pass, one defect with correction). Three books had no eligible native assembly units in their reviewed anchors. Unreviewed/non-executable material is not counted as a failure or a pass.

**Continuation checkpoint (January 1):** 82 additional original native machine-code units/variants attempted across B2–B4, B12–B15, B18, B20 and B23. The updated cumulative machine-code totals, including B6, are **424 attempts, 356 scoped passes, 60 original defects/discrepancies, 8 partial or limited**. Changes from the preceding checkpoint are +82 attempts, +60 passes, +21 defects, +1 partial (net; B18 upgrades an earlier partial to a scoped pass). In addition, six B16 BASIC hosts were actually executed (3 scoped passes, 2 initial-position discrepancies with local corrections, 1 analog-input partial), and the existing B6 wedge passed its full BASIC-interpreter integration retest. The four earlier B1 BASIC tests and six B16 host tests are not counted in the native totals. B20's 27 integrated dispatcher scenarios are not individual listings or extra unit counts. The next batch will continue feasible remaining nonmusic native code rather than repeat completed tests.

**Second continuation checkpoint (January 1):** 22 additional native units/variants attempted across B3, B5, B11, B14 and B15, yielding 15 newly scoped passes and seven newly reproduced discrepancies. B18 additionally reclassifies one previously scoped pass after the full Moving Maze PAL/NTSC fuel-rate test, so net changes are +22 attempted, +14 pass, +8 discrepancies, and no change to partials. Cumulative native totals including B6 are **446 attempts, 370 scoped passes, 68 defects/discrepancies, 8 partial or limited**. Six additional BASIC hosts were exercised separately: five B2 supports (3 pass, 1 discrepancy, 1 partial) and the B6 file-transfer menu (screen path pass; disk-output path discrepancy corrected and verified). These and the earlier B1/B16 host tests do not add to native counts. Further known feasible nonmusic native units remain in B3/B4/B5/B14/B15; the B16 IRQ runtime remains partial. Original code and binaries remain private.

**Final scoped native-verification checkpoint (January 1):** 51 additional original units/variants attempted in B3, B4, B5 and B15, with 39 newly scoped passes and 12 reproduced defects/discrepancies. B16 upgraded two previously partial native units (two-sprite IRQ and interactive Automatic Proofreader) to scoped passes; its additional BASIC loader also passed separately. B14 remaining disk/printer chapter review identified no independently runnable new native code. **Cumulative native machine-code totals including B6: 497 attempts, 411 scoped passes, 80 defects/discrepancies, 6 partial/limited.** Net change since last checkpoint: +51 attempts, +41 passes, +12 discrepancies, -2 partials. All 24 reference-title indexes reviewed and updated; 20 titles have native test units, one has BASIC-only tests, and three have no eligible native code in reviewed anchors. Separate BASIC-host counts: B1 four, B2 five, B6 two, B16 seven (18 host examples total; not included in the machine-code total). Corrections and variant scenarios are separately documented and not double-counted. The scoped native campaign is complete: known prioritized independently testable nonmusic source has been exercised; remaining unindexed snippets, BASIC-only programs/hosts, original proprietary tools, physical peripherals, OCR-ambiguous Supermon generator and music-specific material are not certified. No further automated continuation is scheduled.

| Book | Cumulative test units | Pass | Defect / discrepancy | Partial | Scope and remaining work |
|---|---:|---:|---:|---:|---|
| [B1](./B1/INDEX.md) | 4 | 4 | 0 | 0 | BASIC tokenization; 84 numbered captions, 80 still unexecuted; printed 1-1 passes; existing repository transcription differs. |
| [B2](./B2/INDEX.md) | 89 | 84 | 3 | 2 | All 129 locators dispositioned; 5 BASIC support hosts tested separately (3 pass, 1 discrepancy, 1 partial); 8 support hosts pending; 2 CNT setup-only; music excluded. |
| [B3](./B3/INDEX.md) | 39 | 28 | 9 | 2 | Complete Descent of a Sprite tested; original bitmap defect reproduced and local correction verified. Remaining unindexed/host work separate; music excluded. |
| [B4](./B4/INDEX.md) | 107 | 89 | 18 | 0 | Chapter 1–8 anchors and Chapter 9 native exercise answers dispositioned; BASIC drivers and physical cassette separate. |
| [B5](./B5/INDEX.md) | 43 | 41 | 2 | 0 | C1 library macros and C24 graphics/state units verified; full mixed-audio game, larger dependency fragments and macro variants separate. |
| [B6](./B6/INDEX.md) | 11 | 10 | 1 | 0 | Full wedge host passed; file-transfer host disk-to-screen passes, original disk-to-disk filename defect corrected. Supermon generator OCR insufficient. |
| [B7](./B7/INDEX.md) | 2 | 1 | 1 | 0 | Macro fragment tests; comparison condition corrected; incomplete fragment not executable. |
| [B8](./B8/INDEX.md) | 7 | 7 | 0 | 0 | Macro mechanisms tested; unavailable table and string-print dependencies pending. |
| [B9](./B9/INDEX.md) | 5 | 4 | 1 | 0 | Includes actual 1541 file output; cursor-coordinate defect corrected; tape loader pending. |
| [B10](./B10/INDEX.md) | 2 | 2 | 0 | 0 | Two tutorial variants; cartridge monitor/ROM not tested. |
| [B11](./B11/INDEX.md) | 27 | 17 | 10 | 0 | Nine additional control-flow/addressing fragments; two discrepancies; remaining illustrative/other-system/BASIC material separate. |
| [B12](./B12/INDEX.md) | 25 | 19 | 6 | 0 | Additional KERNAL, keyboard/serial and 1541 checks; cassette setup failures; raw serial, printer and physical devices pending. |
| [B13](./B13/INDEX.md) | 7 | 6 | 1 | 0 | All seven identified units bounded-tested; live raster IRQ passes, token-hook restoration defect locally corrected. |
| [B14](./B14/INDEX.md) | 15 | 10 | 5 | 0 | Disk/printer chapters and appendix loaders reviewed; no further independently runnable native unit identified; BASIC UI/peripherals separate. |
| [B15](./B15/INDEX.md) | 68 | 56 | 12 | 0 | Prioritized graphics, file I/O, controller and IRQ native units verified; remaining physical devices, tape, BASIC interfaces and unindexed fragments. |
| [B16](./B16/INDEX.md) | 11 | 8 | 2 | 1 | Two-sprite IRQ and interactive Automatic Proofreader upgraded to passes; seven separate BASIC hosts; only physical paddle accuracy partial. |
| [B17](./B17/INDEX.md) | 4 | 3 | 1 | 0 | Original SAVE has missing X and wrong KERNAL call; corrected real 1541 disk variant passed; tape untested. |
| [B18](./B18/INDEX.md) | 14 | 9 | 4 | 1 | Moving Maze engine PAL/NTSC integration: game state/refueling/IRQ tested; fuel-rate documentation discrepancy reclassifies one prior pass; UI pending. |
| [B19](./B19/INDEX.md) | 1 | 1 | 0 | 0 | Shared demonstration across German/Italian manuals; cartridge-specific functionality not tested. |
| [B20](./B20/INDEX.md) | 9 | 5 | 4 | 0 | One added original full graphics package fails syntax; normalized integration tested in 27 scenarios (19 pass, 2 observations, 6 fail); local fixes verified. |
| [B21](./B21/INDEX.md) | — | — | — | — | 40 anchors classified as C/reference, not native assembly; separate compiler required. |
| [B22](./B22/INDEX.md) | — | — | — | — | 8 anchors classified as extended BASIC/reference; cartridge-specific execution not tested. |
| [B23](./B23/INDEX.md) | 11 | 11 | 0 | 0 | 60 pages reviewed; extra hybrid output, conditional assembly and indirect JMP guard pass; C128/proprietary dependencies excluded. |
| [B24](./B24/INDEX.md) | — | — | — | — | 53 candidate anchors across two editions classified as BASIC/reference; no native assembly test claimed. |

The earlier December 31 report covers existing repository source files only; the January 1 tests additionally exercise book examples in the private test environment. In particular B1's printed Program 1-1 passed; the existing repository transcription omits its volume-enable statement and remains unchanged. Existing executable files were not changed in these passes. Remaining limitations are identified above and in each index; no candidate page count is presented as a passed listing count.


## Downloadable source publication (2027-01-01 ET)

The owner has confirmed redistribution permission. Actual book-source files are now being added separately from the earlier test indexes and independent demonstrations. [Source publication tracker](SOURCE_PUBLICATION.md) distinguishes the published files and retests from the prior 497 private test units. Start with [B6 actual .asm files](B6/source/README.md).


B18 source publication for its 14 historical native units is complete: [15 originals, three corrected variants, and fresh verification notes](B18/source/README.md).

B16 source publication for all 11 historical native units is complete: [11 originals, two corrected entry variants, and fresh verification notes](B16/source/README.md).
