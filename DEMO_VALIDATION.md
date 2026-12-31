# Demonstration validation

**2026-12-31 verification:** Kick Assembler 5.25 and VICE x64sc 3.9 were run against every existing source listing. Ten assembly demonstrations assembled and passed the emulator checks; the Tic Tac Toe draft failed assembly. Two BASIC V2 listings tokenized and ran in VICE; the original sound listing returned to READY but failed the sound objective because volume never became nonzero. The independent SID exercise passed. Source files are unchanged. Location-only references are not executable listings and are not marked as verified.

## Toolchain and scope

Input commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. All 13 tracked source files (11 ASM and 2 BASIC) were tested; 10 ASM passed assembly and the documented VICE checks, 1 ASM failed assembly, 1 BASIC passed execution and SID checks, 1 BASIC executed but failed the intended sound objective. This is verification of the files at the input commit, not a claim that the source-book listings indexed by page have been assembled.

- [Kick Assembler](https://theweb.dk/KickAssembler/) v5.25, Java OpenJDK 21.0.13.1; each existing ASM file passed unmodified to the assembler. Ten successful PRGs rebuilt independently and compared byte-for-byte.
- [VICE](https://vice-emu.sourceforge.io/) 3.9, x64sc, PAL MOS8565 VIC-II (312 lines, 63 cycles/line); default C64C configuration with BASIC V2 and KERNAL rev 3. Headless console mode; monitor checks use actual emulation, not the repository's small instruction-subset checker.
- VICE's petcat 3.9 tokenized the two BASIC listings as BASIC V2. The temporary tokenizer inputs converted uppercase ASCII to lowercase (petcat's input convention); no executable statements changed, both tokenized programs were detokenized to confirm the statements.
- Machine-language tests booted to the BASIC keyboard input loop at $E5CD, monitor-loaded the PRG, then invoked it with a JSR trampoline at $C200 (break at $C203 on successful return). This is machine-code entry/return verification, not an interactive BASIC command-line test or visual hardware acceptance test.
- BASIC tests monitor-loaded the tokenized PRG at $0801, set BASIC end/variable pointers, queued PETSCII RUN + Return in the emulated keyboard buffer, observed BASIC RUN handler at $A871 and READY at $E5CD. Traced SID stores and measured 48 kHz mono 16-bit reSID WAV output in a second non-warp run; no audio files are published or subjective listening claimed.
- No disk-drive, physical joystick, real hardware, or whole-book verification asserted. The emulator disk-drive ROMs were unnecessary for monitor-loaded PRGs.

## Results by listing

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B1/B1_CH1_PG19_PROGRAM1_1.bas](B1/B1_CH1_PG19_PROGRAM1_1.bas) | N/A — BASIC V2, petcat tokenization PASS | EXECUTION PASS / SOUND FAIL | Returned to BASIC READY after RUN. SID trace shows $D404=$40,$41,$40; only $D418 write was $00. Line 30 volume-on is inside REM; the program is silent after reset. VICE reSID PCM was zero during the sustained gate window (61,553 central samples). Line 70 also writes $D407 (voice 2 frequency low), rather than both voice 1 envelope registers. Preserve the original transcription; fix in a separate revision if requested. |
| [B1/DEMO_SID_SINGLE_TONE.bas](B1/DEMO_SID_SINGLE_TONE.bas) | N/A — BASIC V2, petcat tokenization PASS | PASS | Returned to READY. SID trace: $D418=$00,$08,$00; $D404=$00,$11,$10,$00. Nonzero reSID PCM during gate-on window (21,529 of 21,554 central samples; RMS 643.5 in 16-bit units). Volume was muted and gate closed at end; no subjective audio review. |
| [B12/B12_DEMO_COPY_TEXT_ROW.asm](B12/B12_DEMO_COPY_TEXT_ROW.asm) | PASS | PASS | A deterministic 40-byte RAM pattern ($C100–$C127) copied exactly to $C140–$C167; input and all surrounding checked guard bytes unchanged. |
| [B2/B2_CH12_PG231_DEMO_JOYSTICK.asm](B2/B2_CH12_PG231_DEMO_JOYSTICK.asm) | PASS | PASS | Normal idle CIA1 $DC00 read $7F; $C100=$00. VICE binary monitor with control-port 2 I/O simulation injected all 32 active-low five-bit input patterns; $C100 returned $00–$1F exactly, and returned to $00 on release. No physical joystick used. |
| [B2/B2_CH4_PG64_DEMO_ADD16.asm](B2/B2_CH4_PG64_DEMO_ADD16.asm) | PASS | PASS | $C100–$C102 = $69,$49,$00 ($4969, carry 0). |
| [B2/B2_CH5_PG82_DEMO_MASK.asm](B2/B2_CH5_PG82_DEMO_MASK.asm) | PASS | PASS | $C100–$C102 = $B2,$A0,$B6. |
| [B2/B2_CH8_PG137_DEMO_VISIBLE_SCREEN.asm](B2/B2_CH8_PG137_DEMO_VISIBLE_SCREEN.asm) | PASS | PASS | Initialized $0400–$07FF to $A5. All 1,000 visible cells became $20; the final 24 bytes including sprite pointers stayed $A5. |
| [B3/B3_CH8_PG129_DEMO_BIT_FIELDS.asm](B3/B3_CH8_PG129_DEMO_BIT_FIELDS.asm) | PASS | PASS | $C100/$C101 = $0A/$0B from input $AB. |
| [B4/B4_CH4_DEMO_MULTIPLY.asm](B4/B4_CH4_DEMO_MULTIPLY.asm) | PASS | PASS | $C100/$C101=$DD/$00 (13 × 17 = 221). |
| [B5/B5_CH7_PG30_DEMO_SPRITE.asm](B5/B5_CH7_PG30_DEMO_SPRITE.asm) | PASS | PASS | Verified 63 bytes of $FF at $2000–$203E; guard $203F remained $A5. Pointer $07F8=$80; X/Y=100/110; sprite 0 enabled, high-X and multicolor bits clear, color low nibble 7, VIC bank 0. Register and RAM verification only; no screenshot/physical display comparison. |
| [B5/B5_CH7_PG33_DEMO_RASTER.asm](B5/B5_CH7_PG33_DEMO_RASTER.asm) | PASS | PASS | PAL VIC-II monitor trace: border write $06 at raster $60 cycle $12, restoration to color $0E at raster $61 cycle $10 (61 cycles later; readback $FE). Returned at raster $61 cycle $16. Actual raster timing checked; no screenshot/physical display comparison. |
| [B6/B6_CH3_DEMO_HEX_NIBBLE.asm](B6/B6_CH3_DEMO_HEX_NIBBLE.asm) | PASS | PASS | Ran all 256 possible input bytes through VICE; $C101 matched uppercase hexadecimal character for the low nibble in every case; input at $C100 unchanged. |
| [P1/TicTacToe_PDF_REFERENCE_DRAFT.asm](P1/TicTacToe_PDF_REFERENCE_DRAFT.asm) | FAIL | BLOCKED | Actual Kick Assembler 5.25 output: 2 errors, 0 warnings; lines 124:23 and 125:23 Unknown symbol x (indexed-address operands use +x instead of ,x). No PRG produced, VICE not run. The documented non-zero-page indirect pointers are an additional likely blocker; gameplay/input checks remain outstanding. Source preserved unchanged. |

