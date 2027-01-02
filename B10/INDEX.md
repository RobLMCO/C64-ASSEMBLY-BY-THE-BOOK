# B10: HESMON 64 — Terry Peterson, Human Engineered Software

18-page scan. Copyright notice 1982 on PDF page 17; filename identifies 1983. PDF page coordinates only. Tutorial/access-command reference; no cartridge software or program bodies reproduced.

| Topic | Printed page | PDF page |
|---|---|---|
| Monitor beginner tutorial | — | 2 |
| Register inspection and modification | — | 3 |
| Example machine-language output loop | — | 4 |
| Command reference | — | 5 |
| Breakpoint and tracing examples | — | 6 |
| Disassembly example | — | 7 |
| Search sequence command | — | 9 |
| Memory display | — | 10 |
| Output/print command | — | 11 |
| Save command | — | 12 |
| Single step | — | 13 |
| Returning to BASIC | — | 14 |
| Monitor cautions | — | 15 |
| Command summary appendix | — | 16 |

## Candidate code-bearing pages

Automated scan of all 18 PDF pages (OCR for image-only sources). The following 1 PDF pages contain at least four instruction-like or BASIC-statement-like lines. These are candidate page anchors, not unique program counts or confirmed transcriptions; OCR and pattern matching may miss or misidentify listings.

3

## Alternate scan

A 20-page English scan names Terry Peterson on its title page. Its tutorial and command pages correspond to the 18-page scan above; for the original PDF pages 2–16, the alternate coordinates are 3–17 (offset +1). The copyright notice is on alternate PDF page 19. This is a redundant scan of the same manual, not another unique book.

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and functional verification (2027-01-01)

Reviewed the indexed candidate PDF page 3, neighboring tutorial pages 2–4 and command pages 5–7. Source: 18-page scan, SHA-256 `f1ac3a1297d0796e933ef58944f414f8e84ea0504f3d6b7bc3fe871cda6be5d0`.

| PDF page | Tutorial unit | Kick 5.25 / VICE x64sc 3.9 PAL |
|---|---|---|
| 3 | Register output at $1200 | PASS: initialized A=$48 X=$49 Y=$2E; actual KERNAL CHROUT produced screen codes $08 $09 $2E (HI.); VICE stopped at original BRK address |
| 4 | Continuous-print modification | PASS: three complete loop iterations observed at breakpoint; screen showed HI.HI.HI. |

Two distinct variants assembled and exercised. Page 2 describes registers; pages 5–7 primarily describe monitor commands, not additional complete standalone code. The cartridge's own BRK/RESTORE handling and monitor interface were not tested; VICE monitor breakpoints substituted for HESMON stop control. No original code bodies or binaries published.


### Downloadable source publication — 2027-01-01 ET

[Actual assembly files and verification results](source/README.md). Published 2 original native test units with the owner's confirmed redistribution permission. Kick Assembler 5.25 assembled all files; VICE x64sc 3.9 retested 2 original passes. Historical private-source statements describe the earlier verification campaign.
