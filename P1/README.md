# P1: Tic Tac Toe — supplied code PDF

Source: `commodore-64-tic-tac-toe-assembler.pdf`, PDF pages 1–14. This is a user-supplied code draft, separate from the copyrighted reference books. Page numbers and surrounding explanatory prose were removed; code was not corrected or silently normalized.

**Status: transcription/reference only, not a verified runnable build.** The listing uses indirect-indexed addressing through `screen_ptr` and `color_ptr`, but allocates those pointers at the end of the program rather than using zero-page addresses. That is a known blocker for a 6510/KickAssembler build. Additional game logic and input testing are required.

## Assembly and VICE verification (2026-12-31)

Tested unmodified source at commit `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2` with Kick Assembler 5.25 and VICE x64sc 3.9.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [TicTacToe_PDF_REFERENCE_DRAFT.asm](TicTacToe_PDF_REFERENCE_DRAFT.asm) | FAIL | BLOCKED | Actual Kick Assembler 5.25 output: 2 errors, 0 warnings; lines 124:23 and 125:23 Unknown symbol x (indexed-address operands use +x instead of ,x). No PRG produced, VICE not run. The documented non-zero-page indirect pointers are an additional likely blocker; gameplay/input checks remain outstanding. Source preserved unchanged. |

[Full validation report](../DEMO_VALIDATION.md).
