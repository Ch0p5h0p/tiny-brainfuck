# tiny-brainfuck

A brainfuck interpreter designed to be small enough for the .text section to be put in a discord bio

Discord has a bio character limit of 300, so in order to encode .text in hexcode, it needs to be 150 bytes long

## Current Stats
```
   text	   data	    bss	    dec	    hex	filename
    255	      0	  30000	  30255	   762f	bf
```

**Target**: 150 bytes (currently 170% of the target size)
