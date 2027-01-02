# B23: book source and verification

Transcribed from the owner-provided scan; permission to redistribute source confirmed by repository owner. Original publication rights remain with their holders. The original instruction behavior is retained except for labeled syntax conversions, fixtures and explicit corrected variant(s). See [book index](../INDEX.md).

Source scan SHA-256 (one-based PDF pages referenced in each file):
- B23.pdf: `bcde7a66d9532722caf2f244f8f533db678aefd2980b16a98283c105334a623e`

Kick Assembler 5.25 and PAL VICE x64sc 3.9 (stock C64 ROM) were actually used for this publication batch. All passes are bounded to the observations below. No generated program, ROM or scan is distributed.

| Source | Result | Actual observation |
|---|---|---|
| [p011_hello_world.asm](p011_hello_world.asm) | PASS | CHROUT produced 08 05 0C 0C 0F 20 17 0F 12 0C 04 at $0400–$040A. |
| [p014_rts_jump.asm](p014_rts_jump.asm) | PASS | RTS-directed fixture target returned A=5A to original caller. |
| [p016_selfmod_jsr.asm](p016_selfmod_jsr.asm) | PASS | JSR operand readback 20 0E C0; target returned A=6B. |
| [p026_relocate_hello.asm](p026_relocate_hello.asm) | PASS | 19-byte relocated code and data at $0B00–$0B12; screen bytes 08 05 0C 0C 0F; returned. |
| [p032_print_character.asm](p032_print_character.asm) | PASS | Fixture character 58 at $C000; CHROUT tail wrote screen code 18 and returned. |
| [p035_addval.asm](p035_addval.asm) | PASS | Pointer $20FE + 2 = $2100; carry set. |
| [p036_jmpeq.asm](p036_jmpeq.asm) | PASS | Set Z then clear Z; expected markers B1 and B2 returned respectively. |
| [p042_conditional_output.asm](p042_conditional_output.asm) | PASS | FLAG 1 -> 01 02 03 21; FLAG 0 -> 31 32 33 21 at $0400. Both builds verified. |
| [p042_p043_guard_indirect.asm](p042_p043_guard_indirect.asm) | PASS | Boundary insertion EA at $C0FF, pointer $C100=02 C1; target A=7B. Nonboundary pointer $C1FD=FF C1, target A=8C. Both returned. |
| [p049_delay.asm](p049_delay.asm) | PASS | X=0 Y=0, returned after nested counter loops. |
| [p050_increment_pointer.asm](p050_increment_pointer.asm) | PASS | Pointer 32FF → 3300; returned. |

## Reproduction and evidence

Assemble each source with `java -jar KickAss.jar <file>.asm -o <file>.prg`. Use the VICE monitor with a fresh stock C64 after BASIC READY. Replace `<PRG>` with the local assembled file path. BRK used by the caller is a breakpoint, not executed.

### p011_hello_world

- Source SHA-256: `9287566f91bcdd1e8d3203bb8e585c68dea4ccc91f3dfb0e08ad999f42693f89`
- PRG SHA-256: `e7d3c327d511f0a9c848193a1e2f1ee57a0a0612b8c33152d7adccc1053ab579`

```text
load "<PRG>" 0
> d3 00
> d6 00
> d1 00 04
> c200 20 10 27 00
break c203
g c200
m 0400 040a
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)   54/$036,  61/$3d
>C:0400  08 05 0c 0c  0f 20 17 0f  12 0c 04
.;c203 44 0b 0a f3 2f 37 00100011 054 061    2145967
```

### p014_rts_jump

- Source SHA-256: `1d649812a60b16585deb6b71fcf93c1d5ecf37e8079911655443b808df959cac`
- PRG SHA-256: `1d48d6222a6603eeee01bf706020a94db2e1b5c7773b885cff8a24b7980d6651`

```text
load "<PRG>" 0
> c200 20 00 c0 00
break c203
g c200
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,   6/$06
.;c203 5a 00 0a f3 2f 37 00100000 004 006    2142762
```

### p016_selfmod_jsr

- Source SHA-256: `e960e141fb16752cb5261da92cbe4e262d09eb0528a2faa16ad3139cb53974ac`
- PRG SHA-256: `0eb82d6f156075caf6b67ab8a56a3c759cde43a823d9d9bb5653eb32ec60ad79`

```text
load "<PRG>" 0
> c200 20 00 c0 00
break c203
g c200
m c00a c00c
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,  14/$0e
>C:c00a  20 0e c0
.;c203 6b 00 0a f3 2f 37 00100000 004 014    2142770
```

### p026_relocate_hello

- Source SHA-256: `0fa24317afbb6ac6dae43221f878fe60a9529bdbdf0fe16606501b5d60f38ea2`
- PRG SHA-256: `2a175436abec597218a61568ba763dc7325c03262c9274ca8df95d002dc621db`

```text
load "<PRG>" 0
> c200 20 00 30 00
break c203
g c200
m 0400 0404
m 0b00 0b12
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    9/$009,  36/$24
>C:0400  08 05 0c 0c  0f
>C:0b00  a2 00 bd 0e  0b 9d 00 04  e8 e0 05 d0  f5 60 08 05
>C:0b10  0c 0c 0f
.;c203 0f 05 0a f3 2f 37 00100011 009 036    2143107
```

