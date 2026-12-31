# B11: Machine Language for Beginners — Richard Mansfield (1983)

257-page PDF; the scan has gaps, including material for other computer models, and discontinuous printed numbering after printed page 166. The index uses available pages only; no missing portions reconstructed.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Getting started | 1 | 15 |
| Instruction fundamentals | 7 | 21 |
| Machine-language monitor | 23 | 37 |
| Address modes | 37 | 51 |
| Arithmetic | 53 | 67 |
| Instruction set | 63 | 77 |
| Using BASIC routines | 91 | 105 |
| Program construction | 97 | 111 |
| Replacing BASIC operations | 121 | 135 |
| Opcode reference | 149 | 163 |
| C64 memory map (available portion of Appendix B) | 193 | 181 |
| Assembler reference | 223 | 193 |
| Disassembler reference | 237 | 201 |
| Numeric tables | 243 | 207 |
| Supermon 64 (available portion of Appendix F) | 319 | 217 |
| Wedge utility | 335 | 233 |

## Caption-derived numbered references

30 distinct matched identifiers from the existing PDF text layer. These are candidate caption matches, not confirmed code transcriptions. Repeated references may occur; OCR can misread identifiers.

| Identifier (as extracted) | PDF pages |
|---|---|
| Program 1-1 | 11 |
| Program 1-2 | 11 |
| Program 1-3 | 11 |
| Program 1-4 | 12 |
| Program 1-5 | 12 |
| Program I-6 | 12 |
| Program 2-1 | 24 |
| Program 2-2 | 25 |
| Program 2-3 | 29 |
| Program 2-4 | 30 |
| Program 2-6 | 33 |
| Program 2-7 | 34 |
| Program 2-8 | 34 |
| Program 2-9 | 35 |
| Program 2-10 | 35 |
| Program 2-11 | 36 |
| Program 4-1 | 51 |
| Program 4-2 | 58 |
| Program 4-3 | 64 |
| Program 5-1 | 74 |
| Program 6-1 | 87 |
| Program 7-1I | 109 |
| Program 8-1 | 123, 125 |
| Program 8-2 | 126 |
| Program 8-3 | 133 |
| Program 8-4 | 133 |
| Program 8-5 | 134 |
| Program C-2 | 197 |
| Program D-1 | 201 |
| Program D-2 | 204 |

## Candidate code-bearing PDF pages

Scanned the existing PDF text layer on all 257 pages; 13 pages yielded no text (including blank pages and illustrated dividers). 86 pages match at least four instruction-like or BASIC-statement-like lines. These are page anchors, not unique listings or proof of complete OCR.

11, 12, 17, 18, 24, 25, 29, 30, 31, 33, 41, 46, 60, 61, 62, 70, 72, 73, 80, 85, 86, 89, 90, 91, 92, 93, 94, 97, 98, 100, 103, 107, 108, 124, 133, 134, 135, 136, 139, 140, 141, 142, 143, 144, 145, 146, 150, 151, 152, 153, 154, 158, 159, 160, 161, 164, 165, 166, 167, 168, 169, 170, 171, 173, 174, 175, 176, 177, 178, 179, 180, 197, 202, 205, 206, 215, 217, 218, 234, 235, 239, 240, 242, 244, 246, 247

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).
