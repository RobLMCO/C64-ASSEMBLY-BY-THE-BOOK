# B14: The Advanced Commodore 64 Handbook — Peter Lupton and Frazer Robinson (1984)

269-page PDF; printed page offset +10. Technical and program-entry references only.

| Topic | Printed page | PDF page |
|---|---:|---:|
| BASIC interpreter internals | 1 | 11 |
| Machine-code fundamentals | 24 | 34 |
| Bitmap graphics fundamentals | 52 | 62 |
| Bitmap graphics applications | 70 | 80 |
| VIC-II display interrupts | 91 | 101 |
| User interface programming | 105 | 115 |
| SID programming | 121 | 131 |
| 1541 disk operations | 138 | 148 |
| Advanced disk operations | 154 | 164 |
| Printer programming | 193 | 203 |
| BASIC token reference | 214 | 224 |
| KERNAL routines | 221 | 231 |
| Graphics loader references | 227 | 237 |
| 6510 opcode reference | 240 | 250 |
| SID register reference | 248 | 258 |
| VIC-II register reference | 250 | 260 |

## Candidate code-bearing PDF pages

Scanned the existing PDF text layer on all 269 pages; 4 pages yielded no text (including blank pages and illustrated dividers). 130 pages match at least four instruction-like or BASIC-statement-like lines. These are page anchors, not unique listings or proof of complete OCR.

14, 18, 19, 21, 22, 23, 24, 30, 38, 39, 41, 42, 43, 44, 46, 47, 52, 54, 64, 65, 68, 69, 70, 74, 75, 76, 77, 78, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 92, 93, 94, 95, 96, 97, 98, 99, 100, 104, 105, 107, 108, 109, 110, 111, 112, 113, 117, 118, 119, 120, 121, 122, 123, 124, 125, 128, 129, 130, 131, 132, 133, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 157, 166, 170, 174, 176, 177, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 205, 207, 210, 211, 212, 214, 215, 216, 218, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-PDF review and local verification (2027-01-01)

First pass of all 130 candidate page text anchors in the 269-page user-owned PDF (SHA-256 `7a20649e6d72a6c7b7fa19b7abb6baefada695f5ec9a935a6517126e0d1f4136`); related continuation/loader pages followed where needed. Tested nine source units in Kick Assembler 5.25 and PAL VICE x64sc 3.9: **9 assembled, 7 passed the stated fixture, 2 had functional defects**. This is a partial functional verification, not a claim that all code anchors or other programs have passed. Tested source bodies and corrected variants remain local; the index records results only.

| Printed page(s) | PDF page(s) | Source unit | Kick | VICE | Actual result |
|---|---|---|---|---|---|
| 28–29 | 38–39 | Absolute memory copy fragment | PASS | PASS | Input screen byte $6A at $0401 was copied to $0402. |
| 31–32 | 41–42 | Byte addition fragment | PASS | PASS | $FF + $01 yielded $00 with carry set and preserved operands. |
| 32 | 42 | 24-bit addition fragment | PASS | PASS | $00FFFF + $000001 yielded $010000. |
| 33 | 43 | 16-bit decrement fragment | PASS | PASS | $0100 minus one became $00FF. |
| 36 | 46 | Ten-iteration delay fragment | PASS | PASS | X reached zero; the following load executed and routine returned. |
| 47 | 57 (additional anchor) | Low-nibble mask fragment | PASS | PASS | $AF masked to $0F. |
| 57–60 | 67–70 | Bitmap modes, text restore and memory wipe | PASS | FAIL transition | Normal bitmap from text mode selected bank/pointers and cleared tested bitmap locations, preserved boundary guards, wrote $27 screen color. Multicolor then set D016 bit 4, wrote $03 color RAM. Returning directly through normal-bitmap entry left D016 bit 4 set; thus normal mode does not reliably replace multicolor mode. Text restore did clear bitmap/multicolor and reset pointer. |
| 63–68 | 73–78 | Plot/unplot routine at $C0B8 | PASS | PASS | (0,0) and (7,0) combined into $81 at $6000; (319,199) set bit 0 at $7F3F, then unplot cleared it. Multicolor x=1 with color 2 changed $FF to $EF, preserving neighboring pixels. Header decimal address 49366 appears inconsistent with $C0B8 (49336); the later BASIC SYS correctly uses 49336. |
| 82–84 | 92–94 | Rectangle fill linked to plot | PASS | FAIL cross-page | Small rectangle x=1..3, y=2..3 produced $70/$70 as intended. x=250..260 stopped after first pixel ($60F8=$20; $6100=$00). Printed 16-bit comparison subtracts high byte before low byte. Reversing subtraction order in a local corrected version produced $60F8=$3F, $6100=$F8, and final X=261, as intended. |

