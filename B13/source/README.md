# B13: Mapping the Commodore 64 — book source and verification

Owner-supplied scan, Sheldon Leemon (1984), SHA-256 `879aa5ea7a3629f53b2184f902bd0d9c98e009566556934c1ba98f2b89d3b92f`. PDF page numbers are one-based. Redistribution permission confirmed by repository owner. Original publication rights remain with rights holders. The six DATA-encoded units are **object-byte .asm wrappers**, not claimed to be printed mnemonic listings; the raster wait is printed mnemonic source. All source was checked against the scan. No scans, ROMs or binaries are distributed.

Kick Assembler 5.25 and PAL VICE x64sc 3.9 were actually run for this batch. Original units: 7 assembled, 6 scoped passes, 1 reproducible defect. Separate corrected variant assembled and passed. See [index](../INDEX.md) for prior classification.

| Source | PDF pages | Result | Verified observation |
|---|---|---|---|
| [p055_f1_hook.asm](p055_f1_hook.asm) | 55 | PASS | Installed $036B and saved $EB48; direct key 4 clears three flags; key 5 preserves them. |
| [p074_64word_original.asm](p074_64word_original.asm) | 74–75 | FAIL (runtime) | Relocated original installs $C020; SHIFT-A queues delete + PRINT, but second toggle restores erroneous $48DC. |
| [p074_64word_corrected.asm](p074_64word_corrected.asm) | 74–75 | PASS | Same keyboard fixture; second toggle restores stock $EB48. Hard-coded stock-ROM address, not a general prior-hook preservation solution. |
| [p151_raster_wait.asm](p151_raster_wait.asm) | 151 | PASS (fragment) | Test-only RTS supplied at $C005; returned at PAL raster line 256, A=$9B. |
| [p153_raster_colors.asm](p153_raster_colors.asm) | 152–153 | PASS (bounded) | Three hardware raster matches at lines 90, 98, 106; VIC background low nibble 1,2,3; X=15,14,13. Continuous loop. |
| [p165_three_region_irq.asm](p165_three_region_irq.asm) | 164–165 | PASS (bounded) | Installed $C032, saved $EA31; live IRQ cycled X=1,0,2,1 at lines 130,172,50,130, loading compare values 170,49,129,170 and changing VIC registers. |
| [p207_character_copy.asm](p207_character_copy.asm) | 206–207 | PASS | Full 4,096-byte RAM dump $F000–$FFFF matched locally installed character ROM byte for byte. Caller supplied banking and disabled interrupts; CPU port restored to $37. |
| [p207_nmi_hook.asm](p207_nmi_hook.asm) | 206–207 | PASS (direct hook) | A=$7A preserved; $0288=$04; chained to fixture vector. |

No complete BASIC host, physical key/NMI, or pixel-by-pixel chart demonstration is certified. Original 64word loader adjusts four offsets (26,81,123,133); both wrappers apply its documented $C0 high byte. The separate correction changes bytes 9 and 14 only. All other DATA wrappers reproduce the printed bytes exactly.

## Reproduction

Assemble each file locally: `java -jar KickAss.jar <source>.asm -o <PRG>`. Run monitor commands in a fresh stock PAL C64 at BASIC READY. The monitor breakpoint at a BRK is not executed. The commands below reproduce the actual tests; replace local paths as needed.

### p055_f1_hook

- Source SHA-256: `6d5299ebf8b94bfdc42508ab27f989956bf5dd2e7a9f5dc8454bfe577f7fa64d`
- PRG SHA-256: `e4c363eff19438aa9bfdfd7a5a1a8e94b32b1d59cf4e830e6d7726b8fbd97faa`

**B13_f1**

```text
load "<PRG>" 0
> c200 20 52 03 00
break c203
g c200
m 028f 0290
m 032e 032f
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,  20/$14
>C:028f  6b 03
>C:032e  48 eb
.;c203 03 00 0a f3 2f 37 00100000 004 020    2142776
```

**B13_f1_key4**

```text
load "<PRG>" 0
> 032e 00 c2
> 00cb 04
> 00c7 01
> 00d4 01
> 00d8 02
break c200
g 036b
m c7 c7
m d4 d4
m d8 d8
r
quit
```

