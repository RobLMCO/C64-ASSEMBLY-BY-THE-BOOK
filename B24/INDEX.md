# B24: Commodore 64 User's Guide — Commodore Business Machines (1982 and 1984 editions)

Two distinct editions of the same user guide: original US edition (second printing, 1982) and revised UK manual (copyright 1984). Separate one-based PDF coordinates are used; page numbering differs and the 1982 scan has variable offsets. BASIC, graphics, memory, input/output and device register references are included, not assembly listings. Musical examples and note tables are excluded.

## 1982 first edition, second printing

176 PDF pages; existing text layer screened. Pages without extracted text: 3, 10, 22, 39, 49, 62, 74, 86, 98, 111. These are not claimed as fully OCR-verified.

| Topic | PDF page |
|---|---:|
| Keyboard | 23 |
| Saving and loading programs | 28 |
| BASIC calculations | 32 |
| Writing a BASIC program | 40 |
| Editing | 42 |
| Variables | 44 |
| Loops and branching | 46 |
| Advanced BASIC | 50 |
| Animation | 51 |
| Input and program control | 57 |
| Random graphics | 61 |
| Color and graphics | 63 |
| Character codes | 65 |
| Memory access | 68 |
| Screen memory | 70 |
| Sprites | 75 |
| Sprite example | 78 |
| Sprite control | 80 |
| Bits and bytes | 84 |
| Sound-device programming overview | 87 |
| Data handling | 99 |
| Arrays | 103 |
| Dice simulation | 106 |
| Two-dimensional arrays | 109 |
| Cassette I/O | 116 |
| BASIC reference | 118 |
| Abbreviations | 136 |
| Screen codes | 138 |
| ASCII and character codes | 141 |
| Screen and color memory | 144 |
| Mathematical functions | 146 |
| BASIC conversion | 154 |
| Errors | 156 |
| Sprite registers | 165 |
| Sound-device registers | 168 |
| Quick reference | 175 |

21 candidate non-music BASIC code-bearing pages (four or more numbered statement-like matches): 51, 52, 54, 55, 59, 60, 65, 66, 72, 78, 80, 81, 85, 101, 106, 107, 116, 117, 125, 127, 129. Candidate page anchors can include multiple programs, repeated examples or false matches.

## 1984 UK edition

199 PDF pages; existing text layer screened. Pages without extracted text: 1, 2, 10, 24, 34, 41, 42, 53, 54, 67, 68, 79, 80, 96, 111, 112, 124, 192. These are not claimed as fully OCR-verified.

| Topic | PDF page |
|---|---:|
| Keyboard and editing | 25 |
| Saving programs | 33 |
| BASIC calculations | 35 |
| Writing BASIC programs | 43 |
| Branching | 45 |
| Editing | 46 |
| Variables | 47 |
| Loops | 50 |
| Conditions | 52 |
| Advanced BASIC | 55 |
| Animation | 56 |
| Input | 58 |
| Keyboard input | 60 |
| Function keys | 61 |
| Random values | 62 |
| Guessing game | 64 |
| Random graphics | 66 |
| Color and graphics | 69 |
| Character codes | 72 |
| Memory access | 74 |
| Screen memory | 76 |
| Bouncing-ball example | 78 |
| Sprites | 81 |
| Bits and bytes | 82 |
| Creating sprites | 85 |
| Sprite pointers | 89 |
| Sprite enable | 90 |
| Sprite positioning | 91 |
| Sprite priorities | 94 |
| Sound-device programming overview | 97 |
| Data handling | 113 |
| Arrays | 117 |
| Dice simulation | 119 |
| Two-dimensional arrays | 121 |
| DOS errors | 133 |
| BASIC reference | 137 |
| Abbreviations | 150 |
| Screen codes | 152 |
| ASCII and character codes | 155 |
| Screen memory | 158 |
| Mathematical functions | 160 |
| BASIC conversion | 167 |
| Errors | 168 |
| Sprite register map | 175 |
| VIC-II register map | 178 |
| Sound-device controls | 179 |
| SID specifications | 182 |
| Disk and printer commands | 184 |
| Quick reference | 198 |

32 candidate non-music BASIC code-bearing pages (four or more numbered statement-like matches): 51, 56, 57, 58, 59, 60, 62, 64, 65, 72, 73, 74, 78, 84, 88, 92, 93, 113, 114, 115, 116, 117, 118, 119, 120, 123, 144, 145, 146, 185, 188, 189. Candidate page anchors can include multiple programs, repeated examples or false matches.

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page classification (2027-01-01)

Verified sources: 1982 Commodore 64 User's Guide, 176 PDF pages, SHA-256 `90596dbd0474e8bfdac74bfdd83186391ef7661c043383192017d46e54819e18`; 1984 UK User Manual, 199 PDF pages, SHA-256 `9760338a78cf69476226dbeb8a376ea99467446dc292be0352a90f21712f913c`. Reviewed all 53 indexed non-music candidate pages from the text layer, using mnemonic/operand screening and inspection of the statements. All contain BASIC V2 examples/reference, data or explanations rather than standalone 6510 source.

| Edition | PDF pages | Disposition |
|---|---|---|
| 1982 | 51, 52, 54, 55, 59, 60 | BASIC animation, input, conversion and guessing game |
| 1982 | 65, 66, 72, 78, 80, 81, 85 | BASIC screen color, sprites, POKE/graphics and bit reference |
| 1982 | 101, 106, 107, 116, 117, 125, 127, 129 | BASIC data/arrays, simulation, cassette/file I/O and command examples |
| 1984 | 51, 56–60, 62, 64, 65 | BASIC loops, animation, input, random values and guessing game |
| 1984 | 72–74, 78, 84, 88, 92, 93 | BASIC color/graphics, bit/data reference and sprites |
| 1984 | 113–120, 123 | BASIC DATA/READ, arrays, simulation and survey |
| 1984 | 144–146, 185, 188, 189 | BASIC control statements, printing and device/file I/O |

**Kick Assembler / VICE assembly test: N/A (0 eligible 6510 units in the 53 reviewed anchors).** BASIC examples may be separately tokenized and exercised in VICE's BASIC interpreter, but are not assembly listings. No BASIC execution or validation of the noncandidate textless pages identified above is claimed. Music examples remain excluded.
