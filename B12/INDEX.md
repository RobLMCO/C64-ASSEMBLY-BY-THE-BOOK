# B12: Commodore 64 Programmer's Reference Guide — Commodore (1982; third printing 1983)

504 PDF pages; printed-to-PDF offsets vary through the scan, so use the explicit coordinates. Opening text pages used where illustrated divider text is unavailable.

| Topic | Printed page | PDF page |
|---|---:|---:|
| BASIC programming | 2 | 20 |
| BASIC keyword reference | 30 | 47 |
| Graphics overview | 100 | 116 |
| Video memory locations | 101 | 117 |
| Sprite enable control | 134 | 150 |
| Sound hardware programming | 184 | 199 |
| Machine language introduction | 210 | 225 |
| Indexed addressing | 223 | 238 |
| Subroutines | 228 | 243 |
| Opcode reference | 232 | 247 |
| Memory management | 260 | 275 |
| KERNAL overview | 268 | 283 |
| Callable KERNAL routines | 272 | 287 |
| Invoking machine code from BASIC | 307 | 322 |
| Memory map | 310 | 325 |
| I/O programming | 336 | 351 |
| BASIC abbreviations | 374 | 388 |
| Screen codes | 376 | 390 |
| VIC-II register map | 391 | 405 |
| 6510 specifications | 402 | 416 |
| VIC-II specifications | 436 | 450 |
| SID specifications | 457 | 471 |

## Candidate code-bearing PDF pages

Scanned the existing PDF text layer on all 504 pages; 10 pages yielded no text (including blank pages and illustrated dividers). 65 pages match at least four instruction-like or BASIC-statement-like lines. These are page anchors, not unique listings or proof of complete OCR.

37, 38, 42, 43, 44, 53, 54, 58, 62, 63, 64, 65, 68, 70, 80, 87, 88, 93, 94, 95, 96, 102, 111, 130, 162, 163, 164, 165, 169, 175, 182, 197, 239, 240, 247, 248, 267, 268, 269, 270, 292, 299, 302, 303, 304, 306, 308, 309, 310, 311, 313, 317, 318, 321, 360, 361, 362, 371, 372, 386, 427, 428, 429, 430, 431

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B12_DEMO_COPY_TEXT_ROW.asm](B12_DEMO_COPY_TEXT_ROW.asm) | PASS | PASS | A deterministic 40-byte RAM pattern ($C100–$C127) copied exactly to $C140–$C167; input and all surrounding checked guard bytes unchanged. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).
