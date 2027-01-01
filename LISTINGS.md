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

**This batch (excluding previously tested B6): 331 machine-code test units/variants attempted, 286 passes, 38 defects/discrepancies, 7 partial/limited. In addition, four printed B1 BASIC examples passed tokenizer and SID-register checks.** These totals count test units per book (including fragments and variants), not unique numbered listings across books; some books repeat examples or include separate BASIC hosts. Corrections are not included in original-unit counts. B6 separately had 11 units (10 pass, one defect with correction). Three books had no eligible native assembly units in their reviewed anchors. Unreviewed/non-executable material is not counted as a failure or a pass.

| Book | Test units | Pass | Defect / discrepancy | Partial | Scope and remaining work |
|---|---:|---:|---:|---:|---|
| [B1](./B1/INDEX.md) | 4 | 4 | 0 | 0 | BASIC tokenization; 84 numbered captions, 80 still unexecuted; printed 1-1 passes; existing repository transcription differs. |
| [B2](./B2/INDEX.md) | 66 | 65 | 1 | 0 | 66 opcode-matched entry points; 38 untested references (13 BASIC support + 25 others); 3 equivalents and 22 non-executable illustrations. |
| [B3](./B3/INDEX.md) | 31 | 25 | 4 | 2 | 69 candidate anchors reviewed; complete graphics, interactive and other larger programs pending. |
| [B4](./B4/INDEX.md) | 63 | 61 | 2 | 0 | Chapters 1–7; 7.8 intended diagnostic; 6.6 limited traversal; chapter 8 pending. |
| [B5](./B5/INDEX.md) | 26 | 25 | 1 | 0 | Includes full raster demo, plotting, macros and movement checks; C5/C10/C24 integration and library routines pending. |
| [B6](./B6/INDEX.md) | 11 | 10 | 1 | 0 | Prior B6 verification; 22 candidate pages reviewed; one corrected AND routine. |
| [B7](./B7/INDEX.md) | 2 | 1 | 1 | 0 | Macro fragment tests; comparison condition corrected; incomplete fragment not executable. |
| [B8](./B8/INDEX.md) | 7 | 7 | 0 | 0 | Macro mechanisms tested; unavailable table and string-print dependencies pending. |
| [B9](./B9/INDEX.md) | 5 | 4 | 1 | 0 | Includes actual 1541 file output; cursor-coordinate defect corrected; tape loader pending. |
| [B10](./B10/INDEX.md) | 2 | 2 | 0 | 0 | Two tutorial variants; cartridge monitor/ROM not tested. |
| [B11](./B11/INDEX.md) | 18 | 10 | 8 | 0 | 86 anchors classified; C64/portable 6502 mnemonic and DATA units; other computers and larger utilities separate. |
| [B12](./B12/INDEX.md) | 14 | 10 | 4 | 0 | 65 anchors reviewed; remaining peripheral, IRQ and tape/disk fixtures pending. |
| [B13](./B13/INDEX.md) | 4 | 4 | 0 | 0 | One mnemonic fragment and three DATA object routines; three other DATA examples pending. |
| [B14](./B14/INDEX.md) | 9 | 7 | 2 | 0 | 130-anchor first-pass review; large graphics/IRQ/disk/sound integration pending. |
| [B15](./B15/INDEX.md) | 42 | 36 | 6 | 0 | Partial sweep of 207 anchors/146 potential captions; 5 corrected variants passed; longer examples pending. |
| [B16](./B16/INDEX.md) | 11 | 6 | 2 | 3 | Byte-exact DATA payloads; BASIC/game host tests pending; two fire-flag issues. |
| [B17](./B17/INDEX.md) | 4 | 3 | 1 | 0 | One printed assembly failure; corrected SAVE verified only at KERNAL entry, not actual tape writing. |
| [B18](./B18/INDEX.md) | 10 | 6 | 2 | 2 | 56 anchors classified; mnemonic and DATA units; New BASIC, Moving Maze, MLX editor and Sketchpad integrations pending. |
| [B19](./B19/INDEX.md) | 1 | 1 | 0 | 0 | Shared demonstration across German/Italian manuals; cartridge-specific functionality not tested. |
| [B20](./B20/INDEX.md) | 8 | 5 | 3 | 0 | Pascal/6510 routines; full compiler, graphics and caller integration not verified. |
| [B21](./B21/INDEX.md) | — | — | — | — | 40 anchors classified as C/reference, not native assembly; separate compiler required. |
| [B22](./B22/INDEX.md) | — | — | — | — | 8 anchors classified as extended BASIC/reference; cartridge-specific execution not tested. |
| [B23](./B23/INDEX.md) | 8 | 8 | 0 | 0 | C64 macro mechanisms tested; C128/PRIMM and unavailable original macro body excluded. |
| [B24](./B24/INDEX.md) | — | — | — | — | 53 candidate anchors across two editions classified as BASIC/reference; no native assembly test claimed. |

The earlier December 31 report covers existing repository source files only; the January 1 tests additionally exercise book examples in the private test environment. In particular B1's printed Program 1-1 passed; the existing repository transcription omits its volume-enable statement and remains unchanged. Existing executable files were not changed in this pass. Further testing of the explicitly pending items and larger integrations is required; no candidate page count is presented as a passed listing count.
