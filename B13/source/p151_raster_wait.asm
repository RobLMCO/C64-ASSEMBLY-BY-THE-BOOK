// Mapping the Commodore 64, Sheldon Leemon (1984), PDF page(s) 151.
// Printed two-instruction fragment, not a callable routine; test harness supplies successor RTS.
* = $c000
LOOP: lda $D011
      bpl LOOP
