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

## Continued source verification (2027-01-01)

Eleven additional source units assembled with Kick Assembler 5.25 in local test harnesses and ran under PAL VICE x64sc 3.9: nine bounded passes and two failures of cassette-preparation objectives. This brings the native/portable test count for this book to **25 built, 19 bounded passes, 6 failed objectives** (including earlier tests; the separate independently authored repository demo is not counted). No source code or binaries from the book are published.

| Printed pages | PDF pages | Unit | Kick | VICE | Actual observation/limit |
|---|---|---|---|---|---|
| 277–278 | 292–293 | CHRIN read-until-CR fragment | PASS | PASS | Genuine KERNAL keyboard input with seeded queue and separate 1541 sequential-file fixture each yielded $41,$42,$0D in three successive destinations; Y=3. Keyboard queue consumed. The single-byte store example is a subset of the tested routine and not counted separately. |
| 279 | 294 | CHKOUT/CHROUT byte output | PASS | PASS | Logical file 4 opened against a disposable virtual 1541 sequential output fixture; exact source emitted $41, and independent disk-image extraction read one byte $41. Physical printer not attached. |
| 287 | 302 | Tape LOAD setup | PASS | FAIL precondition | With source's symbolic device=1, logical file=7, secondary=0, actual SETLFS assigned logical=1, device=7, secondary=0 ($B8–$BA=01,00,07). The printed A/X argument assignments reverse actual KERNAL convention. Stopped before LOAD; no physical or emulated tape access attempted. |
| 289 | 304 | OPEN command channel | PASS | PASS | Opened logical file 15 on actual emulated 1541 drive 8, secondary 15; open file count=1. Printed command returned drive status 00, OK,00,00 via independent readback. |
| 291 | 306 | RAMTAS | PASS | PASS | Restored memory bottom/top to $0800/$A000 and screen page $04; test guard bytes $0200 and $03FF cleared. Fresh emulator fixture only. |
| 293 | 308 | RESTOR | PASS | PASS | Deliberately altered input vectors $031E/$031F and $0324/$0325 returned to stock values $F20E and $F157; remaining vector table observed. |
| 294 | 309 | Tape SAVE setup | PASS | FAIL precondition | Printed example sets A=1 only before SETLFS. With caller X=8/Y=2, actual KERNAL selected device 8 (not cassette) and secondary 2. Pointer setup correctly formed $2000–$2010; stopped before SAVE. This example requires explicit X/Y setup for reproducible cassette selection. |
| 295 | 310 | SCNKEY/GETIN/CHROUT fragment | PASS | PASS | Seeded queue $51 consumed, actual screen location $0400 became corresponding screen code $11. Hardware keyboard matrix scanning itself not independently stimulated. |
| 302 | 317 | UDTIM/STOP branch | PASS | PASS no-key path | Actual stock-ROM STOP with no RUN/STOP input took continuation rather than READY fixture branch. Physical RUN/STOP key path remains untested. |
| 303 | 318 | UDTIM | PASS | PASS | With IRQ excluded by harness, jiffy bytes advanced from $000010 to $000011 on one ROM call. |
| 346–347 | 361–362 | Four-/two-paddle read routine | PASS (64 assembled bytes matched printed loader DATA) | PASS bounded | With no physical analog inputs, both pairs yielded $FF in four result slots and CIA DDR $A5 restored exactly. One-pair entry X=0 wrote only its pair, preserved other slots at $55, restored DDR $5A. Physical analog response/calibration remains untested. |

Pending device-specific tests: raw serial-bus SECOND/TALK/TKSA examples (pp. 311, 317–318), full cassette LOAD/SAVE operation after setup corrections, physical keyboard/STOP, printer and analog paddle behavior. Earlier pending rows for the units above are superseded by these results.
