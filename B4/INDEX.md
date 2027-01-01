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

## Source-page execution review (2027-01-01; batch 1)

The 243-page source PDF was retrieved from the owner's library. Chapter 1–2's 13 indexed program IDs plus the additional 1.3a alternative were examined. All 14 local translations assembled in Kick Assembler 5.25 and executed in VICE x64sc 3.9 (PAL, stock C64 ROM). Dr. Watson immediate suffix mnemonics were mapped to standard immediate addressing; relative numeric branch offsets were translated to equivalent labels, and absolute jumps were retained at original origin $033C. The VICE monitor invoked each unit independently, checked return to its caller and screen/color RAM; upper color-RAM bits are not significant. The remainder of the book's indexed programs are **pending**, not validated by these results.

| Program | PDF page | Kick | VICE | Observed result |
|---|---:|---|---|---|
| 1.1 | 15 | PASS | PASS | $0400=$00, color 0. |
| 1.2 | 19 | PASS | PASS | $0400/$0402=$01/$03, colors 1/3. |
| 1.3 | 24 | PASS | PASS | $0400/$0402=$01/$01, colors 1/1, X=1. |
| 1.3a (additional) | 24 | PASS | PASS | Same two screen cells; Y=1. |
| 1.4 | 25 | PASS | PASS | Same two screen cells; X=1. |
| 2.1 | 28 | PASS | PASS | Jump path and return; $0400=$01, color 1. |
| 2.2 | 30 | PASS | PASS | Subroutine path and return; $0400=$01, color 1. |
| 2.3 | 32–33 | PASS | PASS | Partial listing on 32 completed on 33; X=0, $0400=$00, color 0. |
| 2.4 | 34 | PASS | PASS | X=0, $0400=$00, color 0. |
| 2.5 | 35 | PASS | PASS | X=$5A, $0400=$5A, color 1. |
| 2.6 | 37 | PASS | PASS | X=$53, $0400=$53, color 1. |
| 2.7 | 38 | PASS | PASS | Y=0, $0400=$2A, color 1. |
| 2.8 | 40 | PASS | PASS | Y=$5A, $0400=$5A, color 1. |
| 2.9 | 41 | PASS | PASS | Y=$5A, $0400=$5A, color 7. |

The original cassette assembler's interactive UI and hardware display were not tested. The 14 successful runs establish the stated screen-RAM results only, not all programs in the book. Original copyrighted program text and locally built binaries are not distributed.

## Source-page execution review (2027-01-01; batch 2)

Chapter 3 and indexed chapter 4 source examples were examined, including the printed 3.6a alternate, and the two different programs both labeled 4.5. There were 26 original assembly units/variants in this batch: 25 passed the stated emulator checks; 4.15 has a confirmed missing operand and its printed-behavior test failed. A local corrected candidate also assembled and passed. A separate BASIC patch instruction (4.4) and the embedded algorithm fragment (4.5a) were checked as part of surrounding examples rather than counted as standalone assembly programs. All local Kick Assembler 5.25 builds and VICE x64sc 3.9 checks used the original $033C entry, normalized mnemonic syntax, explicitly set binary arithmetic state and independent return sentinel. For the animation/delay routines, masking the ROM IRQ in the test caller removed cursor-blink changes; this is a test fixture, not a change to book code.

