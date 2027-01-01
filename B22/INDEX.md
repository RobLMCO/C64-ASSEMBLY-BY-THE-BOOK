# B22: Super Expander 64 — Commodore Electronics Ltd. (date not stated in the inspected text)

BASIC extension reference for graphics, sprites, controller input and general sound effects. No proprietary cartridge ROM or musical program data reproduced. 76 PDF pages, printed page offset +9; existing text layer screened.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Getting started | 1 | 10 |
| Text and graphics | 3 | 12 |
| Display modes | 4 | 13 |
| Colors | 6 | 15 |
| Points and lines | 8 | 17 |
| Shapes | 11 | 20 |
| Text and graphics together | 15 | 24 |
| Shape storage | 17 | 26 |
| Sprite graphics | 20 | 29 |
| Sprite designer | 21 | 30 |
| Sprite attributes | 23 | 32 |
| Saving sprite shapes | 27 | 36 |
| Animation | 28 | 37 |
| Collision handling | 30 | 39 |
| Game controller I/O | 33 | 42 |
| Programmable keys | 36 | 45 |
| Sound-effect controls | 38 | 47 |
| Programming notes | 43 | 52 |
| Command reference | 46 | 55 |
| Sample programs | 54 | 63 |

## Candidate code-bearing pages

8 pages with four or more extended BASIC statement-like lines; recognition and syntax matching can miss or misidentify listings. These are candidate page anchors, not unique programs. Only graphics/control programming pages are counted, excluding sound/music examples. 

14, 16, 25, 28, 35, 41, 43, 44

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page classification (2027-01-01)

Verified source: super-expander-64-manual.pdf; 76 physical PDF pages; SHA-256 `fa3f236c3c04900913bf4083624bfcd7418be0d025a29dba5df2a27eed0d3a4d`. All eight indexed non-music candidate pages reviewed in the PDF text layer:

| PDF page | Disposition |
|---:|---|
| 14 | GRAPHIC/RGR display-mode examples, extended BASIC |
| 16 | RCLR color examples, extended BASIC |
| 25 | Text on graphics screen, extended BASIC |
| 28 | Shape placement/merging, extended BASIC |
| 35 | Sprite attribute reference and examples, extended BASIC |
| 41 | Sprite collision reference and examples, extended BASIC |
| 43 | Paddle input examples, extended BASIC |
| 44 | Light-pen input examples, extended BASIC |

**Kick Assembler / VICE assembly test: N/A (0 eligible units in these eight anchors).** These examples use cartridge-specific BASIC commands/functions, not 6510 assembly. Execution would require a lawfully supplied compatible Super Expander 64 cartridge image and the appropriate VICE configuration; no cartridge ROM was fetched or test performed. No music or sound examples included in this review. Text-layer coverage was 73/76 pages; no claim is made about unseen noncandidate material.
