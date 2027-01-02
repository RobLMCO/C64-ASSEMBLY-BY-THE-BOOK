# B9: Downloadable assembly listings

Lothar Englisch, Assembler/Monitor 64 (1984). Visually source-checked against the owner-supplied manual; owner confirmed redistribution permission on 2027-01-01. Original behavior preserved; corrections are separate and no new license is asserted. Retested in Kick Assembler 5.25 and PAL VICE x64sc 3.9.

Source PDF SHA-256: `b4755ff3ee3b610cd6734620ef351d125a48ffc27be9ddab36d4ce10fe5bcb87`.

**5 original native units, 4 scoped passes, 1 original discrepancies; 1 separate verified corrections.** All files assembled successfully.

| Source | Kick | VICE | Actual observation | PRG SHA-256 |
|---|---|---|---|---|
| [p029_zeropage_to_screen.asm](p029_zeropage_to_screen.asm) | PASS | PASS | Screen $0610/$0611/$068f=$36/$91/$a5; color RAM low nibbles at corresponding locations=1, loop returned X=0. | `4055afe8474bfaa632745f421b1002565c7ca435d966b36adaddf2a33324cb15` |
| [p033_incpnt.asm](p033_incpnt.asm) | PASS | PASS | $12ff→$1300 and $1300→$1301. | `ccc5c74d6cb05d82f89d20ad99f15f8aa7711904d7a43aeb27307b7115ff4a6c` |
| [p034_ram.asm](p034_ram.asm) | PASS | PASS | CPU port $37→$36; interrupt-disable flag set. Monitor stopped before returning to BASIC. | `56f60243b4da41dd43de390599b15c89d8903434aa94998ad44664a86202cc16` |
| [p036_cursor_original.asm](p036_cursor_original.asm) | PASS | FAIL (as printed) | First string at $059a; second at $0720 instead of expected $0414. | `b416da612b27fddb7b79721b21edea7e4bdabd7c375f56dbd4183432db0a7822` |
| [p036_cursor_corrected.asm](p036_cursor_corrected.asm) | PASS | PASS (corrected) | Swapped STX/STY destinations: strings at $059a and $0414; old $0720 location blank. | `2aadac4e7064ec0942def28edcbdba9c1ac123f783a225882a124d2cf555a3c8` |
| [p046_hex_object_output.asm](p046_hex_object_output.asm) | PASS | PASS (1541 file) | Real emulated 1541 SEQ output OUT independently extracted from D64: ASCII 3412A9FF8D0004; open file count zero. Host supplied synthetic buffer and start address. | `3e58f58a6e7ea1519755d4cbbb19cca6d9818deafd3fa5b6a9133aaab8a1af7d` |

## Build and scope

`java -jar KickAss.jar <source>.asm -o listing.prg`

Load in the VICE monitor at the address in the PRG. Each source header identifies the printed/PDF pages, required inputs and added fixture assumptions. For callable fragments, a monitor JSR wrapper can stop before its next instruction. Do not treat fixed-address fragments as autostart programs.

The original assembler callback and actual cassette transport are not independently exercised. The 1541 output path was verified with a fixture. PDF p. 53 is a BASIC tape loader and SYMPRINT description; not an additional native listing. PDF p. 43 repeats the cursor macro output. The RAM mapping macro requires a deliberate restoration of $01 and interrupt state in callers.

See the [book index](../INDEX.md) for historical verification and remaining dependencies.
