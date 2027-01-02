// Mapping the Commodore 64, Sheldon Leemon (1984), PDF page(s) 206–207.
// Exact 33 DATA bytes. Caller must bank character ROM in, disable interrupts and restore banking afterward.
* = $c000
.byte 169,0,133,251,133,253,169,208,133,252,169,240
.byte 133,254,162,16,160,0,177,251,145,253,136,208
.byte 249,230,252,230,254,202,208,240,96
