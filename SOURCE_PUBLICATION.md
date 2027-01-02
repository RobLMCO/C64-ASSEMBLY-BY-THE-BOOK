# Book-source publication tracker

The repository owner confirmed redistribution permission on 2027-01-01. Source snippets are transcribed from the owner-supplied PDFs, with original behavior and separately identified corrections retained. This does not grant any new license over the original works. Each file identifies book/page and test adaptation when applicable. Do not confuse candidate anchors, historical private tests, or synthetic fixtures with published original listings.

| Book | Prior native test units | Published original units | Corrections | New retest | State |
|---|---:|---:|---:|---|---|
| [B6](B6/source/README.md) | 11 | 11 | 1 | 10 pass, 1 original defect; corrected version passes | Prior native units published |
| [B7](B7/source/README.md) | 2 | 2 | 1 | 1 pass, 1 defect; corrected variant passes | Prior native units published |
| [B8](B8/source/README.md) | 7 | 7 | 0 | 7 pass | Prior native units published |
| [B9](B9/source/README.md) | 5 | 5 | 1 | 4 pass, 1 defect; corrected variant passes | Prior native units published |
| [B10](B10/source/README.md) | 2 | 2 | 0 | 2 pass | Prior native units published |
| [B17](B17/source/README.md) | 4 | 4 | 1 | 3 pass; 1 original assembly failure; corrected SAVE entry and adapted disk write pass | Prior native units published |
| [B19](B19/source/README.md) | 1 | 1 | 0 | 1 pass | Shared example across both editions |
| [B23](B23/source/README.md) | 11 | 11 | 0 | 11 pass | Prior native units published |
| [B13](B13/source/README.md) | 7 | 7 | 1 | 6 pass, 1 original toggle-off defect; correction passes | Prior native units published (6 DATA wrappers, 1 mnemonic fragment) |
| [B1](B1/INDEX.md) | 0 | 0 | 0 | N/A | BASIC sound programming; 84 BASIC captions, no native sources identified |
| [B21](B21/INDEX.md) | 0 | 0 | 0 | N/A | C reference, no standalone 6510 in 40 reviewed anchors |
| [B22](B22/INDEX.md) | 0 | 0 | 0 | N/A | Extended BASIC, no native source in eight nonmusic anchors |
| [B24](B24/INDEX.md) | 0 | 0 | 0 | N/A | BASIC/reference, no standalone 6510 source in 53 reviewed anchors |
| [B20](B20/source/README.md) | 9 | 4 | 4 (includes syntax-only intermediate) | 1 pass, 2 runtime discrepancies, 1 assembly failure; three corrected variants pass; syntax-only variant retains runtime defects | Prior nine native units covered by four source bodies |
| [B18](B18/source/README.md) | 14 | 15 (14 historical units) | 3 | 10 scoped passes, 4 discrepancies (including historical Maze documentation discrepancy), 1 partial; 3 corrections pass | Prior native units published |
| [B16](B16/source/README.md) | 11 | 11 | 2 | 8 scoped passes, 2 stale-fire discrepancies, 1 paddle partial; both corrections pass | Prior native units published |
| Other 8 titles | 413 | 0 newly published | 0 | Pending | Review and publish feasible native units; classify incomplete material |

**New book-source files: 94 .asm (80 original files and 14 variants: thirteen tested corrections and one syntax-normalization intermediate).** 92 assembled successfully; two originals preserve printed syntax defects and intentionally fail. Original retests: 64 scoped passes, 12 runtime or documentation discrepancies (includes previously observed Moving Maze fuel-rate discrepancy), 2 assembly failures, 2 partials. All thirteen corrections assembled and passed their bounded tests; the additional B20 syntax-only intermediate retains reproducible runtime defects. B17 tape transport untested; an adapted disk fixture saved and was independently extracted. Existing independent demonstrations and BASIC hosts are not counted. Further publication is in progress. Only source and verification notes are included, not the scanned books, ROMs, or generated binaries. Ambiguous OCR, undocumented dependencies, other architectures and non-native listings require separate disposition; no musical passages or protected song data are included.
