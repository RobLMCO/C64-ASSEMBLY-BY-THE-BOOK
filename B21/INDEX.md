# B21: Super C for the C-128 or C-64 — Franz J. Hauck and Thomas Eirich (1986)

Companion C compiler, linker and machine-level interface reference; C examples are indexed separately from 6510 assembly. 303 PDF pages, printed page offset +12; existing text layer screened.

| Topic | Printed page | PDF page |
|---|---:|---:|
| Tutorial introduction | 3 | 15 |
| Command processor | 5 | 17 |
| C source editor | 15 | 27 |
| Edit, compile, link and execute | 27 | 39 |
| C language introduction | 37 | 49 |
| Expressions and declarations | 48 | 60 |
| Control structures | 60 | 72 |
| Program organization | 69 | 81 |
| Pointers and arrays | 81 | 93 |
| Structures and unions | 89 | 101 |
| Programming environment | 96 | 108 |
| Monitors | 109 | 121 |
| Compiler reference | 140 | 152 |
| Linker reference | 150 | 162 |
| Program startup and errors | 155 | 167 |
| Program memory layout | 162 | 174 |
| Library reference | 163 | 175 |
| Graphics library | 189 | 201 |
| Graphics memory layout | 202 | 214 |
| Math library | 204 | 216 |
| Language reference | 209 | 221 |
| Expressions | 218 | 230 |
| Declarations | 229 | 241 |

## Candidate code-bearing pages

40 pages with four or more C syntax-like lines; recognition and syntax matching can miss or misidentify listings. These are candidate page anchors, not unique programs. 

51, 54, 57, 74, 79, 82, 87, 92, 104, 109, 177, 178, 180, 183, 186, 190, 198, 200, 203, 204, 205, 206, 207, 208, 209, 210, 211, 213, 216, 217, 218, 219, 274, 275, 276, 277, 278, 279, 280, 281

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page classification (2027-01-01)

Verified source: Super-C_1986_Abacus.pdf; 303 physical PDF pages; SHA-256 `4010b51ca3c9d19e98640bddcc8d2a7871a035f35136b9b86c1613d7686fd2d4`. All 40 candidate pages in the existing list were inspected in the PDF text layer and screened for mnemonic/operand pairs. None contains a standalone 6510 assembly listing. The groups below account for all 40 anchors.

| PDF pages | Disposition |
|---|---|
| 51, 54, 57, 74, 79, 82, 87, 92, 104, 109 | C language examples or declarations (including macros, functions, arrays and structures) |
| 177, 178, 180, 183, 186, 190, 198, 200 | C library/API reference and C usage examples |
| 203–211, 213, 216–219 | C graphics, math and character-library reference/examples |
| 274–281 | C library function prototypes/reference |

**Kick Assembler / VICE assembly test: N/A (0 eligible units in reviewed anchors).** The book is a C compiler reference; C source is not 6510 assembler source and would require a compatible C64/C128 compiler, linker, runtime and appropriate platform. No C execution or original assembly test is claimed. A whole-document text-layer screening found no immediate hexadecimal 6510 instruction/operand examples; this is not a visual review of every noncandidate page or proof that no machine-code fragment exists elsewhere.