**Remaining candidate groups** (not executed): interpreter/CHRGET and extension routines pp. 14, 18–24, 30; draw-line package pp. 81–91; raster/16-sprite/split-screen interrupt programs pp. 104–113; sketchpad/joystick cursor code pp. 117–130; SID program and BASIC music examples pp. 131–146; file/DOS examples pp. 157, 166–192; printer examples pp. 205–216. The mixed-mode listing shows origin $C512 at p. 112 but loader begins at decimal 50468 ($C524) at p. 113, requiring reconciliation before integration. BASIC loader pp. 239–249 duplicate compiled graphics package portions and must not be counted as new independent routines. Remaining addressing/opcode examples pp. 44, 47, 52–54 and 250–256 and DOS error table p. 218 are references or partial instructional fragments, not verified standalone programs. BASIC graphics examples pp. 64–65 and 95–100 remain outside native assembly tests. Full physical display, keyboard, disk, printer and sound tests remain pending.

## Continued source verification (2027-01-01)

Three additional routines assembled in Kick Assembler 5.25 and executed in PAL VICE x64sc 3.9. The two actual raster-interrupt routines passed their bounded objectives; the printer routine passed at its original address but failed the printed claim that its object code is relocatable merely by changing the BASIC loader start. Cumulative results: **12 built, 9 bounded passes, 3 failed objectives**. Local test fixtures and the book's source bodies are not published.

| Printed pages | PDF pages | Unit | Kick | VICE | Actual observation/limit |
|---|---|---|---|---|---|
| 94–95 | 104–105 | Two-color raster interrupt | PASS (74 bytes match printed DATA) | PASS | IRQ vector $035B installed; actual IRQ execution alternated background low nibble 1,0,1 at raster lines 1,146,1, with programmed next compare values 145,0,145. Physical display not inspected. |
| 97–100 | 107–110 | Sixteen-sprite multiplex IRQ | PASS (120 bytes; single source-versus-loader branch-byte discrepancy) | PASS | Actual IRQ switched all eight data pointers between 14 and 13, Y coordinates between 70 and 200, multicolor register $D01C between $00 and $FF, then restored top region. Printed mnemonic loop and alternative DATA branch byte at offset 94 both passed identical bounded transitions; loader branch skips redundant constant reload. Sprite artwork/visual display not inspected. |
| 205–206 | 215–216 | MPS801 printer machine-code demo | PASS (72 bytes) | FAIL stated relocatability; normal address PASS | Emulated IEC printer at device 4 produced the exact expected 33-character sentence plus newline (34-byte readback), then open-file count returned to zero. Relocation of unchanged object to $C400, as claimed in the text, instead produced 34 fixture X characters because the data table's absolute operand still points to $C026. The program must be reassembled or its table address relocated as well. Physical printer not tested. |

Earlier pending rows for these three routines are superseded. CHRGET extension, long DRAW graphics routine, split-screen mixed-mode integration, and cursor/joystick UI remain pending; BASIC-only and musical material were not assembled for this batch.

## Additional graphics integration verification (2027-01-01)

Two additional original graphics packages were assembled as printed object payloads via Kick Assembler 5.25 and executed in PAL VICE x64sc 3.9. Both have original discrepancies; one has a verified local/appendix variant. These are distinct units, not a repeat of the earlier bitmap/plot tests.

