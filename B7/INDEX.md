# B7: The Commodore 64 Macro Assembler Development System (Commodore, 1982)

75 PDF pages. Assembler/editor/debugger reference, not a software distribution. Printed page numbers (offset +8) were checked against the table of contents and actual page headings.

| Topic | Printed page | PDF page |
|---|---|---|
| Instruction syntax and address modes | 3 | 11 |
| Symbolic addressing | 5 | 13 |
| Constants | 6 | 14 |
| Relative addressing | 7 | 15 |
| Indexed indirect | 8 | 16 |
| Indirect indexed | 9 | 17 |
| Assembler directives | 10 | 18 |
| Macro capabilities | 14 | 22 |
| Object and listing outputs | 17 | 25 |
| DOS Wedge commands | 19 | 27 |
| Source editing | 22 | 30 |
| Assembling a source file | 27 | 35 |
| Loading object files | 30 | 38 |
| Monitor/debugging | 32 | 40 |
| Operating system memory map | 40 | 48 |
| I/O register map | 44 | 52 |
| 6500 opcodes | 53 | 61 |
| Sample assembler output | 55 | 63 |
| Assembler error messages | 57 | 65 |
| Editor and monitor commands | 64 | 72 |

## Candidate code-bearing pages

Automated scan of all 75 PDF pages (OCR for image-only sources). The following 4 PDF pages contain at least four instruction-like or BASIC-statement-like lines. These are candidate page anchors, not unique program counts or confirmed transcriptions; OCR and pattern matching may miss or misidentify listings.

14, 22, 61, 62

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and functional verification (2027-01-01)

Reviewed all four indexed candidate pages (14, 22, 61, 62), plus printed-page 15–16 macro continuations and the assembler output sample (PDF 23–24, 63–64). Source: 75-page PDF, SHA-256 `8e1b9fa4236b9e9155a713a9914649dda9d8d9902c5e8acae311f3be424c78f7`. The original development-system disk was not tested.

| PDF page (printed) | Unit | Kick 5.25 | VICE x64sc 3.9 / PAL |
|---|---|---|---|
| 22 (14) | 16-bit increment macro, expanded in test harness | PASS | PASS: $12FF → $1300 → $1301 |
| 24 (16) | Less-than branch macro, expanded as printed | PASS | **FAIL intended comparison**: below/equal/above $20 yielded branch decisions 0/1/1 rather than 1/0/0 |
| 24 (16) | Local correction, branch on carry clear | PASS | PASS: same inputs yielded 1/0/0 |

Two distinct original executable fragments tested; one works, one has a tested correction. PDF 14 gives isolated addressing/literal syntax; 61–62 are opcode tables, not executable routines. PDF 23 describes macro naming/storage syntax. PDF 63–64 is an incomplete assembler-output excerpt with missing symbols and continuation; not independently executable. Macro syntax was adapted to Kick or expanded; the original assembler's macro parser was not tested. No source bodies or binaries were uploaded.


### Downloadable source publication — 2027-01-01 ET

[Actual assembly files and verification results](source/README.md). Published 2 original native test units and 1 separately identified corrected variant with the owner's confirmed redistribution permission. Kick Assembler 5.25 assembled all files; VICE x64sc 3.9 retested 1 original passes, 1 original defect and a passing corrected variant. Historical private-source statements describe the earlier verification campaign.
