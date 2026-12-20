# tiny-brainfuck

A brainfuck interpreter designed to be small enough for the code itself to be put in a discord bio

## Building
1. run `nix develop` to get the devshell
2. run a makerule from the set below

## Makerules
- `standalone`: build just the bf file (will SEGV since one argument to the main function is memory for the tape)
- `payload`: build just the binary payload (the code itself)
- `harness`: build the payload and the harness to make it runnable. you can swap out the `bf.bin` file with one you decoded to run it in the harness
- `size`: print the size of everything
- `clean-objs`: clear out all `.o` files
- `clean`: clean (duh)

## `codec.sh`
A simple encoder and decoder to convert everything. `./codec.sh dec` takes in base64 data. `./codec.sh enc` takes in the filepath to the bin
