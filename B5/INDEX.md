# B5: Commodore 64 Assembly Language Arcade Game Programming — Steve Bress (1985)

Source: first edition/printing, TAB Books; 276 PDF pages. All 31 Appendix C listing identifiers and file types were checked against its file table (printed pages 119–120). Page anchors come from numbered listing captions; binary files are indexed only, not distributed. No proprietary game code, graphics, music or binary data are copied.

| Listing | Source identifier | Format | PDF page | Printed page |
|---|---|---|---|---|
| C-1 | MACLIB | SRC | 131 | 121 |
| C-2 | SYSDEF | SRC | 141 | 131 |
| C-3 | INTER-DEMO | SRC | 142 | 132 |
| C-4 | INT DEMO.O | BIN | 143 | 133 |
| C-5 | SOUND | SRC | 143 | 133 |
| C-6 | SOUND DEMO | BIN | 149 | 139 |
| C-7 | COMMON | SRC | 152 | 142 |
| C-8 | SNDDEF | SRC | 153 | 143 |
| C-9 | DATA | SRC | 154 | 144 |
| C-10 | EDIT SND | SRC | 155 | 145 |
| C-11 | SOUND EDIT | BIN | 161 | 151 |
| C-12 | KO-COM | BAS | 163 | 153 |
| C-13 | COM-KO | BAS | 163 | 153 |
| C-14 | DISPLAY PIC | BAS | 163 | 153 |
| C-15 | MVIT | BIN | 164 | 154 |
| C-16 | PIC A CASTLE | BIN | 164 | 154 |
| C-17 | SPRITE MAKER | BAS | 175 | 165 |
| C-18 | SLIB.O | BIN | 176 | 166 |
| C-19 | CLSP2 | BIN | 177 | 167 |
| C-20 | SCREEN-MAKE | BAS | 177 | 167 |
| C-21 | CLBACK1 | BIN | 179 | 169 |
| C-22 | CLSP1 | BIN | 179 | 169 |
| C-23 | PHOENIX V1.4N | BIN | 179 | 169 |
| C-24 | BOGHOP | SRC | 217 | 207 |
| C-25 | BOGHOP.O | BIN | 243 | 233 |
| C-26 | BOGDEF | SRC | 251 | 241 |
| C-27 | BOGDAT | SRC | 253 | 243 |
| C-28 | XXPLOT | SRC | 257 | 247 |
| C-29 | LOOKUP | BIN | 258 | 248 |
| C-30 | BOGSPR | BIN | 259 | 249 |
| C-31 | OOPLOT | SRC | 262 | 252 |

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B5_CH7_PG30_DEMO_SPRITE.asm](B5_CH7_PG30_DEMO_SPRITE.asm) | PASS | PASS | Verified 63 bytes of $FF at $2000–$203E; guard $203F remained $A5. Pointer $07F8=$80; X/Y=100/110; sprite 0 enabled, high-X and multicolor bits clear, color low nibble 7, VIC bank 0. Register and RAM verification only; no screenshot/physical display comparison. |
| [B5_CH7_PG33_DEMO_RASTER.asm](B5_CH7_PG33_DEMO_RASTER.asm) | PASS | PASS | PAL VIC-II monitor trace: border write $06 at raster $60 cycle $12, restoration to color $0E at raster $61 cycle $10 (61 cycles later; readback $FE). Returned at raster $61 cycle $16. Actual raster timing checked; no screenshot/physical display comparison. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## Source-page execution review (2027-01-01; batch 1)

The 276-page source PDF was retrieved from the owner's library. Appendix C contains libraries/macros, assembled source, BASIC utilities, and binary listings. Binary dumps are not source listings and are not counted as assembled; the C-1/C-2 libraries and C-3 interrupt example were inspected for dependencies, but are not independently executable without macro translation. C-26 is a storage-definition dependency, C-27 includes graphics data, and C-29 is a lookup data file. These dependencies were not claimed as individually verified.

Two isolated 6510 code listings were transcribed locally from their page images, translated to Kick Assembler 5.25 syntax, then exercised in VICE x64sc 3.9 (PAL). The test fixtures allocated scratch variables and generated standard C64 bitmap addressing tables (not the proprietary C-29 binary); actual byte effects and return-to-caller were inspected. Source listings and binaries are not distributed.

| Listing | Printed/PDF page | Kick | VICE | Observation |
|---|---|---|---|---|
| C-28 XXPLOT | 247–248 / 257–258 | PASS | PASS, fixture | At sprite coordinate X/2=14, Y=50, color 2 and bitmap base $4000, byte $55 became $5D then returned to $55 after repeating the call; adjacent $4001 stayed $A5. At adjusted Y=199 the routine rejected the coordinate; last-row target $5E07 remained $A5. Note: the printed routine uses unadjusted X/2's low two bits for the mask, even though its byte-address calculation subtracts 14. This produces the third 2-bit field at that coordinate, not the first; the game's intended alignment was not tested. |
| C-31 OOPLOT | 252–253 / 262–263 | PASS | PASS, fixture | At X/2=0, Y=0, color 2: byte $55 became $95; repeating left it $95; adjacent $4001 unchanged. At Y=199 the routine rejected the coordinate and $5E07 was unchanged. |

