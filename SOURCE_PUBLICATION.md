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
| Other 16 titles | 454 | 0 newly published | 0 | Pending | Review source units and classify non-native/incomplete material |

**New book-source files: 47 .asm (43 original units and 4 corrections).** 46 assembled successfully; one original preserves the printed syntax defect and intentionally fails. Original retests: 39 scoped passes, 3 runtime discrepancies, 1 assembly failure. All four corrections assembled and passed their bounded tests (B17 tape transport untested; an adapted disk fixture saved and was independently extracted). Existing independent demonstrations and BASIC hosts are not counted. Further publication is in progress. Only source and verification notes are included, not the scanned books, ROMs, or generated binaries. Ambiguous OCR, undocumented dependencies, other architectures and non-native listings require separate disposition; no musical passages or protected song data are included.
