# B20 — source listings and verification

Source: owner-supplied Super Pascal (1986), PDF SHA-256 `1159a008e6b96bc3a71ec3a1496807681e36b0992f12569233b62677b75690ec`. Visually checked printed pages 55, 140–141, 175–176, and 194–204. Kick Assembler v5.25 and VICE x64sc 3.9 PAL. The Pascal host and proprietary compiler/runtime are not included. The documented Pascal stack pointer $2E is simulated; test entry addresses and banking/interrupt initialization are fixtures, not original code. Source bodies have been translated into Kick syntax; screen switch retains its erroneous absolute operand explicitly, and the original graphics module retains printed symbol and mnemonic defects.

| Source | PDF pages | Build / scoped VICE result |
|---|---|---|
| [SCREENCOLOR](p063_screencolor.asm) | 63 | PASS: color register $D020 low nibble 6; stack $40FF → $4100; port $34 restored. |
| [SWITCH as printed](p148_switch_original.asm) | 148–149 | Build PASS; FAIL: $0011 changed $20→$30, display bit unchanged. Inner entry $0817 tested, not endless outer loop. |
| [SWITCH correction](p148_switch_corrected.asm) | 148–149 | PASS: $D011 $1B→$0B, $0011 unchanged. Object listing verifies $D011. |
| [COMPARE as printed](p183_compare_original.asm) | 183–184 | Build PASS; search returns 3 and absent returns 0, but longer pattern returns stale $7B. |
| [COMPARE correction](p183_compare_corrected.asm) | 183–184 | PASS: same cases return 3, 0, 0; stack advanced 5 bytes. |
| [Graphics original](p202_graphics_original.asm) | 202–212 | Assembly FAIL: unknown SPRGTAB, TETCOR, BTIMAP and ASK mnemonic (five diagnostics). |
| [Graphics syntax normalization](p202_graphics_normalized.asm) | 202–212 | Build PASS; actual functional defects reproduced below. Intermediate variant only. |
| [Graphics correction](p202_graphics_corrected.asm) | 202–212 | Build PASS; bounded regression tests below, including new prevalidation of second endpoint. |

## Graphics retest

These are entry/scenario tests of one newly published integrated body, not separate source listings. Synthetic nine-byte Pascal frame at $41FA, expected return to inner caller $C40B, stack pointer $4203 and port $34. IRQ sources were disabled in the synthetic fixture. Bitmap dumps covered $2000–$3FFF; tested guards at $1FFF/$4000 and $07FF/$0BE8.

| Scenario | Normalized original | Corrected |
|---|---|---|
| GRAPHIN/GRAPHOUT | $D011/$D018 $1B/$15 → $3B/$29 → $1B/$15 | Same, PASS |
| GCLEAR | 8,192 zero bytes, guards unchanged | Same, PASS |
| DOT/UNDOT (319,199) | One requested bit set/cleared | Same, PASS |
| Short horizontal (0,0)→(9,0) | 10 pixels | 10 pixels |
| Full-width horizontal and reverse | 64 pixels in each | 320 each |
| Long mixed (319,0)→(120,199) | 143 pixels, missing endpoint | 399, endpoint reached |
| Shallow (0,0)→(319,10) | 74 pixels, missing endpoint | 330, endpoint reached |
| Clear reverse full-width line | Final row not fully cleared | All 320 requested pixels cleared |
| Invalid first endpoint | No plot | No plot |
| Invalid second endpoint | One dot; skips inner caller | Zero dots, inner return and cleanup restored |
| REVERS | 8,192 bytes correctly inverted to $5A, but stack/port not restored | All inverted and cleanup restored |
| COLCLEAR | Watchpoint at illegal $0BE8 (changed to $26), stopped immediately | Exact 1,000 bytes $26, guards preserved |

Correction extends the existing high counter, bounds the three full pages plus 232-byte partial color page, routes inverse through shared cleanup and validates the second coordinate before drawing. Diagonal staircase style is preserved; this is not a new line algorithm. Full Super Pascal application/Hilbert integration not verified.

## Coverage

Four distinct published original source units account for nine historical native test units: SCREENCOLOR, SWITCH, COMPARE, plus the complete graphics module (GRAPHIN/GRAPHOUT, GCLEAR, COLCLEAR, HPOSN/PLOT, REVERS, and integrated test). Four variant files comprise two focused fixes, one intermediate syntax-only normalization and one tested graphics correction. Pascal-only code, external JUMPMAIN runtime target, unprovided host/compilation disk, instruction tables and Pascal wrappers are not duplicated as standalone ASM. See [index](../INDEX.md).

## SHA-256 (source and local build; no binaries distributed)

| File | Source SHA-256 | PRG SHA-256 |
|---|---|---|
| p063_screencolor.asm | `5bcd67c7e98b142d3f85d9346b3f612de44cbbbd9a373e039931adbe1971cff2` | `f14fa85ad02ae01d4c69b4e02f655f0c50f2fe0154937e193a57bba49cb18220` |
| p148_switch_corrected.asm | `7cedf3697695620f960969428facb9d1e6de40175e0f866f7edc4a07055621c9` | `efd5d4db443bed48d40bde06757a078d8e7c46ccc1a869aeeebd7f1dab957526` |
| p148_switch_original.asm | `35134746e9e46830070e4bc657ceb46ea8387d78278fcc4b2713cc5d91141d88` | `802663ab7858b9bc17b77f1cbdabe4e7391d9d9d8a3c1b5590f91cbafb7392db` |
| p183_compare_corrected.asm | `3fcb033b5b3f30516959481e6f1e215849030009039eee3b495f82a155b72db7` | `2c461e09cf0c72b07066917519a2a8edb3da0ae962353340803ff63d91ebcc20` |
| p183_compare_original.asm | `39c1bf3ec0a1b7dd25f754a286e4fb4ebc887d93d6796c8594a013579685b797` | `49957429875041aa204c1ed82f5e42e9bc0563a9681b46c317758d6eaa44d103` |
| p202_graphics_corrected.asm | `1ce30de1088b61182f27338c86ccd5abebf00f10028d3ee040725e9c85260b3d` | `a3c04b5924ff8e7d06cb9c839df411d6296d7326e722a095b610f73e0a842c65` |
| p202_graphics_normalized.asm | `de66642c02b8ec0b9b16e188aabd942db9ce8e6b8199733afeb9d6ddd6556b96` | `e4fa08cd17e6e2025ccbd590e248374de37d8255738e3a6ad609d87f40f5bb0e` |
| p202_graphics_original.asm | `5c13e4ce6494256131ec06caac15fa6c332eeda2bd01b13d402c9a21ed92a300` | N/A |
