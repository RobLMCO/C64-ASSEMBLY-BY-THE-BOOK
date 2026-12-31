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
