# Demonstration validation

These are original, independent beginner exercises, not transcriptions. Each ASM file is intended for KickAssembler, loaded at $C000 and run with `SYS 49152`. Run one at a time. BASIC source is plain text to enter/tokenize in the C64 environment. The demonstrations are not compiled with KickAssembler or tested in VICE here.

| Demo | Verification result |
|---|---|
| B1 single tone | BASIC line order and final gate/volume-off statements checked; audio not rendered or heard. |
| B2 add16 | Instruction-subset execution: $4969, carry zero. |
| B2 bit mask | Instruction-subset execution: $A0 and $B6. |
| B2 visible screen | Exactly 1000 screen bytes filled; last 24 bytes unchanged. |
| B2 joystick | Sample CIA input $ED yielded active-low mask $12. |
| B3 bit fields | $AB unpacked to $0A and $0B. |
| B4 multiply | 13 × 17 = 221 in a two-byte result. |
| B5 sprite | 63 bytes of sprite data, pointer and register results checked using simulated memory. |
| B5 raster | Simulated register sequence reached expected end; original border color restored. |
| B6 hexadecimal nibble | All 256 possible input bytes tested against the expected uppercase hexadecimal digit for the low nibble. |
| B12 text row copy | 256 deterministic input patterns; exact 40-byte copy, source and guard bytes unchanged. |

The included `verify_demos.py` is a small independent 6502 instruction-subset encoder and execution checker, not a cycle-accurate emulator. It tests these specific demos and verifies branch offsets and the expected data writes. From the repository root run `python verify_demos.py`. VIC-II/SID/CIA behavior and visual/timing results require real hardware or VICE. The supplied Tic Tac Toe draft is excluded from those passing tests.

The next validation step is to assemble each ASM file with KickAssembler, load the binary into VICE or actual C64 hardware, check the outcomes at the documented addresses and provide screens or monitor reads.
