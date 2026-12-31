# B1: COMPUTE!'s Beginner's Guide to Commodore 64 Sound — John Heilborn (1984)

PDF extent: 260 pages. Printed-page numbers use the scan pagination offset verified against representative pages. These are OCR-located numbered captions (not a claim of complete transcription); omitted numbers need manual page-image review. The PDF is retained privately; no copyrighted prose, program bodies, binary dumps, or musical note sequences are copied here. Original educational demonstrations are labeled DEMO.

| Reference | Printed page | PDF page (1-based) | Status |
|---|---|---|---|
| Program 1-1 | 19 | 47 | Existing source file in repository |
| Program 1-2 | 20 | 48 | Location only |
| Program 1-3 | 22 | 50 | Location only |
| Program 1-4 | 23 | 51 | Location only |
| Program 1-5 | 26 | 54 | Location only |
| Program 1-6 | 28 | 56 | Location only |
| Program 1-7 | 30 | 58 | Location only |
| Program 1-8 | 32 | 60 | Location only |
| Program 1-9 | 33 | 61 | Location only |
| Program 1-10 | 34 | 62 | Location only |
| Program 2-1 | 40 | 68 | Location only |
| Program 2-2 | 42 | 70 | Location only |
| Program 2-3 | 43 | 71 | Location only |
| Program 2-4 | 44 | 72 | Location only |
| Program 2-5 | 45 | 73 | Location only |
| Program 2-6 | 49 | 77 | Location only |
| Program 2-7 | 63 | 91 | Location only |
| Program 2-8 | 65 | 93 | Location only |
| Program 2-9 | 66 | 94 | Location only |
| Program 2-10 | 67 | 95 | Location only |
| Program 2-11 | 67 | 95 | Location only |
| Program 2-12 | 69 | 97 | Location only |
| Program 3-2 | 86 | 114 | Location only |
| Program 3-3 | 86 | 114 | Location only |
| Program 3-4 | 87 | 115 | Location only |
| Program 3-5 | 87 | 115 | Location only |
| Program 3-6 | 89 | 117 | Location only |
| Program 3-7 | 90 | 118 | Location only |
| Program 3-8 | 91 | 119 | Location only |
| Program 3-9 | 92 | 120 | Location only |
| Program 3-10 | 93 | 121 | Location only |
| Program 3-11 | 95 | 123 | Location only |
| Program 3-12 | 96 | 124 | Location only |
| Program 3-13 | 98 | 126 | Location only |
| Program 3-14 | 98 | 126 | Location only |
| Program 3-15 | 99 | 127 | Location only |
| Program 3-16 | 101 | 129 | Location only |
| Program 3-18 | 103 | 131 | Location only |
| Program 3-19 | 105 | 133 | Location only |
| Program 3-20 | 107 | 135 | Location only |
| Program 3-21 | 109 | 137 | Location only |
| Program 3-22 | 110 | 138 | Location only |
| Program 3-23 | 111 | 139 | Location only |
| Program 3-24 | 112 | 140 | Location only |
| Program 3-25 | 114 | 142 | Location only |
| Program 3-26 | 115 | 143 | Location only |
| Program 3-27 | 116 | 144 | Location only |
| Program 3-28 | 118 | 146 | Location only |
| Program 3-29 | 119 | 147 | Location only |
| Program 3-30 | 120 | 148 | Location only |
| Program 3-31 | 122 | 150 | Location only |
| Program 3-32 | 123 | 151 | Location only |
| Program 3-34 | 124 | 152 | Location only |
| Program 4-1 | 131 | 159 | Location only |
| Program 4-2 | 132 | 160 | Location only |
| Program 4-3 | 133 | 161 | Location only |
| Program 4-4 | 136 | 164 | Location only |
| Program 4-6 | 145 | 173 | Location only |
| Program 4-7 | 146 | 174 | Location only |
| Program 4-8 | 148 | 176 | Location only |
| Program 4-9 | 149 | 177 | Location only |
| Program 4-10 | 150 | 178 | Location only |
| Program 4-12 | 155 | 183 | Location only |
| Program 5-1 | 163 | 191 | Location only |
| Program 5-2 | 164 | 192 | Location only |
| Program 5-3 | 166 | 194 | Location only |
| Program 5-4 | 169 | 197 | Location only |
| Program 5-6 | 173 | 201 | Location only |
| Program 5-8 | 177 | 205 | Location only |
| Program 5-10 | 181 | 209 | Location only |
| Program 5-11 | 189 | 217 | Location only |
| Program 5-12 | 190 | 218 | Location only |
| Program 5-13 | 192 | 220 | Location only |
| Program 5-14 | 193 | 221 | Location only |
| Program 5-15 | 194 | 222 | Location only |
| Program 5-16 | 195 | 223 | Location only |

## Assembly and VICE verification (2026-12-31)

Kick Assembler 5.25; VICE x64sc 3.9. Source commit: `486b9d62eb2fb62e1c4a33cecc4372c9b85b9ab2`. The executable files in this folder were checked as follows; the location-only rows above are not executable.

| Listing | Kick Assembler / tokenizer | VICE 3.9 | Actual observation |
|---|---|---|---|
| [B1_CH1_PG19_PROGRAM1_1.bas](B1_CH1_PG19_PROGRAM1_1.bas) | N/A — BASIC V2, petcat tokenization PASS | EXECUTION PASS / SOUND FAIL | Returned to BASIC READY after RUN. SID trace shows $D404=$40,$41,$40; only $D418 write was $00. Line 30 volume-on is inside REM; the program is silent after reset. VICE reSID PCM was zero during the sustained gate window (61,553 central samples). Line 70 also writes $D407 (voice 2 frequency low), rather than both voice 1 envelope registers. Preserve the original transcription; fix in a separate revision if requested. |
| [DEMO_SID_SINGLE_TONE.bas](DEMO_SID_SINGLE_TONE.bas) | N/A — BASIC V2, petcat tokenization PASS | PASS | Returned to READY. SID trace: $D418=$00,$08,$00; $D404=$00,$11,$10,$00. Nonzero reSID PCM during gate-on window (21,529 of 21,554 central samples; RMS 643.5 in 16-bit units). Volume was muted and gate closed at end; no subjective audio review. |

[Full validation report and build hashes](../DEMO_VALIDATION.md).