| Program | PDF page | Kick | VICE | Observation |
|---|---:|---|---|---|
| 3.1 | 43 | PASS | PASS | First 100 screen bytes $5A, color 1; next cell unchanged. |
| 3.2 | 44 | PASS | PASS | First 40 screen bytes $2A, color 1. |
| 3.3 | 45 | PASS | PASS | Final diamond $5A at $04FF; earlier 255 cells blank, plus a write to $03FF as printed. |
| 3.4 | 47 | PASS | PASS | Delay exits with X=0. |
| 3.5 | 47 | PASS | PASS | Nested delay exits with X=Y=0. |
| 3.6 | 48 | PASS | PASS | Screen cells $0400–$04FF returned to space and color 1, Y=0. |
| 3.6a (additional) | 50 | PASS | PASS | Same final memory result with longer nested delay. |
| 3.7 | 52 | PASS | PASS, fixture | Zero-page value $5A at $A0 appears at $0400 in color 1. |
| 3.8 | 53 | PASS | PASS | Screen holds successive codes 0–99 in first 100 locations. |
| 3.9 | 55 | PASS | PASS, fixture | Indexed indirect pointer fixture yielded $11/$22/$33/$44 in four screen cells. |
| 4.2 | 60 | PASS | PASS | Overflow termination produced $00 in $0400, color 1. |
| 4.3 | 62 | PASS | PASS | High/low result $09/$0A (2514 decimal). |
| 4.3a | 64 | PASS | PASS | Hex input version gives same result. |
| 4.4 | 63 | N/A, BASIC patch | PASS, fixture | Equivalent monitor POKE to 842 replaced NOP, demonstrated loss of carry: $08/$0A. Not independently tokenized as a BASIC program. |
| 4.5 (subtraction) | 65 | PASS | PASS | 4-2 -> $02. |
| 4.5 (multiplication) | 66 | PASS | PASS | 2×3 -> $06. |
| 4.5a | 66 | N/A (fragment) | Included above | The loop is excerpted from the multiplication routine. |
| 4.6 | 67 | PASS | PASS | $01/$10 (16×17 = 272). |
| 4.6a | 68 | PASS | PASS | Quotient $0F, remainder $00 (30÷2). |
| 4.9 | 72 | PASS | PASS | Logical AND -> $02. |
| 4.9a | 72 | PASS | PASS | Immediate AND -> $02. |
| 4.10 | 73 | PASS | PASS | Inclusive OR -> $B5. |
| 4.11 | 74 | PASS | PASS | XOR -> $A1. |
| 4.12 | 76 | PASS | PASS | Right shift 149 -> $4A; carry set. |
| 4.13 | 76 | PASS | PASS | Four shifts of 18 -> $01. |
| 4.14 | 77 | PASS | PASS | Left shift 149 -> $2A; carry set. |
| 4.15 | 80 | FAIL as historical source; PASS as test translation | FAIL / local correction PASS | Printed LSR has no operand (confirmed by magnified scan), unlike the book's accumulator form LSRA. Interpreting it as accumulator shift while preserving both numeric branch displacements gives $00, not expected $04. Supplying its missing multiplier-memory operand (and leaving offsets unchanged) produces $04. |
| 4.15a | 83 | PASS | PASS | Quotient $0F, remainder $01 (31÷2). |

Source observations: chapter 3's discussion assumes a 2 MHz CPU for delay conversions; the real PAL C64 runs at approximately 0.985 MHz, so printed wall-time estimates are not applicable. The delays and final screen states were verified, but visual animation timing was not. Chapter 5 onward remains pending, and unindexed chapter 4 examples (e.g., 4.7/4.8) have not yet been tested. Original code bodies and generated builds remain private.

## Source-page execution review (2027-01-01; batch 3)

Additional printed chapter 4 examples and chapter 5–7 programs were reviewed and tested privately with Kick Assembler 5.25 and VICE x64sc 3.9 PAL. Numeric branch values were normalized into equivalent symbolic branches. Machine-byte examples were emitted unchanged as data and exercised in the emulator. All return tests used an independent caller sentinel at the original $033C origin; KERNAL keyboard fixtures were preloaded into its real queue. No original listing or build is published. This batch counts 23 original units/printed variants attempted (one machine-byte/assembly pair produces identical bytes); 22 built and passed the described functional or intended diagnostic checks; one failed as printed. A local correction to that failure was independently verified.