Observed:
```text
#1 (Stop on  exec c200)    3/$003,  62/$3e
>C:00c7  00
>C:00d4  00
>C:00d8  00
.;c200 00 00 0a f3 2f 37 00100011 003 062    2142755
```

**B13_f1_key5**

```text
load "<PRG>" 0
> 032e 00 c2
> 00cb 05
> 00c7 01
> 00d4 01
> 00d8 02
break c200
g 036b
m c7 c7
m d4 d4
m d8 d8
r
quit
```

Observed:
```text
#1 (Stop on  exec c200)    0/$000,  15/$0f
>C:00c7  01
>C:00d4  01
>C:00d8  02
.;c200 05 00 0a f3 2f 37 00110001 000 015    2142519
```

### p074_64word_original

- Source SHA-256: `fd805fef59fd9bb7843abadffc83c55719536ec4cb1d33e61071001e5a3e53c0`
- PRG SHA-256: `c91eb2364023e4cd3595976b1cd700bae75f164acd3239c2b8c968ab8c181651`

**B13_toggle_original**

```text
load "<PRG>" 0
> c200 20 00 c0 20 00 c0 00
break c203
g c200
m 028f 0290
break c206
g c203
m 028f 0290
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,  13/$0d
>C:028f  20 c0
#2 (Stop on  exec c206)    4/$004,  49/$31
>C:028f  dc 48
.;c206 48 00 0a f3 2f 37 00100001 004 049    2142805
```

**B13_key_original**

```text
load "<PRG>" 0
> d4 00
> 028d 01
> d7 c1
> 00c6 00
break eb48
g c020
m 00c6 00c6
m 0277 027c
r
quit
```

Observed:
```text
#1 (Stop on  exec eb48)   36/$024,  14/$0e
>C:00c6  06
>C:0277  14 50 52 49  4e 54
.;eb48 14 05 05 f3 2f 37 00110001 036 014    2144786
```

### p074_64word_corrected

- Source SHA-256: `ff91a7bc42079344715720123f09cf9efb0a3602fdacae7ac97ec876d8784f40`
- PRG SHA-256: `d1a3df8a93a56643853270e071324ae283ebab2b308612937a70f4551180c635`

**B13_toggle_corrected**

```text
load "<PRG>" 0
> c200 20 00 c0 20 00 c0 00
break c203
g c200
m 028f 0290
break c206
g c203
m 028f 0290
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)    4/$004,  13/$0d
>C:028f  20 c0
#2 (Stop on  exec c206)    4/$004,  49/$31
>C:028f  48 eb
.;c206 eb 00 0a f3 2f 37 10100001 004 049    2142805
```

**B13_key_corrected**

```text
load "<PRG>" 0
> d4 00
> 028d 01
> d7 c1
> 00c6 00
break eb48
g c020
m 00c6 00c6
m 0277 027c
r
quit
```

Observed:
```text
#1 (Stop on  exec eb48)   36/$024,  14/$0e
>C:00c6  06
>C:0277  14 50 52 49  4e 54
.;eb48 14 05 05 f3 2f 37 00110001 036 014    2144786
```

### p151_raster_wait

- Source SHA-256: `6c637646b79f7ffe106ce6bc036979ef5697d225d7b78fbdf1eff3ba60fff775`
- PRG SHA-256: `09e829c21657ee44dd9381c24215505ae2989ea54db2bd755bdf25946c0a2067`

**B13_raster_wait**

```text
load "<PRG>" 0
> c005 60
> c200 20 00 c0 00
break c203
g c200
r
quit
```

Observed:
```text
#1 (Stop on  exec c203)  256/$100,  12/$0c
.;c203 9b 00 0a f3 2f 37 10100000 256 012    2158644
```

### p153_raster_colors

- Source SHA-256: `eef593cd78dba87b1d0996ddf684f9f3323d0211461bf1983dc34ed53ff51b9a`
- PRG SHA-256: `801a5bfde31628c8b1068fb925f3ea18a6f58c5ee69cddb361338c25fd03f5ca`

**B13_color2**

```text
load "<PRG>" 0
break c01b
g c000
m d021 d021
r
g
m d021 d021
r
g
m d021 d021
r
quit
```

