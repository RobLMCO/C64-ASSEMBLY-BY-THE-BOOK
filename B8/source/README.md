# B8: Downloadable assembly listings

Glen Bredon, Merlin 64 (1984). Visually source-checked against the owner-supplied manual; owner confirmed redistribution permission on 2027-01-01. Original behavior preserved; corrections are separate and no new license is asserted. Retested in Kick Assembler 5.25 and PAL VICE x64sc 3.9.

Source PDF SHA-256: `aeb7d28cf7dc5ba1e2c9668f1a487429799d22dfa21e6f2273ccb89f920b897a`.

**7 original native units, 7 scoped passes, 0 original discrepancies; 0 separate verified corrections.** All files assembled successfully.

| Source | Kick | VICE | Actual observation | PRG SHA-256 |
|---|---|---|---|---|
| [p044_compare.asm](p044_compare.asm) | PASS | PASS | $bc found (A=1, X=1); $99 rejected (A=0, X=$ff). | `f7871fd6cc9946cb55b24965a5a2701eee913bb9d6ed56ce462bda99def7aaae` |
| [p057_lup4.asm](p057_lup4.asm) | PASS | PASS | A=$12 → $20 after four shifts. | `63e89ffe89339a4064fd5327033aab877e829e8c93df2f68f7298f6c59035caf` |
| [p066_tr.asm](p066_tr.asm) | PASS | PASS | $23 copied to destination. | `4a068bf0c41d67152ba2548bd006fbd3cfcd8ab85f4837ca29ac28d35a37e5fd` |
| [p066_trdb.asm](p066_trdb.asm) | PASS | PASS | $23/$45 copied to respective addresses; high byte transferred first. | `f2f5f56603bbe62fb3e44f921b654913b8ef60c019dde03edd43b531e9601ae1` |
| [p067_htab.asm](p067_htab.asm) | PASS | PASS | Memory $d3=$11. | `e7ff7cd0d63c596e2bcccb5ee4e5939fae50939c987d2529273379251d5a78c1` |
| [p068_swap.asm](p068_swap.asm) | PASS | PASS | Initial $06/$07/$1000=$11/$22/$33; final $33/$11/$22. | `df38f1bcdabc028fd406b87258f4937d563f1116a4abd374a76e8f10d08e00d5` |
| [p069_muv.asm](p069_muv.asm) | PASS | PASS | Fixture ($fb),Y with Y=2 read $45; X=3 stored $03 at $c123. | `c048e6b6ec2debbbd2131a838139b48e56a7f92ec09e6b7f2ffd9afcd2d16feb` |

## Build and scope

`java -jar KickAss.jar <source>.asm -o listing.prg`

Load in the VICE monitor at the address in the PRG. Each source header identifies the printed/PDF pages, required inputs and added fixture assumptions. For callable fragments, a monitor JSR wrapper can stop before its next instruction. Do not treat fixed-address fragments as autostart programs.

Merlin’s parser itself was not tested; macros were translated or expanded. PDF p. 75 depends on unspecified tables and subroutine, and PDF p. 79 PRINT requires SENDMSG and its embedded-string convention (not supplied). Both remain reference-only rather than invented executable source.

See the [book index](../INDEX.md) for historical verification and remaining dependencies.
