# C64-ASSEMBLY-BY-THE-BOOK
A reference of Commodore 64 Assembly Language Programming code listings from original books and mags


B1: Compute!'s Beginner's Guide to Commodore 64 Sound by John Heilborn 1984 (copyright year verified in the PDF)
https://ia802305.us.archive.org/0/items/COMPUTES_Beginners_Guide_to_C64_Sound_1984_COMPUTE_Publications_a/COMPUTES_Beginners_Guide_to_C64_Sound_1984_COMPUTE_Publications_a.pdf

B2: Assembly Language Programming with the Commodore 64 by Marvin L. De Jong 1984
https://archive.org/details/Assembly_Language_Programming_With_the_Commodore_64_1984_Brady_Communications_Company

B3: Commodore 64/128 Assembly Language Programming by Mark Andrews 1985
https://datassette.s3.us-west-004.backblazeb2.com/livros/commodore_64_128_assembly_language_programming.pdf

B4: Commodore 64 Assembly Language Programming by Derek Bush and Peter Holmes (1983/1984)

B5: Commodore 64 Assembly Language Arcade Game Programming by Steve Bress (1985)

B6: Machine Language for the Commodore 64 and Other Commodore Computers by Jim Butterfield (1984)

B7: The Commodore 64 Macro Assembler Development System (Commodore, 1982)

B8: Merlin 64: The Macro Assembler for the Commodore 64 by Glen Bredon (1984)

B9: Assembler/Monitor 64 by Lothar Englisch (1984)

B10: HESMON 64 by Terry Peterson (Human Engineered Software, copyright 1982)

B11: Machine Language for Beginners — Richard Mansfield (1983)

B12: Commodore 64 Programmer's Reference Guide — Commodore (1982; third printing 1983)

B13: Mapping the Commodore 64 — Sheldon Leemon (1984)

B14: The Advanced Commodore 64 Handbook — Peter Lupton and Frazer Robinson (1984)

B15: Programming the Commodore 64: The Definitive Guide — Raeto Collin West (1985)

B16: Creating Arcade Games on the Commodore 64 — Robert Camp (1984)

B17: Assembler/Disassembler per il Commodore 64 by A. Bleasby (1985)

B18: COMPUTE!'s First Book of Commodore 64 Sound and Graphics (1983)

B19: The Final Cartridge III (German and Italian manual editions)

B20: SUPER Pascal Compiler and Software Development System by H. Schnepf (1986, third printing 1987)

B21: Super C for the C-128 or C-64 by Franz J. Hauck and Thomas Eirich (1986)

B22: Super Expander 64 (Commodore Electronics Ltd.)

B23: Buddy 64/128 Assembly Development System by Chris Miller (1990)

B24: Commodore 64 User’s Guide (1982 and 1984 editions)

## Listing reference catalog

- [All source indexes](LISTINGS.md): 316 numbered program/example/listing locators across B1, B2, B4 and B5; B3 and B6–B24 add 430 section locators and 960 candidate code-bearing pages (not unique programs); B11, B15, B16 and B18 add 312 candidate numbered caption identifiers.
- [B1](B1/INDEX.md) — SID techniques and BASIC sound programs
- [B2](B2/INDEX.md) — 6510 assembly fundamentals, graphics, input and I/O
- [B3](B3/INDEX.md) — arithmetic, addressing, graphics, sprites and sound/interrupts
- [B4](B4/INDEX.md) — Dr. Watson chapter-relative program locators
- [B5](B5/INDEX.md) — arcade programming, Appendix C source and data-file locators
- [B6](B6/INDEX.md) — machine language and the Commodore system
- [B7](B7/INDEX.md) — Commodore macro assembler reference
- [B8](B8/INDEX.md) — Merlin 64 assembler reference
- [B9](B9/INDEX.md) — Abacus assembler/monitor reference
- [B10](B10/INDEX.md) — HESMON monitor reference
- [B11](B11/INDEX.md) — Machine Language for Beginners — Richard Mansfield (1983)
- [B12](B12/INDEX.md) — Commodore 64 Programmer's Reference Guide — Commodore (1982; third printing 1983)
- [B13](B13/INDEX.md) — Mapping the Commodore 64 — Sheldon Leemon (1984)
- [B14](B14/INDEX.md) — The Advanced Commodore 64 Handbook — Peter Lupton and Frazer Robinson (1984)
- [B15](B15/INDEX.md) — Programming the Commodore 64: The Definitive Guide — Raeto Collin West (1985)
- [B16](B16/INDEX.md) — Creating Arcade Games on the Commodore 64 — Robert Camp (1984)
- [B17](B17/INDEX.md) — Italian assembler/disassembler manual
- [B18](B18/INDEX.md) — graphics and general sound-device programming
- [B19](B19/INDEX.md) — Final Cartridge BASIC and monitor reference, German and Italian editions
- [B20](B20/INDEX.md) — Pascal and integrated 6510 assembler
- [B21](B21/INDEX.md) — C compiler, linker and memory reference
- [B22](B22/INDEX.md) — extended BASIC graphics and control commands
- [B23](B23/INDEX.md) — Buddy 6510 assembly development system
- [B24](B24/INDEX.md) — BASIC programming and device references in two User’s Guide editions
- [P1](P1/README.md) — a separately supplied Tic Tac Toe code draft, with known assembly blockers.

## New independent examples

The 11 DEMO files in B1–B12 illustrate the topics in the reference PDFs in newly authored code. They are **not exact transcriptions of the published books' program bodies**. The sources are copyright-restricted, so the catalog gives page locations without uploading the books or their full listings. The existing B1 source listing is unchanged.

For assembly demos, assemble one file at a time in KickAssembler, load the resulting PRG at its specified address and use `SYS 49152`. Check each file's initial comments for expected memory results and hardware assumptions. [Validation and usage notes](DEMO_VALIDATION.md).

## Assembly and VICE verification (2026-12-31)

**2026-12-31 verification:** Kick Assembler 5.25 and VICE x64sc 3.9 were run against every existing source listing. Ten assembly demonstrations assembled and passed the emulator checks; the Tic Tac Toe draft failed assembly. Two BASIC V2 listings tokenized and ran in VICE; the original sound listing returned to READY but failed the sound objective because volume never became nonzero. The independent SID exercise passed. Source files are unchanged. Location-only references are not executable listings and are not marked as verified.

[Per-listing results, build hashes, and repeat instructions](DEMO_VALIDATION.md).
