# Source listing indexes

These indexes are derived from the C64 reference PDFs in the owner’s library. Each locator uses a **one-based PDF page**, and where available the printed page. The files are privately held; no private Drive links or PDF contents are published. Original demonstrations are clearly distinguished from the books’ numbered programs.

- [B1](./B1/INDEX.md): 76 listing locators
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

Combined across 24 reference titles: 316 earlier numbered listing locators, 312 additional candidate numbered caption identifiers, 430 section locators and 960 candidate code-bearing pages. These are different kinds of anchors and may overlap. Candidate caption matches and code page hits need manual confirmation; textless pages are identified in each new index.

Source books reserve publication rights. The indexes are finding aids. DEMO files are independently authored examples illustrating the documented topics; they are not purported transcriptions. The existing B1 program remains unchanged.

The source review includes distinct language and edition variants within their parent title; an alternate HESMON scan was reconciled. Three application/game manuals without direct coding references were omitted.

## Assembly and VICE verification (2026-12-31)

**2026-12-31 verification:** Kick Assembler 5.25 and VICE x64sc 3.9 were run against every existing source listing. Ten assembly demonstrations assembled and passed the emulator checks; the Tic Tac Toe draft failed assembly. Two BASIC V2 listings tokenized and ran in VICE; the original sound listing returned to READY but failed the sound objective because volume never became nonzero. The independent SID exercise passed. Source files are unchanged. Location-only references are not executable listings and are not marked as verified.

[Per-listing results, build hashes, and repeat instructions](DEMO_VALIDATION.md).