Observed:
```text
#1 (Stop on  exec c01b)   90/$05a,  13/$0d
>C:d021  f1
.;c01b 5a 0f 0a f3 2f 37 10110101 090 013    2148187
#1 (Stop on  exec c01b)   98/$062,  15/$0f
>C:d021  f2
.;c01b 62 0e 0a f3 2f 37 10110101 098 015    2148693
#1 (Stop on  exec c01b)  106/$06a,  17/$11
>C:d021  f3
.;c01b 6a 0d 0a f3 2f 37 10110101 106 017    2149199
```

### p165_three_region_irq

- Source SHA-256: `16f7c29773cde8c4871ab61190a2eb01956346a05f67eaeb651921573552ba29`
- PRG SHA-256: `941a873d7ec8379db1db556b3357dbc5d1ba19958e15ecef302a591c891fba08`

**B13_irq2**

```text
load "<PRG>" 0
> c200 20 00 c0 4c 03 c2
break c203
g c200
m 0314 0315
m c06e c06f
delete 1
break c064
g c203
r
m d011 d018
m d021 d021
g
r
m d011 d018
m d021 d021
g
r
m d011 d018
m d021 d021
g
r
m d011 d018
m d021 d021
quit
```

Observed:
```text
#1 (Stop on  exec c203)    3/$003,  13/$0d
>C:0314  32 c0
>C:c06e  31 ea
#1 (Stop on  exec c064)  130/$082,  38/$26
.;c064 aa 01 0a ed 2f 37 10100100 130 038    2150732
>C:d011  1b 82 00 00  00 c8 00 15
>C:d021  f6
#1 (Stop on  exec c064)  172/$0ac,  19/$13
.;c064 31 00 0a ed 2f 37 00100100 172 019    2153359
>C:d011  3b ac 00 00  00 d8 00 19
>C:d021  f0
#1 (Stop on  exec c064)   50/$032,  44/$2c
.;c064 81 02 0a ed 2f 37 10100100 050 044    2165354
>C:d011  3b 32 00 00  00 c8 00 19
>C:d021  f0
#1 (Stop on  exec c064)  130/$082,  38/$26
.;c064 aa 01 0a ed 2f 37 10100100 130 038    2170388
>C:d011  1b 82 00 00  00 c8 00 15
>C:d021  f6
```

### p207_character_copy

- Source SHA-256: `25e2c7d7bc001adfee1171ed66c7104f19b625ad16d00e5e2b934546dccf0954`
- PRG SHA-256: `4fb07f8da0b0ea03694072243db153b709a1490624c19e02e2b30b0384effb38`

**B13_char**

```text
load "<PRG>" 0
> c200 78 a9 33 85 01 20 00 c0 a9 37 85 01 00
break c208
g c200
save "run/B13_char_rom.bin" 0 d000 dfff
break c20c
g c208
bank ram
save "run/B13_char_ram.bin" 0 f000 ffff
m 0001 0001
r
quit
```

Observed:
```text
#1 (Stop on  exec c208)  170/$0aa,  16/$10
#2 (Stop on  exec c20c)  170/$0aa,  21/$15
>C:0001  00
.;c20c 37 00 00 f3 2f 37 00110100 170 021    2212203
```

The saved RAM file is a PRG with a two-byte load address. Remove those bytes, then compare with the local 4,096-byte character ROM; all bytes matched. The monitor ROM dump itself is not used as the acceptance reference because the I/O/ROM bank view can differ.

### p207_nmi_hook

- Source SHA-256: `2c62aeef763c062f96d031a11aed5dbfd8dddab0f6060a636fe444d4b73758d9`
- PRG SHA-256: `fa6f86d9be262285f16ed0054ab295bcb16cfd3f151b780ce55c1e21dda5cd76`

**B13_nmi**

```text
load "<PRG>" 0
> cffe 00 c2
> 0288 c8
r a=7a
break c200
g cff4
m 0288 0288
r
quit
```

Observed:
```text
#1 (Stop on  exec c200)    3/$003,  57/$39
>C:0288  04
.;c200 7a 00 0a f3 2f 37 00100000 003 057    2142750
```
