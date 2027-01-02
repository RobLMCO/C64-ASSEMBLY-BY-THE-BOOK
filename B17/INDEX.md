# B17: Assembler/Disassembler per il Commodore 64 — A. Bleasby (1985)

Italian translation of Commodore 64 Machine Code Assembler/Disassembler, McGraw-Hill. 24 PDF pages; printed offset +2; OCR using English recognition, so Italian text may be misrecognized. No proprietary utility software distributed.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Assembler overview | 3 | 5 |
| Assembly operation | 4 | 6 |
| Source input | 5 | 7 |
| Syntax and source features | 6 | 8 |
| Pseudo-operations | 10 | 12 |
| Tokenization and listing generation | 12 | 14 |
| Errors | 13 | 15 |
| Example programs | 14 | 16 |
| Disassembler introduction | 15 | 17 |
| Disassembler operation | 16 | 18 |
| Numeric input and function keys | 17 | 19 |
| Single-step disassembly and output | 18 | 20 |

## Candidate code-bearing pages

3 PDF page anchors from the extracted text using a threshold of four instruction-like or BASIC-statement-like lines. Not a unique program count; recognition and pattern matching can miss or misidentify listings.

9, 10, 16

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## PDF source verification (2027-01-01)

Reviewed all three indexed candidate pages (PDF 9, 10 and 16), plus adjacent pages 8, 11 and 17. PDF edition: 24 pages. The textless PDF was rendered and OCR was checked visually for the damaged SAVE operand. Tests used local transcriptions, Kick Assembler 5.25 and VICE x64sc 3.9 (PAL, stock C64 ROMs). No source or binary is published.

| PDF / printed page | Classification / verification | Evidence |
|---|---|---|
| 9 / 7 | Assembler syntax examples only | Branch and label operand illustrations, not complete programs. |
| 10 / 8 | 16-bit addition fragment: PASS | Assembled with fixture labels and RTS; $00FF + $FF01 produced $0000 with carry set. |
| 11 / 9 | Self-modifying jump fragment: PASS | Assembled with a return harness and executed; the target operand changed from $6000 to $5000. The modified jump itself was not executed. |
| 16 / 14 | SAVE example: FAIL as printed; correction partially verified | The indexed load in line 170 is missing the index register after the comma; Kick Assembler rejected it. Adding X locally assembled successfully. The emulator reached the printed KERNAL call address $FFDB with A=$FB, start pointer $3039 (12345), X/Y=$31/$D4 (54321), filename length 9, logical/physical/secondary addresses 1/1/1. Further review found a second printed error: $FFDB is SETTIM, not SAVE (the correct SAVE entry is $FFD8). Tape writing was not exercised; do not mark full SAVE behavior as passed. |
| 17 / 15 | Pointer increment / KERNAL CHROUT: PASS | The complete continuation listed here was assembled. A pointer initialized to $51FF advanced to $5200, read character $41, and the actual ROM CHROUT placed its screen code $01 at $04F0; returned to caller. |

**Summary:** four distinct units examined; three assembled and passed their stated functional checks, one original source failed assembly; the partially corrected SAVE build passed parameter-level testing only, and a second incorrect KERNAL call address was identified. Remaining syntax examples are not independently executable. The proprietary assembler/disassembler utility itself was not tested.

### SAVE follow-up (2027-01-01)

Actual ROM readback in VICE confirms $FFD8 jumps to $F5DD (SAVE) and $FFDB to $F6E4 (SETTIM). Corrected both printed defects locally: the missing X index and the wrong KERNAL entry. A controlled disk variant retained the routine logic, changing only the device to 8 and range to the synthetic five-byte fixture $5000–$5004. Kick Assembler 5.25 assembled it; VICE x64sc 3.9 executed the real KERNAL SAVE with carry clear. The disposable 1541 D64 file was then independently extracted and contained the correct two-byte load address $5000 followed by all five fixture bytes. **Corrected disk variant PASS; original printed routine remains FAIL.** Source device 1 tape transport was not tested. No new unit counted and no corrected listing or binary published.

## Published source and retest (2027-01-02)

[Actual Kick Assembler source files and verification evidence](source/README.md). Four original units and one corrected SAVE variant; three originals pass, original SAVE fails assembly; corrected entry and actual adapted disk write verified. The earlier publication restrictions in the historical checkpoints describe the status at those dates; the owner has since confirmed redistribution permission. No original book scans, ROMs or generated binaries are included.