### p032_print_character

- Source SHA-256: `a42e53568e38e5baea22cece6c844e07865609fa8d2e78e373d48faa12163078`
- PRG SHA-256: `f6c6d1c92252ac073d51b25ef03210f699cc212e37c531ada7f4ce8b60af9c30`

```text
load "<PRG>" 0
> c000 58
> d3 00
> d6 00
> d1 00 04
> c200 20 01 c0 00
break c203
g c200
m 0400 0400
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    8/$008,   9/$09
>C:0400  18
.;c203 58 00 0a f3 2f 37 00100000 008 009    2143017
```

### p035_addval

- Source SHA-256: `975589c69c2e2a546d8a6fdbac9e6d01ad6babe70d55064fa2f86c53ea8edaa2`
- PRG SHA-256: `ccd6a629558160dda408151581a7c8f64550772f1600e4eb0522cf948256413b`

```text
load "<PRG>" 0
> fb fe 20
> c200 20 00 c0 00
break c203
g c200
m fb fc
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,   5/$05
>C:00fb  00 21
.;c203 00 00 0a f3 2f 37 00100001 004 005    2142761
```

### p036_jmpeq

- Source SHA-256: `6b37464d8de4ea55cd83450868b03801c1750dce4fef2256574dc8cb3d8f702f`
- PRG SHA-256: `25cb9d7b6d17d1fd184c5ef5b68b15b5d9316caa691004dc87c58f4fd828a1ea`

```text
load "<PRG>" 0
r fl=22
> c200 20 00 c1 00
break c203
g c200
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    3/$003,  58/$3a
.;c203 b1 00 0a f3 2f 37 10100000 003 058    2142751
```

```text
load "<PRG>" 0
r fl=20
> c200 20 00 c1 00
break c203
g c200
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    3/$003,  56/$38
.;c203 b2 00 0a f3 2f 37 10100000 003 056    2142749
```

### p042_conditional_output

- Source SHA-256: `625b63b85c5617d74bf659b7fb7c9ad4e0dbbe682fff4ad5d6279bb2e089654a`
- PRG SHA-256: `6ea10d5d9a01d86bd35d79fdbd8b48c368f9b12f83a1d50f7726d57a21edf4c3`

```text
load "<PRG>" 0
> d3 00
> d6 00
> d1 00 04
> c200 20 00 c0 00
break c203
g c200
m 0400 0403
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)   21/$015,  28/$1c
>C:0400  01 02 03 21
.;c203 21 00 0a f3 2f 37 00100000 021 028    2143855
```
- FLAG=0 alternative (edit first .var line): PRG SHA-256 `e2c83bd0e81a25e14da3805b4b0c4d328b682d55c7e61f20bcb7209167f1b1be`

```text
load "<PRG>" 0
> d3 00
> d6 00
> d1 00 04
> c200 20 00 c0 00
break c203
g c200
m 0400 0403
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)   21/$015,  28/$1c
>C:0400  31 32 33 21
.;c203 21 00 0a f3 2f 37 00100000 021 028    2143855
```

### p042_p043_guard_indirect

- Source SHA-256: `ea9a08fbcb348dbf61ceb2d681953a532dbe26cfdc665f5cf659b587d144b129`
- PRG SHA-256: `6e2698b08e5bea36476dfb0eef5ecb8c35dc94468da89d1d32ec54bfc6086585`

```text
load "<PRG>" 0
> c300 20 00 c0 00
break c303
g c300
m c0ff c103
r
quit
```

Observed:
```text
#1 (Stop on  exec c303)    3/$003,  58/$3a
>C:c0ff  ea 02 c1 a9  7b
.;c303 7b 00 0a f3 2f 37 00100000 003 058    2142751
```

```text
load "<PRG>" 0
> c300 20 20 c1 00
break c303
g c300
m c1fd c201
r
quit
```

Observed:
```text
#1 (Stop on  exec c303)    3/$003,  58/$3a
>C:c1fd  ff c1 a9 8c  60
.;c303 8c 00 0a f3 2f 37 10100000 003 058    2142751
```

### p049_delay

- Source SHA-256: `5a338b9b14da7040f0775879beecf5f66d5c7ca3d82262c87984ab1b49da0eb1`
- PRG SHA-256: `07f276c8aa0a904a8e590ff57c571cdf9e58b6fc2447887f7ceb571c7516fabf`

```text
load "<PRG>" 0
> c200 20 00 c0 00
break c203
g c200
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)  302/$12e,  26/$1a
.;c203 00 00 00 f3 2f 37 00100010 302 026    2495708
```

### p050_increment_pointer

- Source SHA-256: `542e83ffd72dd6ee209883284ccf6ed071227a44a3f1edb027bc6d275160e4a4`
- PRG SHA-256: `ccc5c74d6cb05d82f89d20ad99f15f8aa7711904d7a43aeb27307b7115ff4a6c`

```text
load "<PRG>" 0
> fb ff 32
> c200 20 00 c0 00
break c203
g c200
m fb fc
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,   0/$00
>C:00fb  00 33
.;c203 00 00 0a f3 2f 37 00100000 004 000    2142756
```

Eleven original native units, all scoped passes. C128 PRIMM and proprietary Buddy macro bodies/export remain outside this scope. No extra units counted for multiple fixture scenarios.
