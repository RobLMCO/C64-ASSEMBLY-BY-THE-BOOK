# B18 native-source publication

COMPUTE!'s First Book of Commodore 64 Sound and Graphics (1983). Source reproduced from the owner's supplied scan with the owner's redistribution permission. The source files are either direct mnemonic transcriptions or Kick Assembler wrappers of the printed machine-code DATA; the latter are not claimed to be original mnemonic listings. No BASIC hosts, music, ROM images, binaries, or scanned pages are included. Original defects are retained alongside separately named corrections.

**Toolchain:** Kick Assembler 5.25, VICE x64sc 3.9 (PAL, stock ROMs); all 18 files assembled. Retest scope:

| Source | PDF / printed | Result |
|---|---|---|
| [Character-ROM copy](p047_character_rom_copy.asm) | 55 / 47 | PASS: all 4096 bytes at RAM $F000–$FFFF match the emulator's character ROM after explicitly setting CPU banking and disabling interrupts. |
| [NMI screen pointer](p051_nmi_screen_pointer.asm) | 59 / 51 | PASS: $0288 becomes $04; A=$42 and stack preserved at chained vector $C300. Direct helper entry, not physical RESTORE key. |
| [Bitmap Utility](p073_bitmap_utility.asm) | 81–82 / 73–74 | PASS: 292 bytes, printed checksum including terminator 38745. Real BASIC ROM parser with synthetic arguments clears all 8192 bitmap bytes, fills all 1000 screen bytes with $10, sets (0,0) to $80, and clears it to $7F from $FF. |
| [Color chart](p082_color_chart.asm) | 90 / 82 | PASS: at raster 90 and 98, background low nibble 1 and 2; continuous loop stopped at breakpoints. |
| [Mixed bitmap/text](p088_mixed_bitmap_text.asm) | 96–97 / 88–89 | PASS: actual raster IRQ @ $C032 and all three mode-table indices reached. D011/D016 low mode bits match high-resolution, ordinary text and multicolor bitmap settings; screen drawing host omitted. |
| [Three text modes](p090_three_text_modes.asm) | 98 / 90 | PASS: actual raster IRQ and all three mode-table indices reached, including extended-color and multicolor text settings; screen drawing host omitted. |
| [Copydown original](p175_copydown_original.asm), [corrected](p175_copydown_corrected.asm) | 183,185–186 / 175,177–178 | Original FAIL: with VIC bank 1 and destination $6000 requested, writes 2048 ROM bytes to $3000 instead. Correction defers character-ROM banking until after reading VIC/CIA registers; entire 2048-byte target matches ROM and $3000 remains untouched. Printed checksum 10131 for original. |
| [Raster interrupt](p176_raster_interrupt.asm) | 184,186–187 / 176,178–179 | PASS: 96 bytes, printed checksum 10328. Real interrupts alternate $D018=$15/$17 and $D021 low nibble 0/1; handler observed at the configured division and across an additional frame. |
| [Register transfer original](p222_register_transfer_original.asm), [corrected](p222_register_transfer_corrected.asm) | 230 / 222 | Original FAIL: 25 traced stores but duplicates $D40B and omits $D416. Corrected offset 22 produces 25 unique stores from $D400 to $D418. Synthetic zero values only; no sound or musical sequence generated. |

Nine original files cover eight previously counted native units (two mixed-mode source variants count as one earlier unit); seven original files pass scoped retests and two discrepancies are corrected and retested. The six remaining historical units are published in batch 2 below. Full BASIC-host execution, hardware tests and complete UI behavior are not certified.

Build individually with `java -jar KickAss.jar <file.asm> -o <file.prg>`. Some routines require specific memory banking, BASIC pointers, or hardware register setup as described above; they are not standalone RUN-able programs.


## Batch 2 (2027-01-02)

All seven added .asm files assembled. Retest results using the actual built source:

| Source | PDF / printed | Fresh result |
|---|---|---|
| [New BASIC helpers](p038_new_basic_helpers.asm) | 46–48 / 38–40 | PASS: exactly 305 helper bytes and original patch table; total printed checksum 39040. Applied the table to a private working copy of stock BASIC ROM in RAM, typed SCREEN 1 and actual tokenizer dispatched to $C40C. No ROM is included. Earlier multi-command graphics integration is documented in the index; not repeated exhaustively here. |
| [Sketchpad](p100_sketchpad_mlx.asm) | 108–118 / 100–110 | PARTIAL: every one of 539 address-plus-data checksums matched, with OCR misread at address 37158 verified against the scan. The original entry accepted RETURN, reached $9167 and generated lookup tables. Direct plot at (9,10) set $A14A=$40 and $8C29=$35; erase cleared the bitmap byte and preserved color. Earlier line/fill checks remain documented; full joystick UI and mnemonic reconstruction not certified. |
| [Sketchpad LOAD/SAVE](p111_sketchpad_load_save.asm) | 119–120 / 111–112 | PASS: all 292 DATA bytes assembled. Pointer advances $A0FF->$A100 with carry clear and $BF40->$BF41 with carry set. Source-style sequential SAVE and LOAD on real emulated 1541 produced a 2,007-byte SEQ independently extracted from disposable D64; all 8,001 bitmap bytes, 1,000 screen bytes and 1,000 color low nibbles matched after deliberate overwriting. Border/background 3/6 restored. |
| [Moving Maze engine](p199_moving_maze_engine.asm) | 207–213 / 199–205 | Scoped IRQ retest PASS: 197 decimal rows, 1,363 actual bytes in three segments (277/191/895), printed checksum 188431. Native initializer installed $C300 vector; actual IRQ entered it and returned to $EA31, advancing $02 from 0 to 1. The prior documented fuel-rate discrepancy remains open; no speculative correction and no full host/gameplay certification. Audio disabled. |
| [MLX SAVE](p271_mlx_save.asm) | 279 / 271 | PASS: 12 bytes; actual SAVE to disposable 1541 D64 independently extracted as `00 50 12 34 56 78 9A`, i.e. load address $5000 and exact five fixture bytes. |
| [MLX LOAD original](p271_mlx_load_original.asm), [corrected](p271_mlx_load_corrected.asm) | 279 / 271 | Original loads at embedded $5000 even when $5100 requested ($B9=$60 after OPEN). The corrected 14-byte version clears $B9 before LOAD; actual disk data returns exactly at $5100 while $5000 remains untouched. Its extra two bytes require host allocation adjustment. |

**Publication scope complete for the 14 previously tested B18 native units:** 15 original .asm files (mixed-mode variants counted separately) plus three corrections. All 18 assemble. Ten original files pass bounded checks, four carry reproduced defects or the historical Moving Maze documentation discrepancy, and one remains partial (Sketchpad). The three corrected variants pass their specific retests; Moving Maze is not retimed. This does not certify untested BASIC hosts, physical devices or full interactive UI. The published MLX/DATA wrappers preserve bytes rather than claiming full mnemonic transcriptions.
