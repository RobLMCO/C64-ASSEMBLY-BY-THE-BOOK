# B8: Merlin 64: The Macro Assembler for the Commodore 64 — Glen Bredon (1984)

122-page scanned instruction manual from Roger Wagner Publishing. Contents and coding page locator only; source program bodies and utility binaries are not reproduced. Printed page offset +10.

| Topic | Printed page | PDF page |
|---|---|---|
| Introduction to assembly | 1 | 11 |
| System requirements | 3 | 13 |
| Getting started: assembly and entry commands | 5 | 15 |
| Saving/running programs | 14 | 24 |
| Editor command mode | 23 | 33 |
| Edit mode | 36 | 46 |
| Assembler and number format | 41 | 51 |
| Source format and expressions | 42 | 52 |
| Immediate values and addressing modes | 44 | 54 |
| Pseudo-ops and directives | 46 | 56 |
| Listings and output formatting | 50 | 60 |
| Strings and data | 52 | 62 |
| Data allocation | 54 | 64 |
| Conditionals | 61 | 71 |
| Macros | 64 | 74 |
| Macro definitions and library | 66 | 76 |
| Memory map and technical information | 71 | 81 |
| Disassembly commands | 82 | 92 |
| Labeler | 87 | 97 |
| Utilities | 95 | 105 |
| Cross-reference utilities | 97 | 107 |
| Cycle timing | 103 | 113 |

## Candidate code-bearing pages

Automated scan of all 122 PDF pages (OCR for image-only sources). The following 7 PDF pages contain at least four instruction-like or BASIC-statement-like lines. These are candidate page anchors, not unique program counts or confirmed transcriptions; OCR and pattern matching may miss or misidentify listings.

54, 67, 75, 76, 77, 78, 79

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and functional verification (2027-01-01)

All seven candidate pages reviewed from the 122-page source scan (SHA-256 `aeb7d28cf7dc5ba1e2c9668f1a487429799d22dfa21e6f2273ccb89f920b897a`). Native Merlin macro directives were translated to Kick syntax or expanded in private test fixtures; Merlin's own assembler/parser was not executed.

| PDF page (printed) | Test unit | Kick 5.25 / VICE 3.9 PAL result |
|---|---|---|
| 54 (44) | Four-entry table membership loop | PASS: $BC found, $99 rejected; external branch destinations supplied by harness |
| 67 (57) | Four repeated accumulator shifts | PASS: $12 → $20 |
| 76–77 (66–67) | Byte transfer macro | PASS: $23 copied |
| 76–77 (66–67) | Nested double-byte transfer | PASS: $2345 fixture bytes copied to respective addresses ($23/$45) |
| 77 (67) | Nested POKE/HTAB example | PASS: horizontal cursor byte $D3 became $11 |
| 78 (68) | Two swaps with scratch location | PASS: initial $06/$07/$1000 = $11/$22/$33; final $33/$11/$22 |
| 79 (69) | Move macro with indirect-indexed and immediate-indexed calls | PASS: copied $45 and wrote $03 to indexed target; fixture supplied pointer/addresses |

Seven distinct test units passed assembly and actual VICE functional checks. PDF 75 contains a reused-label fragment dependent on unspecified tables and subroutine; not executed. PDF 79's string-print macro relies on an unspecified SENDMSG implementation and embedded-string return convention; not assembled as a complete program. No original program bodies or binaries published.


### Downloadable source publication — 2027-01-01 ET

[Actual assembly files and verification results](source/README.md). Published 7 original native test units with the owner's confirmed redistribution permission. Kick Assembler 5.25 assembled all files; VICE x64sc 3.9 retested 7 original passes. Historical private-source statements describe the earlier verification campaign.