## Reproducible build identification

| Listing | PRG bytes (including 2-byte header) | Load address | PRG SHA-256 |
|---|---:|---|---|
| B1/B1_CH1_PG19_PROGRAM1_1.bas | 671 | `$0801` | `945323b5a4ef2280e0b5af1f7283c4c0912d96a410bc9c3ad0228e64552d6a4d` |
| B1/DEMO_SID_SINGLE_TONE.bas | 252 | `$0801` | `60034d889b5954f93a1e82cd8008cedb6bb5b5e88d0dfa0c192cf7db8600d8e8` |
| B12/B12_DEMO_COPY_TEXT_ROW.asm | 16 | `$C000` | `1faa6e8d56fec11659c3837cb3dfddc73e91a39161c957f1e967bf24db376ca6` |
| B2/B2_CH12_PG231_DEMO_JOYSTICK.asm | 13 | `$C000` | `4e3253a6997be406503549d107ab882b028178fbe8e02efa248f0f8bd679c31c` |
| B2/B2_CH4_PG64_DEMO_ADD16.asm | 26 | `$C000` | `43215ee62e5a61e71c020d7461152a90024df3a318562a78adfac99c4dee81d2` |
| B2/B2_CH5_PG82_DEMO_MASK.asm | 21 | `$C000` | `0f165e7ee281862d10a0c05a7c542b24fc6e66285163c85d28ee128841e0bffd` |
| B2/B2_CH8_PG137_DEMO_VISIBLE_SCREEN.asm | 24 | `$C000` | `c498d3d3948d93a539bd892a70646e28e273303520833a69a18c3a5104247dae` |
| B3/B3_CH8_PG129_DEMO_BIT_FIELDS.asm | 19 | `$C000` | `870b83d989fe59b618b3aaa691d96d8065bdc2af4006bee62ae5cdaf9a125ea2` |
| B4/B4_CH4_DEMO_MULTIPLY.asm | 34 | `$C000` | `945f1334ca50ece5979cc0b084c7a19c888573945d8634a81d7311d7353d9abd` |
| B5/B5_CH7_PG30_DEMO_SPRITE.asm | 67 | `$C000` | `e0fb385d81d00cb9c16eb13c2400863a0a9c1f7d44dc0adc55619b3398f41ca1` |
| B5/B5_CH7_PG33_DEMO_RASTER.asm | 35 | `$C000` | `b40f0fbadd1ef890d9b0c086b8aedb2fa7e64604a033f6f892a2e1366a5d4354` |
| B6/B6_CH3_DEMO_HEX_NIBBLE.asm | 21 | `$C000` | `bda2bb274fd612a1aa6db3bd3db8975f332dd14f795b511bbf7256c9970d6765` |

