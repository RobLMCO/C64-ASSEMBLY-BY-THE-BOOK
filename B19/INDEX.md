# B19: The Final Cartridge III — Riska B.V., German and Italian manuals

Two distinct language editions document the same cartridge. This reference index covers the BASIC development tools and machine-language monitor only. It does not distribute the cartridge ROM or describe freezer/copy-protection workflows. Coordinates are one-based PDF pages.

## German edition (60 PDF pages)

| Topic | PDF page |
|---|---:|
| Extended BASIC addendum | 3 |
| BASIC editing and scrolling | 32 |
| BASIC auto-numbering | 35 |
| Search and replace | 38 |
| BASIC memory information | 39 |
| Machine-language monitor | 48 |
| Program debugging | 52 |
| ROM and memory selection | 54 |
| Monitor commands | 55 |
| Exit monitor | 57 |

0 candidate code-bearing page anchors from selected sections (four-line threshold, not a count of unique listings): none.

## Italian edition (46 PDF pages)

| Topic | PDF page |
|---|---:|
| BASIC programming tools | 21 |
| Listing editing | 22 |
| Extended BASIC commands | 24 |
| Search | 28 |
| BASIC memory information | 29 |
| Entering monitor | 36 |
| Disassembly | 39 |
| Monitor commands | 43 |

0 candidate code-bearing page anchors from selected sections (four-line threshold, not a count of unique listings): none.

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. **Not applicable — index only.** No tracked ASM or BASIC source file exists in this folder at the tested commit. Each printed-page/PDF-page/section/candidate listing here remains a reference locator, not a runnable or verified program; no assembler or emulator result is claimed for it.

[Full validation report and build hashes](../DEMO_VALIDATION.md).

## PDF source verification (2027-01-01)

Both editions were independently checked: German (60 PDF pages) selected development/monitor anchors 3, 32, 35, 38, 39, 48, 52, 54, 55, 57, plus monitor continuation 47–57; Italian (46 PDF pages) anchors 21, 22, 24, 28, 29, 36, 39, 43, plus monitor continuation 36–43. Most material is command syntax, examples dependent on the proprietary cartridge, register/memory displays, or isolated instruction examples, rather than standalone programs. The zero-candidate OCR threshold missed one short executable sample in both editions.

| Edition / PDF page | Classification | Kick Assembler 5.25 / VICE x64sc 3.9 |
|---|---|---|
| German 50–52; Italian 38–40 | Identical border/background demonstration, disassembly shown German 51 / Italian 39 | PASS. Reassembled the five-instruction example at $3000, matching its listed machine-code bytes. Initialized border/background to nonzero colors, executed to the BRK at $300A; readbacks $D020 and $D021 both had low nibble zero. |
| German 3–4, 32, 35, 38–39; Italian 21–24, 28–29 | Extended BASIC and editor examples | Not stock BASIC V2 standalone programs; cartridge required, not verified. |
| Remaining reviewed monitor anchors | Monitor syntax, data displays, isolated instruction/BRK illustrations | Not executable programs. |

**Summary:** one distinct executable machine-code sample shared by both editions, assembled and functionally tested successfully on stock PAL C64 emulation. Cartridge-specific behavior and ROM were not tested. No original code, ROM or binary has been published.

## Published source and retest (2027-01-02)

[Actual Kick Assembler source files and verification evidence](source/README.md). One shared sample from both editions passes on stock C64. The earlier publication restrictions in the historical checkpoints describe the status at those dates; the owner has since confirmed redistribution permission. No original book scans, ROMs or generated binaries are included.
