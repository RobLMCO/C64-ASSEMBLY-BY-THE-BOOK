# B12: Commodore 64 Programmer's Reference Guide — Commodore (1982; third printing 1983)

504 PDF pages; printed-to-PDF offsets vary through the scan, so use the explicit coordinates. Opening text pages used where illustrated divider text is unavailable.

| Topic | Printed page | PDF page |
|---|---:|---:|
| BASIC programming | 2 | 20 |
| BASIC keyword reference | 30 | 47 |
| Graphics overview | 100 | 116 |
| Video memory locations | 101 | 117 |
| Sprite enable control | 134 | 150 |
| Sound hardware programming | 184 | 199 |
| Machine language introduction | 210 | 225 |
| Indexed addressing | 223 | 238 |
| Subroutines | 228 | 243 |
| Opcode reference | 232 | 247 |
| Memory management | 260 | 275 |
| KERNAL overview | 268 | 283 |
| Callable KERNAL routines | 272 | 287 |
| Invoking machine code from BASIC | 307 | 322 |
| Memory map | 310 | 325 |
| I/O programming | 336 | 351 |
| BASIC abbreviations | 374 | 388 |
| Screen codes | 376 | 390 |
| VIC-II register map | 391 | 405 |
| 6510 specifications | 402 | 416 |
| VIC-II specifications | 436 | 450 |
| SID specifications | 457 | 471 |

## Candidate code-bearing PDF pages

Scanned the existing PDF text layer on all 504 pages; 10 pages yielded no text (including blank pages and illustrated dividers). 65 pages match at least four instruction-like or BASIC-statement-like lines. These are page anchors, not unique listings or proof of complete OCR.

37, 38, 42, 43, 44, 53, 54, 58, 62, 63, 64, 65, 68, 70, 80, 87, 88, 93, 94, 95, 96, 102, 111, 130, 162, 163, 164, 165, 169, 175, 182, 197, 239, 240, 247, 248, 267, 268, 269, 270, 292, 299, 302, 303, 304, 306, 308, 309, 310, 311, 313, 317, 318, 321, 360, 361, 362, 371, 372, 386, 427, 428, 429, 430, 431

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B12_DEMO_COPY_TEXT_ROW.asm](B12_DEMO_COPY_TEXT_ROW.asm) | PASS | PASS | A deterministic 40-byte RAM pattern ($C100–$C127) copied exactly to $C140–$C167; input and all surrounding checked guard bytes unchanged. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and local verification (2027-01-01)

Reviewed the 65 indexed candidate page text layers in the 504-page scan (SHA-256 `928c78b06734e7ddcfe6d0d489e245caf68c4f7f99b534ca7ddec5dd5329a503`) and additional neighboring KERNAL examples. Printed source scans were checked visually where discrepancies were identified. These are primarily explanatory fragments and KERNAL API examples, not individually numbered standalone programs. Tested 14 source units in Kick Assembler 5.25 and PAL VICE x64sc 3.9: **14/14 assembled; 10 passed their bounded test objective; 4 failed their stated objective as printed**. Passes of fragments refer only to the stated fixture, not the entire program or chapter. Label addresses, return instructions, buffers and branch exits were supplied by local test-only harnesses.

| Printed page | PDF page | Source unit | Kick | VICE | Observation / limitation |
|---|---:|---|---|---|---|
| 224 | 239 | Indirect-indexed load | PASS | PASS | After pointer=$1600 and Y=5, returned fixture byte $7A at $1605. |
| 225 | 240 | Indexed-indirect load | PASS | FAIL | Pointer written to $06/$07 but instruction indexes $02 by 5, reading $07/$08. Fixture loaded $B2 at $2016, not $A1 at $1600. Local one-byte base-operand correction (base $01) returned intended $A1. |
| 283 | 298 | GETIN wait loop | PASS | PASS | Seeded keyboard queue with $51; returned $51 and queue count fell from 1 to 0. Physical keypress not exercised. |
| 284 | 299 | IOBASE/DDR example | PASS | FAIL objective | Actual KERNAL base returned $DC00; fixture showed $DC02 cleared, leaving $DD02 unchanged ($3F). The routine accesses CIA #1, not the CIA #2 user-port I/O lines described. |
| 288 | 303 | MEMBOT page move | PASS | PASS | $0281/$0282 changed from $0800 to $0900. |
| 288 | 303 | MEMTOP RS-232 deallocation example | PASS | FAIL objective | Starting at $A000, DEX changes low byte $00 to $FF with no high-byte adjustment; returned top pointer $A0FF. This is not a reliable RS-232 buffer deallocation. No physical serial session tested. |
| 291 | 306 | RDTIM clock-read/store | PASS | PASS read/store; documentation issue | Seeded $A0–$A2 as $12/$34/$56. The actual registers were A=$56, X=$34, Y=$12 (A least significant, Y most significant); source stores the three bytes in high-to-low order. The prose reverses A and Y significance. |
| 293 | 308 | READST EOF branch | PASS | PASS | Fixture ST=$40 reached EOF branch, ST=$00 followed non-EOF branch. File I/O itself not exercised. |
| 296 | 311 | SCREEN dimensions | PASS | PASS | X=40, Y=25, stored as $28/$19. |
| 298 | 313 | SETLFS logical file | PASS | PASS | RAM $B8–$BA became $20/$FF/$04 (logical file 32, secondary 255, device 4). No printer attached. |
| 298 | 313 | SETMSG message flags | PASS | PASS | Sequence completed with final KERNAL message flag $9D=0, as requested. Intermediate printed messages not tested. |
| 300 | 315 | SETTIM clock example | PASS | FAIL objective | Printed register ordering sets clock bytes $10/$0E/$00 rather than $00/$0E/$10. Actual KERNAL expects A=LSB and Y=MSB; corrected fixture yielded $00/$0E/$10, exactly 3,600 jiffies. At 60 jiffies/s this is one minute, not the printed ten minutes. |
| 306 | 321 | VECTOR input-hook setup | PASS | PASS | Saved current 26-byte vector table and changed only $031E/$031F to test hook $C900; other vectors observed unchanged. Actual custom input handler not supplied by printed fragment. |
| 345 | 360 | Joystick/button decoding | PASS | PASS | Real CIA read with no input yielded DX=DY=0 and carry set. Direct decoder fixture $1F yielded 0/0 and carry set; $0E gave 0/-1 and carry clear; $17 gave +1/0 and carry set. Physical joystick not attached. |

**Other candidate-page dispositions:** pp. 37–197 (indexed anchors 37, 38, 42–44, 53–54, 58, 62–65, 68, 70, 80, 87–88, 93–96, 102, 111, 130, 162–165, 169, 175, 182, 197) are BASIC examples/descriptions; 247–248, 267–270 and 427–431 are reference tables rather than complete executable listings. The remaining KERNAL/device fragments at pp. 292–294, 302, 304, 306 (RAMTAS), 308 (RESTOR), 309, 310, 311 (serial SECOND), 317–318, and paddle readings pp. 361–362 remain untested, because their separate disk/tape/input, interrupt or peripheral fixtures have not yet been implemented. The RS-232 BASIC examples pp. 371–372 and Z-80 card BASIC loader p. 386 are not native standalone 6510 assembler programs; they were not executed. This review does not establish that unindexed pages contain no other examples.