Both routines use a strict Y < 199 bound as printed, excluding logical bitmap row 199. This observation is not a verified defect in the full game. Full-game integration, BASIC utilities, original macro libraries, and remaining assembly source listings are pending. No original game binaries, graphics or audio assets were reproduced.

## Source-page execution review (2027-01-01; batch 2)

Source PDF SHA-256: `b5cc965e740522cbc98b6df07a596f9f3396988d2abe5f65ccf8a545ac1120ac`. Additional source-page verification used local Kick Assembler 5.25 and VICE x64sc 3.9 PAL, never the proprietary original assembler. The macros below are separate bounded test units inside C-1, not 17 new numbered listings.

| Locator | Unit | Kick | VICE functional observation |
|---|---|---|---|
| C-3, PDF 142–143; C-1/C-2 dependencies | Complete INTER-DEMO | PASS | PASS: assembled 182 instruction bytes exactly matching C-4 printed machine code (excluding two trailing padding zeros). Actual VIC-II writes alternated blue at raster $96 (150), green at $FB (251), across two consecutive frames, using original IRQ vector setup and return macros. Continuous main loop was stopped with monitor watchpoints. |
| C-1 PDF 132–133 | DBINC, DBDEC | PASS | PASS: $12FF + 2 = $1301; $1300 − 2 = $12FE |
| C-1 PDF 134–135 | DBADC, DBADCI, DBSBC, DBSBCI | PASS | PASS: carry/borrow propagated through high byte: $12FF + $2002 = $3301; $12FF + 2 = $1301; $3300 − $2002 = $12FE; $1300 − 2 = $12FE |
| C-1 PDF 135 | NIBLR, NIBLL, ASL2 | PASS | PASS: $AB → $0A/$B0, $1280 doubled to $2500 |
| C-1 PDF 135 | LSR2 | PASS | **FAIL** for little-endian 16-bit right shift: $0100 became $0000, not $0080. Locally corrected high-byte-first shift returned $0080 in VICE. |
| C-1 PDF 135–136 | BGT, BLE | PASS | PASS: less/equal/greater branch decisions 0/0/1 and 1/1/0 respectively |
| C-1 PDF 140–141 | NOT, TPINC, QDINC, TPDEC, QDDEC | PASS | PASS: complement $5A → $A5; verified carries/borrows across 24- and 32-bit boundaries, e.g. $12FFFF + 1 = $130000 |
| C-10 PDF 160 | ASCBIN screen-code hex converter fragment | PASS | PASS: input screen codes $30/$39/$01/$06 yielded 0/9/10/15; not a test of the whole sound editor. |

Batch 2: 19 distinct original assembly test units (one complete interrupt program, 17 macro units, one editor fragment), 19 assembled, 18 passed stated functional checks, one verified defect and tested correction. C-1/C-2 library translation was sufficient for C-3 but the entire library is not certified. The original full C-5 and C-10 sound programs and C-24 game remain pending integration; dependencies and non-source binary listings are not counted as tested. No copyrighted program bodies, graphics, audio or original binaries were committed.

## Source-page execution review (2027-01-01; batch 3)

Five additional bounded units from the larger application listings were privately assembled (Kick 5.25) and tested (VICE x64sc 3.9 PAL). All passed their stated fixtures:

| Listing / PDF page | Unit | Functional observation |
|---|---|---|
| C-5 / 148 (printed 138) | Screen-message print helper, including C-1 FILBYT | Fixture screen codes 1,2,3 placed at $0590–$0592, remainder of 40-column row filled with spaces; adjacent guard bytes $058F/$05B8 remained $A5. This is a text-display test, not a sound/demo execution. |
| C-24 / 242 (printed 232) | UP movement helper | With increment 2, Y=$70 → $6E; Y=$69 unchanged at lower boundary. |
| C-24 / 242 | DN movement helper | Y=$E5 → $E7; Y=$E6 unchanged at upper boundary. |
| C-24 / 242 | LT movement helper | X=$12 → $10; X=$0F unchanged at lower boundary. |
| C-24 / 242 | RT movement helper | X=$A6 → $A8; X=$A7 unchanged at upper boundary. |

The C-24 tests use synthetic position arrays and the printed boundary checks, not an integrated game simulation. They do not certify movement with invalid input or game-level behavior. C-5/C-10/C-24 full application integration and remaining library routines are still pending. Across batches 1–3, 26 original assembly units (including fragments/macros) were assembled and actually tested: 25 passed, one defect was reproduced and locally corrected. Binary dumps, data files and BASIC utilities are not counted as assembled. Source bodies and binaries remain private.

## Source-page execution review (2027-01-01; batch 4)

Four further nonmusic C-24 BOGHOP source fragments were privately assembled with Kick Assembler 5.25, executed with actual stock PAL VICE x64sc 3.9, and checked against synthetic input fixtures. All passed their scoped checks; original game assets and sound routines were not included.

