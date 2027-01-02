# B23: Buddy 64/128 Assembly Development System — Chris Miller (Click Here Software, 1990)

All 81 PDF pages OCR screened; printed page is PDF page minus one. C64/6510 topics are indexed below; some shared sections also discuss C128 features. The C128-specific Labelgun section begins at PDF page 52, Z80 at page 68, and C Power 128 shell at page 74; these are not included in the C64 candidate count.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Introduction | 2 | 3 |
| Development system components | 4 | 5 |
| Memory management (C128 and C64) | 6 | 7 |
| Getting started | 9 | 10 |
| Warm-up exercise | 10 | 11 |
| Assembly statement format | 11 | 12 |
| Symbol assignments | 12 | 13 |
| Expressions | 15 | 16 |
| Addressing modes | 16 | 17 |
| Assembler errors | 17 | 18 |
| Assembler directives | 21 | 22 |
| Macro definitions | 34 | 35 |
| Macros | 43 | 44 |
| Temporary labels | 48 | 49 |
| 6510 instruction sets and addressing | 53 | 54 |
| Development environments (C128 extensions noted) | 58 | 59 |
| Sequential source files | 61 | 62 |
| Converting source to ASCII | 62 | 63 |
| Disassembler | 63 | 64 |
| Source package discussion | 66 | 67 |

## Candidate code-bearing pages

8 pages with at least four numbered 6510 instruction-like OCR lines, excluding the opcode reference and C128-only chapters. These are candidate anchors, not unique verified programs; some mixed-platform examples may require C128 hardware.

14, 16, 17, 26, 35, 40, 45, 49

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page and runtime verification (2027-01-01)

Verified source: Buddy_64-128_1990_Click_Here_Software.pdf, 81 physical PDF pages, SHA-256 `bcde7a66d9532722caf2f244f8f533db678aefd2980b16a98283c105334a623e`. All eight candidate pages and relevant adjacent pages were locally OCR-read (PDF pages 10–18, 25–27, 34–36, 39–41, 44–46, 48–50). Code was transcribed/adapted privately from the owner’s PDF, not published. The original Buddy assembler and installed macros were not used.

| Printed / PDF page(s) | Source candidate | Kick 5.25 | VICE x64sc 3.9 PAL result |
|---|---|---|---|
| 10 / 11 | Warm-up KERNAL character-output loop (adjacent exercise) | PASS | PASS: actual C64 CHROUT produced all 11 expected screen bytes for HELLO WORLD |
| 13 / 14 | Individual expression instructions | N/A | Unconnected syntax examples; no standalone program |
| 13 / 14 | RTS-directed transfer | PASS, symbol resolved | PASS: fixture target returned marker $5A through original caller's stack |
| 15 / 16 | Self-modifying JSR operand | PASS, immediate high/low byte syntax normalized | PASS: patched call reached destination and returned marker $6B |
| 15 / 16 | Additional expression/character encoding fragments | N/A | Not a complete executable unit |
| 16 / 17 | Addressing mode and opcode examples | N/A | Reference examples, not a sequence |
| 25 / 26 | Relocation via offset assembly, direct screen output | PASS using Kick pseudopc | PASS in C64 RAM fixture: 19 bytes copied to $0B00, executed there, produced five expected screen bytes for HELLO and returned; the book's C128 cassette-buffer/bank workflow was not exercised |
| 34 / 35 | Add immediate to 16-bit pointer macro | PASS with equivalent Kick macro | PASS: $20FE + 2 became $2100 |
| 35 / 36 | Conditional absolute-jump macro (adjacent page) | PASS with equivalent Kick macro | PASS: both zero and nonzero paths reached distinct expected markers $B1/$B2 |
| 39 / 40 | Inline string printer using C128 PRIMM ($FF7D) | N/A | C128-specific KERNAL entry; not eligible for C64 x64sc execution |
| 44 / 45 | &FILL macro invocation, with &MOVE continued on PDF 46 | BLOCKED | Macro body/generated machine code absent from manual excerpt; requires original software/macros, not an invented replacement |
| 48 / 49 | Nested X/Y delay with temporary backward labels | PASS | PASS: both counters finished zero and returned |
| 49 / 50 | Increment 16-bit pointer with temporary forward label (adjacent page) | PASS | PASS: $32FF became $3300 |

**Result:** 8 distinct executable test units (including three adjacent examples) assembled and passed actual VICE functional checkpoints, in a private combined harness. The emulator stopped at the final expected breakpoint with completion marker $A5. Test scope is the assembly mechanisms and adapted C64 behavior shown above, not Buddy's native assembler or macro installation. The source has no usable text layer; OCR review is restricted to the stated anchors and adjacent pages. Other noncandidate examples are not certified. No original or derivative book listing or binary has been committed.

## Further native-C64 source review (2027-01-01)

The same private PDF was reverified against the source hash above. An additional 36 noncandidate pages were OCR-read: physical PDF 1–9, 19–24, 28–33, 37–38, 42–43, 47, 51, and 59–67. Together with the earlier 24 pages this covers 60 physical pages (1–51 and 59–67); pages 52–58 and 68–81 belong to excluded C128-specific sections/reference material and are not certified.

Three additional testable assembly mechanisms were found in the newly inspected pages, translated privately to Kick Assembler 5.25 and run in VICE x64sc 3.9 PAL:

| Printed / PDF | Test unit | Kick | VICE observation |
|---|---|---|---|
| 31 / 32 | Hybrid BASIC/ML example's character-output tail routine | PASS | PASS: fixture provided PETSCII X ($58) at the declared data location; the actual KERNAL CHROUT tail call wrote screen code $18 and returned to caller. The proprietary .BAS symbol-resolution/export workflow was not executed. |
| 41 / 42 | Conditional assembly alternating branches | PASS | PASS: equivalent Kick conditional translation built both FLAG values and actual CHROUT wrote screen codes for ABC! and 123!, consecutively. This verifies the generated C64 behavior, not Buddy's native pseudo-op interpreter. |
| 41–42 / 42–43 | Conditional guard against 6502 indirect-JMP page-wrap | PASS | PASS: pointer initially at $C0FF was shifted to $C100 by an inserted NOP; nonboundary pointer at $C1FD remained there. Actual indirect jumps reached both intended destinations, then returned distinct register markers $7B/$8C. |

Other newly inspected pages do not establish further independently runnable native C64 units: PDF 29–30 describes C128 relocated-zero-page register and callback integration, 46–47 requires Buddy's proprietary BUDDYSYMS/MESSAGE/NEWLINE and assembler state, 51 illustrates overlapping temporary labels with placeholder instructions rather than a defined callable program, 59–65 describes editor/disassembler tooling and externally supplied source, and 66 is an addressing-width example. Short syntax fragments elsewhere are references, not executable listings.

**Cumulative B23:** 11 source test units (8 previous + 3 newly tested) assembled and passed their scoped VICE checks. Original Buddy assembler, C128 examples, separately supplied macros and source files remain untested. No original source, derivative listing or binary has been committed.

## Published source and retest (2027-01-02)

[Actual Kick Assembler source files and verification evidence](source/README.md). All eleven original native units pass their scoped checks. The earlier publication restrictions in the historical checkpoints describe the status at those dates; the owner has since confirmed redistribution permission. No original book scans, ROMs or generated binaries are included.
