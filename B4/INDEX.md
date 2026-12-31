# B4: Commodore 64 Assembly Language Programming — Derek Bush and Peter Holmes (1983/1984)

Source: Dr. Watson Computer Learning Series, 243 PDF pages, with supplemental cassette references. The source uses chapter-relative printed page numbering. These are recognized program headers; repeated IDs can be continuation pages or solutions. No program bodies or embedded cassette image have been copied.

| Program | Printed page(s) | PDF page(s) |
|---|---|---|
| 1.1 | 1-3 | 15 |
| 1.2 | 1-7 | 19 |
| 1.3 | 1-12 | 24 |
| 1.4 | 1-13 | 25 |
| 2.1 | 2-2 | 28 |
| 2.2 | 2-4 | 30 |
| 2.3 | 2-6, 2-7 | 32, 33 |
| 2.4 | 2-8 | 34 |
| 2.5 | 2-9 | 35 |
| 2.6 | 2-11 | 37 |
| 2.7 | 2-12 | 38 |
| 2.8 | 2-14 | 40 |
| 2.9 | 2-15 | 41 |
| 3.1 | 3-1 | 43 |
| 3.2 | 3-2 | 44 |
| 3.3 | 3-3 | 45 |
| 3.4 | 3-5 | 47 |
| 3.5 | 3-5 | 47 |
| 3.6 | 3-6 | 48 |
| 3.7 | 3-10 | 52 |
| 3.8 | 3-11 | 53 |
| 3.9 | 3-13 | 55 |
| 4.2 | 4-2 | 60 |
| 4.3 | 4-4 | 62 |
| 4.3a | 4-6 | 64 |
| 4.4 | 4-5 | 63 |
| 4.5 | 4-7, 4-8 | 65, 66 |
| 4.5a | 4-8 | 66 |
| 4.6 | 4-9 | 67 |
| 4.6a | 4-10 | 68 |
| 4.9 | 4-14 | 72 |
| 4.9a | 4-14 | 72 |
| 4.10 | 4-15 | 73 |
| 4.11 | 4-16 | 74 |
| 4.12 | 4-18 | 76 |
| 4.13 | 4-18 | 76 |
| 4.14 | 4-19 | 77 |
| 4.15 | 4-22 | 80 |
| 4.15a | 4-25 | 83 |
| 5.3 | 5-4 | 88 |
| 5.4 | 5-5 | 89 |
| 6.1 | 6-1 | 99 |
| 6.2 | 6-2 | 100 |
| 6.3 | 6-3 | 101 |
| 6.5 | 6-5 | 103 |
| 6.6 | 6-13 | 111 |
| 6.8 | 6-14 | 112 |
| 6.9 | 6-15 | 113 |
| 7.1 | 7-2 | 116 |
| 7.2 | 7-3 | 117 |
| 7.2a | 7-3 | 117 |
| 7.3 | 7-3 | 117 |
| 7.3a | 7-4 | 118 |
| 7.3b | 7-4 | 118 |
| 7.4 | 7-4 | 118 |
| 7.5 | 7-5 | 119 |
| 7.6 | 7-6 | 120 |
| 7.8 | 7-6 | 120 |
| 7.9 | 7-7 | 121 |
| 7.11 | 7-8 | 122 |
| 7.12 | 7-10 | 124 |
| 8.1 | 8-3 | 129 |
| 8.2 | 8-6 | 132 |
| 8.3 | 8-8 | 134 |
| 8.3a | 8-9 | 135 |
| 8.4 | 8-12 | 138 |
| 8.5 | 8-12 | 138 |
| 8.6b | 8-13 | 139 |
| 8.7 | 8-14 | 140 |
| 8.8 | 8-14 | 140 |
| 8.9 | 8-15 | 141 |
| 8.10 | 8-17 | 143 |
| 8.11 | 8-17 | 143 |
| 8.12 | 9-14 | 164 |
| 8.13 | 9-14 | 164 |
| 8.14 | 9-15 | 165 |
| 8.15 | 8-20 | 146 |
| 8.16 | 8-20 | 146 |
| 8.22 | 8-22 | 148 |
| 8.23 | 8-22 | 148 |

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B4_CH4_DEMO_MULTIPLY.asm](B4_CH4_DEMO_MULTIPLY.asm) | PASS | PASS | $C100/$C101=$DD/$00 (13 × 17 = 221). |

[Full validation report and build hashes](../DEMO_VALIDATION.md).
