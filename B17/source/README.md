# B17: book source and verification

Transcribed from the owner-provided scan; permission to redistribute source confirmed by repository owner. Original publication rights remain with their holders. The original instruction behavior is retained except for labeled syntax conversions, fixtures and explicit corrected variant(s). See [book index](../INDEX.md).

Source scan SHA-256 (one-based PDF pages referenced in each file):
- B17.pdf: `9459a9a498f75c3b6029a7d44e74b20df094bb31b80d4bc16817b9457e7c9f5f`

Kick Assembler 5.25 and PAL VICE x64sc 3.9 (stock C64 ROM) were actually used for this publication batch. All passes are bounded to the observations below. No generated program, ROM or scan is distributed.

| Source | Result | Actual observation |
|---|---|---|
| [p010_add16.asm](p010_add16.asm) | PASS | Fixture $C100: FF 00 01 FF; result 00 00, carry set. Return at $C203. |
| [p011_patch_jump.asm](p011_patch_jump.asm) | PASS | Readback at $C006: 4C 00 50; patched operand $6000 to $5000. Modified JMP not executed. |
| [p016_save_original.asm](p016_save_original.asm) | FAIL (assembly) | Kick reports Syntax error, line 14 column 12, missing index after comma. Printed $FFDB is SETTIM, not SAVE. |
| [p016_save_corrected.asm](p016_save_corrected.asm) | PASS (bounded) | Both printed defects corrected. Tape entry $FFD8 reached with A=FB X=31 Y=D4, FB/FC=39 30, B7–BC=09 01 01 01 07 C0. Tape transport not tested. Separate disk fixture passed actual KERNAL SAVE with carry clear; D64 file ESEMPIO 1 independently extracted as 00 50 12 34 56 78 9A. |
| [p017_increment_pointer.asm](p017_increment_pointer.asm) | PASS | Pointer 51FF → 5200; CHROUT wrote screen byte 01 at $0400; returned. |

## Reproduction and evidence

Assemble each source with `java -jar KickAss.jar <file>.asm -o <file>.prg`. Use the VICE monitor with a fresh stock C64 after BASIC READY. Replace `<PRG>` with the local assembled file path. BRK used by the caller is a breakpoint, not executed.

### p010_add16

- Source SHA-256: `c06d878fd5365ce4b2db305d7c675795db4b35492841b10caaa9397fe3ad9a44`
- PRG SHA-256: `3044c60f383f7d80f5c56275fc845851138a63b35a72d71304a9de137f224200`

```text
load "<PRG>" 0
> c100 ff 00 01 ff
> c200 20 00 c0 00
break c203
g c200
m c100 c103
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,  14/$0e
>C:c100  00 00 01 ff
.;c203 00 00 0a f3 2f 37 00100011 004 014    2142770
```

### p011_patch_jump

- Source SHA-256: `78f140f5b36ecc82ce8f9f8d5f6b552392714fa76e652bd1a306e1140cd7478e`
- PRG SHA-256: `1310ea6cb946dbd0b50fe8c0a8412bac4eb008408c5a767cbd2393e35bc1f5cc`

```text
load "<PRG>" 0
> c200 20 00 c0 00
break c203
g c200
m c006 c008
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    3/$003,  57/$39
>C:c006  4c 00 50
.;c203 50 00 0a f3 2f 37 00100000 003 057    2142750
```

### p016_save_original

- Source SHA-256: `975aed2621fad942186dec5d479936f9d5d1f8e7cd646a9a7b1219d117425931`
- No PRG: assembly failed as printed.

### p016_save_corrected

- Source SHA-256: `9a06048ac7eaca6de4bf22febe07b187d970364f21b1632ff875821b3c76bda0`
- PRG SHA-256: `6e46f7888a8062e36409ff0ee70c7e89bc4ae4a4717fd2b66ef7d71f4ecb26b5`

```text
load "<PRG>" 0
break ffd8
g c000
m fb fc
m b7 bc
r
quit
```

Observed:
```text
#1 (Stop on  exec ffd8)    7/$007,  10/$0a
>C:00fb  39 30
>C:00b7  09 01 01 01  07 c0
.;ffd8 fb 31 d4 f1 2f 37 10100001 007 010    2142955
```
- Disk reproduction: in a temporary copy of corrected source change the range to `$5000,$5005`, replace TAX/TAY immediately after LDA #1 with LDX #8 / LDY #1, assemble; attach a fresh writable 1541 D64 to drive 8. The independent disk readback was 0050123456789a. This is a test fixture, not a second original or a canonical tape variant.

```text
load "<PRG>" 0
> 5000 12 34 56 78 9a
> c200 20 00 c0 00
break c203
g c200
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)  272/$110,  20/$14
.;c203 c7 fb 00 f3 2f 37 11110000 272 020    5579804
```

### p017_increment_pointer

- Source SHA-256: `47be61a34ed3ac54a7b7300ffddae0fefe40d2746157eea75811fee7a7ff7223`
- PRG SHA-256: `c9b07d33d494df5bc05aa05c76891f0502a99f6fa6d81f244af94170313ee901`

```text
load "<PRG>" 0
> fb ff 51
> 5200 41
> d3 00
> d6 00
> d1 00 04
> c200 20 00 50 00
break c203
g c200
m fb fc
m 0400 0400
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    8/$008,  33/$21
>C:00fb  00 52
>C:0400  01
.;c203 41 00 00 f3 2f 37 00100000 008 033    2143041
```

Four original units and one correction. Three original scoped passes, one assembly failure. Tape transport and proprietary assembler remain untested.