| Program | PDF page(s) | Kick | VICE observation |
|---|---|---|---|
| 4.7 (additional) | 69 | PASS | $0400=$03, color 1; decimal flag cleared on return. |
| 4.8 (additional) | 69 | PASS | BCD 6+6=$12, color 1; decimal flag cleared on return. |
| 5.2 (additional) | 86–87 | PASS | First 160 screen cells $5A/color 1, next 120 $53/color 0. |
| 5.3 | 88 | PASS | Screen $0E/$7C, color 2; memory result $0E7C = 3708. |
| 5.4 | 89 | FAIL as printed | Undefined labels MPB and RESLAB confirmed visually; correcting spelling alone produces a code/data overlap at original $033C origin (code extends through $0388; variable at $0384), no return before cycle limit. Relocating five variable addresses outside code locally produced $FE01 (65025) on screen and returned. |
| 6.1 | 99 | PASS, byte emission | All 256 screen bytes $5A and color nibble 1. |
| 6.1a (additional) | 100 | PASS | Assembles to exactly the same bytes as 6.1; same 256-cell result. |
| 6.2 | 100 | N/A | BASIC SYS driver, not a standalone 6510 unit; machine target 6.1 verified above. No BASIC-driver execution claimed. |
| 6.3 | 101 | N/A | BASIC DATA loader contains same 17 machine bytes as 6.1; those bytes independently emitted/executed above. BASIC loader itself not run. |
| 6.5 | 103 | PASS, byte emission | All 240 screen bytes filled in 80-byte blocks with $4D/$4E/$4D and color nibble 9. |
| 6.6 | 111 | PASS | Returned X=$F0, Y=$FF, border/background nibbles 1/0. Source initializes X only once, so this is not a full 16×16 color-combination traversal. |
| 6.7 (additional) | 111 | PASS | Real ROM jiffy clock and 225 delayed color combinations; X=Y=0, final border/background 1/1, returned. |
| 6.8 | 112 | PASS | 200 screen bytes $A0 and color nibble 8. |
| 6.9 | 113 | PASS | Real jiffy delay completed; 200 screen bytes $A0, final color nibble 15, loop count $10. |
| 7.1 | 116 | PASS | Actual CHROUT and direct screen output both $2A at $0400 and $05F4; direct white color. |
| 7.2 | 117 | PASS | Yellow asterisk at $0568 from actual KERNAL PLOT/CHROUT. |
| 7.2a | 117 | N/A, patch | Changes cursor column, integrated into 7.3 below. |
| 7.3 | 117 | PASS | Yellow asterisk at $0579. |
| 7.3a | 118 | N/A, patch | Integrated into 7.3b below. |
| 7.3b | 118 | PASS | Four yellow asterisks at $0579–$057C, next cell blank. |
| 7.4 | 118 | PASS | Actual GETIN consumed fixture $41 and CHROUT displayed screen code 1. |
| 7.5 | 119 | PASS | Actual CHRIN consumed fixture A+RETURN, returned A=$41 and echoed A. |
| 7.6 | 120 | PASS | AB,C fixture displayed AB, then returned with C left queued. |
| 7.8 | 120 | PASS | Intended failing-loop demonstration confirmed: returns after only one char due to GETIN changing X; not a correct four-character reader. |
| 7.9 | 121 | PASS | Cursor fixture between diagnostics; screen $01/$02/$01 confirms X=1 both before/after CHROUT, demonstrating GETIN clobber. |
| 7.10 (additional) | 121 | PASS | Preserves X in RAM; accepts and prints ABCD, leaves E queued. |
| 7.11 | 122 | N/A, fragment | Stacked return-address explanation excerpted from 7.10, not independent callable listing. |
| 7.12 | 124 | PASS | Preserves X on stack; accepts/prints ABCD, leaves E queued; stack balanced on return. |

The Dr. Watson assembler/monitor's original cassette UI, visual color timing and BASIC wrappers were not certified. Chapter 8 remains under review and its existing locator-only status must not be interpreted as a pass.

## Source-page execution review (2027-01-01; batch 4)

Chapter 8 and its printed appendix solution have now been examined against the original 243-page PDF, with ambiguous operands verified on page images. Eighteen original 6510 units/variants were built in Kick Assembler 5.25 and exercised in VICE x64sc 3.9 PAL using stock C64 BASIC/KERNAL ROMs. Nine passed the stated checks and nine reproducibly failed some stated behavior. Where the book prints an incorrect I/O-space call, VICE was stopped at the actual wrong destination to prevent arbitrary execution. Separate local corrections passed; no original code or generated binaries are published.