| Printed / PDF pages | Unit | Kick / VICE result |
|---|---|---|
| 71–81 / 81–91; 233–236 / 243–246 | DRAW graphics line package | PASS (765 printed DATA bytes; OCR omission visually recovered at line 12210). FAIL exact diagonal endpoint objective: linked with the original 258-byte PLOT loader; inspected actual 8,192-byte bitmap dumps after eight independent calls. Horizontal and vertical ten-step lines yielded 11 inclusive pixels; cross-page X=250–260, full-width X=0–319 at both y=0 and y=199, and zero-length point all passed (six cases). Both forward and reverse diagonal from (10,10) to (20,20), however, yielded (10,9) through (20,19), missing the intended last endpoint and setting an unintended first pixel. No correction claimed. |
| 102–104 / 112–114; 236–237 / 246–247 | Mixed-mode raster IRQ | PASS (74 printed DATA bytes). FAIL original inline loader: its code loads at $C524 but the printed SYS uses $C512; also its absolute exit jump targets $C553, the operand of a JSR, rather than $C565. With the start address corrected only, actual VICE repeatedly stopped at $C553 without unwinding the interrupt stack. The Appendix 7 loader has the correct exit address; at its actual $C524 entry with the original 180-byte bitmap package, live IRQ installed $C543 and reached raster 0 followed by raster 200. Register dumps showed bitmap bit set, pointer $79 during raster 200, after initial text pointer $15 at raster 0. Corrected appendix-path PASS within the observed transition; exact six-line visible border and physical display not verified. |

Cumulative B14: **14 original native units attempted; 9 passes, 5 failed objectives**. The CHRGET extension is part of the printed BEEP sound example and excluded from this nonmusic pass. Sketchpad joystick/IRQ host, remaining mode transitions, disk/DOS and additional peripheral examples are still separate. Source-derived code and binaries were not published.

### Sketchpad cursor IRQ (continuation)

Printed pp. 114–115 and 117–120 (PDF 124–125 and 127–130): **PASS, scoped native cursor unit**. The 203-byte printed DATA payload (visually reconciled line 20580) assembled via Kick Assembler 5.25 and executed in PAL VICE x64sc 3.9 with the original PLOT payload. The setup installed vector $C57B; seven bounded simulated input cases using the actual CIA port output as the fixture confirmed up/down (120→119/121), left across x=256→255 and right across x=255→256, and fire at x=172,y=120 converted to multicolor coordinates 80,80. With plotting enabled the actual bitmap contained the single expected $80 at $6D20; with plotting disabled coordinates updated but all 8,192 bitmap bytes remained zero. The lower vertical bound allowed 41→40 (consistent with the coordinate subtraction of 40 but one below the named YMIN constant). In a separate real hardware-IRQ run, the installed vector executed on the actual interrupt stack and reached its stock-ROM tail with the same coordinates and plot result. Physical joystick, complete BASIC UI, icons, and disk operations not tested. Cumulative B14 now **15 original units; 10 scoped passes, 5 failures**. No source or object code was published.


### Disk and printer chapter disposition (2027-01-01)

Re-examined the source text of all PDF pp. 148–202 (printed 138–192), pp. 203–223 (printed 193–213), and Appendix 7 loader references pp. 237–249. The disk chapters describe DOS/buffer commands, BASIC file-access and database examples, saving/loading memory through BASIC pointer changes, and drive-side M-R/M-W/M-E command usage. No additional standalone C64 6510 mnemonic program or complete machine-code DATA payload was identified in those pages. The printer chapters contain the already-tested PDF 215–216 native routine; other examples are chiefly BASIC and device-control descriptions. Appendix 7 reproduces the earlier graphics package object loaders and a BASIC DATA-generator utility, not independent additional native listings. The reviewed native units remain **15 attempted, 10 scoped passes, 5 discrepancies**; no disk/BASIC/physical-device execution is claimed for this disposition. Further work on this title would primarily involve BASIC hosts, physical peripherals or expanded input/visual coverage of already tested units.
