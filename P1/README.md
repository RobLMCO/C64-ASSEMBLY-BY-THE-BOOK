# P1: Tic Tac Toe — supplied code PDF

Source: `commodore-64-tic-tac-toe-assembler.pdf`, PDF pages 1–14. This is a user-supplied code draft, separate from the copyrighted reference books. Page numbers and surrounding explanatory prose were removed; code was not corrected or silently normalized.

**Status: transcription/reference only, not a verified runnable build.** The listing uses indirect-indexed addressing through `screen_ptr` and `color_ptr`, but allocates those pointers at the end of the program rather than using zero-page addresses. That is a known blocker for a 6510/KickAssembler build. Additional game logic and input testing are required.
