# B19: book source and verification

Transcribed from the owner-provided scan; permission to redistribute source confirmed by repository owner. Original publication rights remain with their holders. The original instruction behavior is retained except for labeled syntax conversions, fixtures and explicit corrected variant(s). See [book index](../INDEX.md).

Source scan SHA-256 (one-based PDF pages referenced in each file):
- B19de.pdf: `a60985b733f15c7f3bdd06c73286a103714e6aa372191d0b9a71d82471f1ae12`
- B19it.pdf: `9b3e8b94051fc652b73f42175508cd2789ef8a98db5d38630ff0d1d881e5ac4b`

Kick Assembler 5.25 and PAL VICE x64sc 3.9 (stock C64 ROM) were actually used for this publication batch. All passes are bounded to the observations below. No generated program, ROM or scan is distributed.

| Source | Result | Actual observation |
|---|---|---|
| [p051_p039_border_background.asm](p051_p039_border_background.asm) | PASS | Border/background initialized to 7/6; stopped before BRK at $300A and read $D020/D021=F0/F0 (both low nibbles zero). |

## Reproduction and evidence

Assemble each source with `java -jar KickAss.jar <file>.asm -o <file>.prg`. Use the VICE monitor with a fresh stock C64 after BASIC READY. Replace `<PRG>` with the local assembled file path. BRK used by the caller is a breakpoint, not executed.

### p051_p039_border_background

- Source SHA-256: `f739341c280d28d529e16f541f8ca4a6de62869bfc1e300d5e2d30cb772f7b5b`
- PRG SHA-256: `c230991a469aa343078f7eb8a26cafc53d39231dfb8c51241342bd010da6372e`

```text
load "<PRG>" 0
> d020 07 06
break 300a
g 3000
m d020 d021
r
quit
```

Observed:
```text
#1 (Stop on  exec 300a)    0/$000,  14/$0e
>C:d020  f0 f0
.;300a 00 00 0a f3 2f 37 00110010 000 014    2142518
```

One distinct unit shared by both language editions. Cartridge monitor and ROM not tested.
