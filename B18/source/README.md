# B18 native-source publication, batch 1

COMPUTE!'s First Book of Commodore 64 Sound and Graphics (1983). Source reproduced from the owner's supplied scan with the owner's redistribution permission. The source files are either direct mnemonic transcriptions or Kick Assembler wrappers of the printed machine-code DATA; the latter are not claimed to be original mnemonic listings. No BASIC hosts, music, ROM images, binaries, or scanned pages are included. Original defects are retained alongside separately named corrections.

**Toolchain:** Kick Assembler 5.25, VICE x64sc 3.9 (PAL, stock ROMs); all 11 files assembled. Retest scope:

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

Nine original files cover eight previously counted native units (two mixed-mode source variants count as one earlier unit); seven original files pass scoped retests and two discrepancies are corrected and retested. Remaining six historical units: New BASIC ROM patch, Sketchpad and its separate load/save payload, Moving Maze, MLX SAVE and LOAD helpers. These are not yet published; further work is pending. Full BASIC-host execution, hardware tests and complete UI behavior are not certified.

Build individually with `java -jar KickAss.jar <file.asm> -o <file.prg>`. Some routines require specific memory banking, BASIC pointers, or hardware register setup as described above; they are not standalone RUN-able programs.