KickAss.jar SHA-256: `9592a39336e73a1db8b4a7749256d62d29b113b1c7f0f6c86ea43870ebd9ae1f`. Debian VICE 3.9 package SHA-256: `b426148b62ccb60ba958d5e541316fe2d30fba0341246a92f756a65bb19229c3`.

## How to rerun

From the repository checkout, run `java -jar /path/to/KickAss.jar path/to/listing.asm -o /tmp/listing.prg` for each ASM file. For the $C000 exercises, load the PRG in VICE, then run `SYS 49152`, or use the monitor after boot: `load "/tmp/listing.prg" 0`, `> c200 20 00 c0 00`, `break c203`, `g c200`; inspect the documented memory locations. For tests with preconditions, initialize the input/guards before calling; for raster timing trace writes to $D020. For joystick injection use VICE control-port 2 I/O simulation (device 37), binary-monitor command 0xA2, zero-based port index 1, active-low value $FF XOR mask; compare result at $C100. Use each file's comments for expected results and assumptions.

For BASIC, use `petcat -w2 -o /tmp/listing.prg -- /tmp/lowercase-source.bas` (case normalization only for these two listings), load the tokenized PRG normally in a fresh C64, and RUN; use `trace store d400 d418` in the monitor and check the return to READY. The original sound listing needs a separate corrected revision before it can be considered a sound demo.

The existing `verify_demos.py` remains a supplementary instruction-subset/structural check, not Kick Assembler or VICE. Its earlier release-specific limitations do not supersede the actual tests above.

## Reference-only status

B1–B24's numbered captions, sections, and candidate code-bearing pages are bibliographic locators, not executable source. No inferred code, private PDF contents, ROM images, or source-book code transcriptions were published by this verification. The supplied P1 draft was attempted as-is.
