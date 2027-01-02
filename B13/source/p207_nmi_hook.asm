// Mapping the Commodore 64, Sheldon Leemon (1984), PDF page(s) 206–207.
// Exact 10 DATA bytes. Caller stores saved NMI vector at $CFFE and installs hook at $0318/$0319.
* = $cff4
.byte 72,169,4,141,136,2,104,108,254,207
