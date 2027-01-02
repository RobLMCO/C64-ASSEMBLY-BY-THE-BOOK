# B6: Downloadable assembly listings

These original-code transcriptions are from Jim Butterfield, *Machine Language for the Commodore 64 and Other Commodore Computers* (1984), 350-page source scan. Owner confirmed redistribution permission on 2027-01-01. No change to the original rights or grant of a new license is implied. Source pages and any harness adaptations are in each file. Retested 2027-01-01 ET with Kick Assembler 5.25 and PAL VICE x64sc 3.9. Eleven original units assemble, ten pass bounded emulation, one fails as printed; the separate correction passes. Independent demo in the parent directory is not counted.

Source PDF SHA-256: `1577c598da1fd4144e9484a526e22a32683c888f4e246f4feb8e627f6074d596`.

| Source | Kick | VICE | Observed outcome | Assembled PRG SHA-256 |
|---|---|---|---|---|
| [p013_byte_exchange.asm](p013_byte_exchange.asm) | PASS | PASS | Monitor stopped before BRK at $0348; $0380/$0381 changed from $36/$91 to $91/$36. | `3647f1e6101133ced4b6461b762dda1089b266bb9879302935c4fb1964b048d9` |
| [p033_hello.asm](p033_hello.asm) | PASS | PASS | Screen bytes 08 05 0c 0c 0f (HELLO); returned with X=$06 and A=$0d. | `966b0bab329d08d9fef61589b866a55f8830a58b103073ba9609fe317717c78b` |
| [p060_add8.asm](p060_add8.asm) | PASS | PASS | $ff+1 → $00; carry set. | `021d4df6e7ff3b773fc8abca712355bf141ebe8e5fae8917ebd073a3b68a12dc` |
| [p060_add16.asm](p060_add16.asm) | PASS | PASS | $ffff+1 → $0000; carry set. | `bff91a5696e36ce36d2971001e6d898483fe5b29b9a054891120803f2120722b` |
| [p061_sub8.asm](p061_sub8.asm) | PASS | PASS | 0−1 → $ff; carry clear. | `a63f0d3fa8611976bb9915ebd6febdfa614da35125ed46d5d374ed6b99198342` |
| [p116_stack_jump.asm](p116_stack_jump.asm) | PASS | PASS | Reached $2469; SP=$f3 unchanged. | `863754ed1e84a95af7dec04837aa1116fd16327e569bb083f090f0888a7a70ff` |
| [p116_table_dispatch.asm](p116_table_dispatch.asm) | PASS | PASS | Fixture X=0 → $2469; X=1 → $3578; SP=$f3. | `cd2151cd82ebbd414c8f1f0117d5bb9f211f58c5ba8111788dc8035f110535da` |
| [p123_chrget.asm](p123_chrget.asm) | PASS | PASS | Pointer crossed $20ff, skipped a space and read $39 at $2100; carry clear. Zero-page operands explicitly encoded. | `a59cb567752e7cca5105da37fa0a60bd6888e6f9d98b26544178f15571765625` |
| [p125_basic_wedge.asm](p125_basic_wedge.asm) | PASS | PASS (bounded) | Installer set vector to $033c and saved $a7e4; hook printed ten stars, advanced TXTPTR to $2100 and reached chain. Earlier full BASIC integration is recorded in the book index. | `7de8c225acc2530d1fc53a716697143a4990bd7dba02e6d9c9c9220c38cc4be8` |
| [p132_and_loop_original.asm](p132_and_loop_original.asm) | PASS | FAIL (as printed) | All-$ff data yields A=$00, X=$64. | `084478119956288eaefa045f78e29575becf7ba9f431bf18c74e53aca6d9a792` |
| [p132_and_loop_corrected.asm](p132_and_loop_corrected.asm) | PASS | PASS (correction) | 98 $ff bytes followed by $3f and $f3 yields A=$33; X=$64. | `742ef173d151ea3da6c0ff4510115245fab481dbd6af041b62f86ea1bdb81635` |
| [p139_file_transfer.asm](p139_file_transfer.asm) | PASS | PASS (disk → screen) | Actual 1541 D64 SEQ file containing TEST FILE yielded all nine screen characters; open-file count $98 returned to zero. Separate channel-open/close harness. | `659c15e6b2c77c98cc13ddd059d7808ef60eecd67a4e3f16f259345fcc14e142` |

## Build and run

`java -jar KickAss.jar <source>.asm -o listing.prg`

These are source fragments and monitor-loadable programs at their printed or explicitly identified addresses, not all autostart PRGs. Load via the VICE monitor, supply documented operands, and execute address using a JSR wrapper if the listing returns via RTS. Reset between tests, especially CHRGET and the BASIC wedge. For file transfer, set logical channels 1 and 2 before SYS 2560 and reserve native code memory. The BASIC host on p. 139 has a separate filename typo: lines 220 and 230 should use F$ (the output name), rather than N$; the corrected disk-output path was verified in the earlier full host test. Tape transport remains untested.

The corrected AND loop needs 1,177 CPU instruction cycles including RTS, excluding caller JSR and interrupts, not the printed 1,171; it reads $17e0–$1843 inclusive. The correction changes only the accumulator seed.

Supermon BASIC generator is not included: the scan contains unresolved OCR ambiguity and the printed generator is not an independent native mnemonic listing. No music, ROMs, generated binaries, or private PDF links are published. See [book index](../INDEX.md) for prior full BASIC and disk-to-disk integration evidence.
