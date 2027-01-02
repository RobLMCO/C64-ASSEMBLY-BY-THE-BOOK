# B7: Downloadable assembly listings

Commodore, The Commodore 64 Macro Assembler Development System (1982). Visually source-checked against the owner-supplied manual; owner confirmed redistribution permission on 2027-01-01. Original behavior preserved; corrections are separate and no new license is asserted. Retested in Kick Assembler 5.25 and PAL VICE x64sc 3.9.

Source PDF SHA-256: `8e1b9fa4236b9e9155a713a9914649dda9d8d9902c5e8acae311f3be424c78f7`.

**2 original native units, 1 scoped passes, 1 original discrepancies; 1 separate verified corrections.** All files assembled successfully.

| Source | Kick | VICE | Actual observation | PRG SHA-256 |
|---|---|---|---|---|
| [p014_dpinc.asm](p014_dpinc.asm) | PASS | PASS | $12ff→$1300 and $1300→$1301. | `d73405c0a2824815648d35fd5dc9f05997ad5fd1674fd9172551a83ab7db4114` |
| [p016_lss_original.asm](p016_lss_original.asm) | PASS | FAIL (as printed) | Input $1f/$20/$21 gave branch 0/1/1, opposite intended unsigned less-than. | `8e9e146881162e96c8bfd3c870e4fdcae494ccb8fc871e8a08a13965301825cb` |
| [p016_lss_corrected.asm](p016_lss_corrected.asm) | PASS | PASS (corrected) | Same inputs gave 1/0/0 after BCS→BCC. | `af2d65699c670d143833bc18f663a0446f08caa4984ac8224e1ea202eeecfc58` |

## Build and scope

`java -jar KickAss.jar <source>.asm -o listing.prg`

Load in the VICE monitor at the address in the PRG. Each source header identifies the printed/PDF pages, required inputs and added fixture assumptions. For callable fragments, a monitor JSR wrapper can stop before its next instruction. Do not treat fixed-address fragments as autostart programs.

The original assembler parser and development disk were not exercised. PDF p. 23 demonstrates declaration syntax rather than executable code; pp. 61–62 are opcode reference tables; pp. 63–64 are an incomplete assembler-output excerpt with unresolved symbols and missing continuation. The two native source units are represented here.

See the [book index](../INDEX.md) for historical verification and remaining dependencies.
