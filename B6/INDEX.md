# B6: Machine Language for the Commodore 64 and Other Commodore Computers — Jim Butterfield (1984)

Source: Brady Communications Company, 350-page scan. The table of contents and program-location references are finding aids, not exact copies. All page references use the book’s printed numbering and PDF page offset 13.

| Topic | Printed page | PDF page |
|---|---|---|
| Machine-language fundamentals | 1 | 14 |
| Output and loops | 23 | 36 |
| Flags, logic and input | 39 | 52 |
| Arithmetic and subroutines | 57 | 70 |
| Address modes | 71 | 84 |
| BASIC interoperability | 91 | 104 |
| Stack and interrupts | 111 | 124 |
| Timing, I/O and debugging | 131 | 144 |
| Instruction set reference | 147 | 160 |
| Machine characteristics | 155 | 168 |
| Memory maps | 161 | 174 |
| Character sets | 215 | 228 |
| Exercises | 225 | 238 |
| Floating point format | 231 | 244 |
| Recovery techniques | 233 | 246 |
| Supermon construction | 237 | 250 |
| Interface adapter chips | 245 | 258 |
| Disk reference | 309 | 322 |

## Candidate code-bearing pages

Automated scan of all 350 PDF pages (OCR for image-only sources). The following 22 PDF pages contain at least four instruction-like or BASIC-statement-like lines. These are candidate page anchors, not unique program counts or confirmed transcriptions; OCR and pattern matching may miss or misidentify listings.

3, 25, 48, 73, 74, 76, 77, 129, 136, 137, 139, 146, 152, 156, 162, 164, 165, 172, 174, 262, 263, 266

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B6_CH3_DEMO_HEX_NIBBLE.asm](B6_CH3_DEMO_HEX_NIBBLE.asm) | PASS | PASS | Ran all 256 possible input bytes through VICE; $C101 matched uppercase hexadecimal character for the low nibble in every case; input at $C100 unchanged. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).