| PDF / printed page | Unit | Observed actual result |
|---|---|---|
| 239 / 229 | Eight-sprite coordinate/pointer shadow loop | PASS: all 16 VIC-II XY register bytes matched the input arrays (horizontal coordinates doubled), all eight screen sprite pointer bytes matched, and high-X mask was $78 for four expected sprites. |
| 239 / 229 | Alternate-frame player sprite multiplex | PASS: active odd-frame fixture loaded pointer $1C, coordinates $0A/$97 and preserved unrelated high-X bits ($FE → $FF); even-frame and inactive cases preserved both coordinate bytes and pointer. |
| 238 / 228 | Player sprite projectile initialization fragment | PASS: game-state flag changed $A0 → $A1, position offset from synthetic $80/$90 became $85/$97, and motion value was $08. The subsequent sound-control code was excluded. |
| 240–241 / 230–231 | Seven-entry explosion-countdown and live-mask loop | PASS: counters $00/$01/$02/$01/$00/$FF/$01 became $00/$00/$01/$00/$00/$FE/$00; corresponding three live-mask bits cleared ($FF → $B5), eighth guard counter $A5 unchanged. |

All four units returned normally through a supplied harness. Symbols were mapped to independent RAM fixtures, and the intended VIC-II destinations were retained. Full original C-24 compilation and integrated game execution are not claimed; the original game includes sound routines, asset/data dependencies and macro translations, and further nonmusic logic and remaining library helpers require separate review.

Cumulative B5: **30 original distinct native units/variants attempted; 29 scoped passes, one defect**, with the earlier local correction recorded separately. No book-derived source bodies, graphics or binaries published.


## Source-page execution review (2027-01-01; batch 5)

Nine additional distinct C-1 library macros were expanded privately from the original printed instructions and assembled using Kick Assembler 5.25. Actual stock PAL VICE x64sc 3.9 ran 19 independent fixtures through a callable harness, with memory readback after return.

| PDF / printed page | Unit | Result |
|---|---|---|
| 133 / 123 | HINC | PASS: indexed low byte $FF→$00, selected high-coordinate bit set ($80→$84); ordinary $32→$33 preserved high bits. No assertion for invalid out-of-range sprite coordinates. |
| 133 / 123 | HDEC | PASS: low byte $00→$FF toggled selected high bit in both directions; ordinary $32→$31 preserved high bits. |
| 133–134 / 123–124 | UNPACK | PASS: selected high-coordinate bit extracted as 1 or 0, and unindexed low byte retained. |
| 134 / 124 | PUNPCK | PASS: equivalent high bit and indexed low-byte extraction. |
| 134 / 124 | SMNPC | PASS: packed 9-bit coordinate halved from $1AB→$D5 and $0AA→$55. |
| 134 / 124 | SMNPCX | PASS: indexed variant yielded the same two bounded coordinate results. |
| 136 / 126 | DBNE | PASS: initial X=1 did not branch after decrement, X=2 branched. |
| 136 / 126 | DJNE | PASS: same zero/nonzero decision through the long-jump variant. |
| 136 / 126 | DBPL | PASS: decrement of X=0 did not branch, X=1 branched on resulting zero. |

All nine units passed the stated scoped tests. These are original macro expansions, not verification of the historical assembler's macro parser, and no source or binary is published. Cumulative B5: **39 native test units, 38 scoped passes, one defect.**


### Additional C-24 graphics/state checks

Four distinct nonmusic fragments were assembled in Kick 5.25 and exercised using nine actual VICE 3.9 PAL callable fixtures. Symbols mapped to synthetic RAM and the actual VIC-II register addresses; no proprietary graphics or audio used.

| PDF / printed page | Unit | Scoped result |
|---|---|---|
| 234 / 224 | Four-frame sprite-pointer animation | **DISCREPANCY in documented cadence; pointer behavior passes.** Eight pointers advanced within their respective groups of four (including wrap from frame 3 to 0), guard unchanged. Screen counter 5 skipped; 6 and 14 both advanced. Printed comment says every 15th screen, but actual mask/compare triggers every eight counter increments. This is not a full visual-timing test. |
| 234–235 / 224–225 | Lives bitmap display update | PASS: at screen counter 0, selected synthetic digit 2's entire 16-byte payload copied to $60C0–$60CF; both adjacent guard bytes unchanged. Counter 1 skipped the copy entirely. |
| 236 / 226 | Mountain sprite shadow transfer | PASS: actual VIC-II XY registers matched all 16 independent fixture bytes, all eight synthetic screen-pointer bytes transferred, all eight VIC color nibbles matched, and X high bits $96, enable/expansion $FF, multicolor $00 read back. |
| 236 / 226 | Player explosion countdown and pointer restoration | PASS: timer 0 preserved pointer, 2→1 preserved explosion pointer, 1→0 reset pointer to $14. All three returned. Following sound timer code excluded. |

Cumulative B5: **43 native units attempted, 41 scoped passes, 2 defects/discrepancies, no partials.** Remaining longer C-24 game logic, macro variants and BASIC hosts are separate; full mixed-audio game integration not attempted. Original source and binaries remain private.
