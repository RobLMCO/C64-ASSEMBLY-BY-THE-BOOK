# B10: Downloadable assembly listings

Terry Peterson, HESMON 64 (copyright 1982). Visually source-checked against the owner-supplied manual; owner confirmed redistribution permission on 2027-01-01. Original behavior preserved; corrections are separate and no new license is asserted. Retested in Kick Assembler 5.25 and PAL VICE x64sc 3.9.

Source PDF SHA-256: `88ad1dfe2e57a74e01e9eac48459c875e66877476553918bfb1046030d33f72c`.

**2 original native units, 2 scoped passes, 0 original discrepancies; 0 separate verified corrections.** All files assembled successfully.

| Source | Kick | VICE | Actual observation | PRG SHA-256 |
|---|---|---|---|---|
| [p003_hi.asm](p003_hi.asm) | PASS | PASS | Stopped before $120b BRK; screen $0400–0402=$08 $09 $2e, registers X=$49 Y=$2e. | `1a961c1d9d4ba1b861f9c1bb73b5b14f01ff880e46519e72333a01fac339ca2f` |
| [p004_hi_loop.asm](p004_hi_loop.asm) | PASS | PASS | Three breakpoint visits at $120b; screen bytes showed HI.HI.HI. | `e1513f4f1925c77c68275b0e1881a541d4749279259141eed05d9ba2950ca71c` |

## Build and scope

`java -jar KickAss.jar <source>.asm -o listing.prg`

Load in the VICE monitor at the address in the PRG. Each source header identifies the printed/PDF pages, required inputs and added fixture assumptions. For callable fragments, a monitor JSR wrapper can stop before its next instruction. Do not treat fixed-address fragments as autostart programs.

The 20-page alternate manual matches the tutorial from the 18-page primary scan; both source page coordinates appear in the files. The HESMON cartridge BRK/RESTORE controls and implementation were not tested; VICE monitor breakpoints were used. No cartridge code is included.

See the [book index](../INDEX.md) for historical verification and remaining dependencies.
