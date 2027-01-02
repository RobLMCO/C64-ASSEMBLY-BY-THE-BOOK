# B9: Assembler/Monitor 64 — Lothar Englisch (Abacus/Data Becker, 1984)

69-page PDF, first printing September 1984. Printed page offset +4. User manual reference only; no proprietary source code or package software distributed.

| Topic | Printed page | PDF page |
|---|---|---|
| Assembler operation | 2 | 6 |
| Expressions | 6 | 10 |
| Pseudo-ops | 10 | 14 |
| Conditional assembly | 16 | 20 |
| Listing and output directives | 19 | 23 |
| Sample program | 29 | 33 |
| Macros | 32 | 36 |
| Error messages | 41 | 45 |
| Monitor command summary | 50 | 54 |
| Disassembly | 53 | 57 |
| Executing code | 54 | 58 |
| Searching memory | 55 | 59 |
| Loading and memory display | 56 | 60 |
| Breakpoints and registers | 57 | 61 |
| Saving machine code | 58 | 62 |
| Transfer memory and breakpoint | 59 | 63 |
| Single-step debugging | 60 | 64 |

## Candidate code-bearing pages

Automated scan of all 69 PDF pages (OCR for image-only sources). The following 9 PDF pages contain at least four instruction-like or BASIC-statement-like lines. These are candidate page anchors, not unique program counts or confirmed transcriptions; OCR and pattern matching may miss or misidentify listings.

33, 36, 38, 40, 41, 43, 50, 51, 53

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and functional verification (2027-01-01)

Reviewed all nine indexed candidate pages (33, 36, 38, 40, 41, 43, 50, 51, 53), adjacent continuations and object listings on PDF 34, 37, 39, 42, 44, 52. Source: 69-page PDF, SHA-256 `b4755ff3ee3b610cd6734620ef351d125a48ffc27be9ddab36d4ce10fe5bcb87`.

| PDF page (printed) | Program/fragment | Kick 5.25 | Actual VICE x64sc 3.9 PAL functional result |
|---|---|---|---|
| 33–34 (29–30) | Zero-page to screen copy | PASS | PASS: fixture $80/$81/$FF = $36/$91/$A5 at screen $0610/$0611/$068F, color = white at checked addresses; 256-byte loop returned |
| 36–38 (32–34) | 16-bit increment macro | PASS | PASS: $12FF → $1300 → $1301 |
| 38 (34) | RAM mapping macro | PASS | PASS: CPU port $37 → $36, restored by harness |
| 40–43 (36–39) | Cursor/text macro demonstration | PASS | **FAIL intended position**: first text row 10 col 10 correct; second appears row 20 col 0 rather than row 0 col 20, because row/column zero-page stores are interchanged |
| 40–43 (36–39) | Local correction of cursor stores | PASS | PASS: two actual screen strings present at $059A and $0414; old wrong location blank |
| 50–52 (46–48) | Custom object-output routine | PASS | PASS: actual emulated 1541 sequential file contained `3412A9FF8D0004` for supplied start address $1234 and bytes $A9 $FF $8D $00 $04; KERNAL open/output/close exercised with synthetic assembler buffer fixture. Standalone hex formatter also yielded 00A5FF on screen. |

Five original assembly units tested: four passed, one failed intended behavior with correction tested. PDF 43 repeats the macro output with listing suppression; PDF 53 is a separate BASIC tape loader and SYMPRINT description (not independently tested). The original assembler callback invocation and tape loader were not exercised; output was verified on a real emulated 1541 disk image, not cassette. Original tool-specific directives adapted to Kick. No book source/binary bodies uploaded.


### Downloadable source publication — 2027-01-01 ET

[Actual assembly files and verification results](source/README.md). Published 5 original native test units and 1 separately identified corrected variant with the owner's confirmed redistribution permission. Kick Assembler 5.25 assembled all files; VICE x64sc 3.9 retested 4 original passes, 1 original defect and a passing corrected variant. Historical private-source statements describe the earlier verification campaign.