| Program | PDF | Kick | VICE observation |
|---|---:|---|---|
| 8.1 | 129 | PASS | PASS, BRK-handler fixture: $0400=$5A/color 1, real ROM dispatcher reached RAM BRK vector destination $C900. Historical Dr. Watson monitor itself not certified. |
| 8.2 | 132 | PASS | FAIL color claim: $0400=$80, V set, C clear, but color 0 rather than stated white. Source stores A into color RAM even after setting X=1. Local color-store correction retained overflow and produced color 1. |
| 8.3 / 8.3a | 134 / 135 | PASS, both variants | FAIL general claim: 152 and 255 correct; 109 rendered bytes $31/$4A/$35, input 9 rendered space/$4A/$35. Both loops use threshold 9, causing subtraction underflow when last digit is 9. Local threshold correction to 10 produced 109 and space/09 correctly and preserved sample results. Existing hundreds cell is not cleared for values below 100. |
| 8.4 | 138 | PASS | PASS: independent integer variable fixture 1400 -> FAC $8B/$AF/0/0/0/0 through real ROM. |
| 8.5 | 138 | PASS | PASS: packed 2000 fixture loaded into AFAC, FAC stayed at 1. |
| 8.6b | 139 | PASS | PASS, FAC-preserving RTS fixture; interactive BASIC USR driver not executed. |
| 8.7 | 140 | PASS | PASS: six actual FAC bytes copied to $0591–$0596, all six color nibbles 1. |
| 8.9 | 141 | PASS | PASS: ROM conversion of 1400 then actual six display bytes $8B/$AF/0/0/0/0 and color 1. |
| 8.11 | 143 | PASS | PASS: packed 2000 loaded into FAC, screen $8B/$FA/0/0/0/$7A, all six colors 1. |
| 8.13 | 164 | PASS | FAIL: printed addresses $DA8C/$DBFC are I/O, not BASIC ROM; stopped at $DA8C. Local correction to $BA8C/$BBFC preserved first FAC snapshot of 1, then copied AFAC=2000 into FAC and second row. |
| 8.15 | 146 | PASS | FAIL: actual ROM entry $BBC7 saved FAC=1400 at $005C, left destination $0384–$0388 unchanged. Local AFAC-to-FAC transfer and pointer-based store at $BBD0 saved expected packed AFAC=2000 at $0384. |
| 8.16 | 146 | PASS | PASS: loaded packed 2000 at $0384 into AFAC. |
| 8.18 (additional) | 147 | PASS | FAIL: source writes low destination pointer to decimal 72 instead of 73, and invokes wrong $BBC7 entry. Stored 1 remained instead of 5; adding FAC=3 gave 4. Local pointer and ROM-entry corrections stored 5 and produced 8. |
| 8.19 (part, additional) | 147 | PASS | FAIL: printed $D853 reached I/O instead of subtraction routine. Corrected fragment $B853, isolated ROM fixture 5−3=2. |
| 8.20 (part, additional) | 148 | PASS | FAIL: printed $DB12 reached I/O. Corrected $BB12 fixture returned FAC corresponding to 5÷3 = 1.66667. |
| 8.21 (part, additional) | 148 | PASS | FAIL: printed $DF7B reached I/O. Corrected $BF7B fixture returned FAC=125 for 5³. |
| 8.22 | 148 | PASS | PASS: natural log of 1 returned zero FAC exponent via actual ROM routine. |

The BASIC-only drivers/POKE data 8.8, 8.10, 8.12, 8.14, 8.17 and 8.23 were classified, not assembled. The 8.17 BASIC driver additionally prints POKE 1/2 instead of USR vector addresses 785/786; this was confirmed by visual inspection, but the BASIC driver was not executed. Interactive BASIC wrappers and arbitrary inputs beyond stated fixtures have not been certified.

Cumulative source review across four batches: **81 original units/variants attempted; 70 pass, 11 fail**, including one earlier listing that failed historical assembly as printed. Counts exclude BASIC/data-only entries and separate locally corrected variants. All existing chapter 1–8 assembly anchors have now received a disposition. Exercise solutions not indexed and the original cassette interface may contain additional material still to review. 
