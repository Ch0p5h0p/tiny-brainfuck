# tiny-brainfuck

A brainfuck interpreter designed to be small enough for the code itself to be put in a discord bio

## Building
1. run `nix develop` to get the devshell
2. run a makerule from the set below

## Makerules
- `standalone`: build an ELF64 executable file for the interpreter
- `payload`: build just the binary payload (the code itself)
- `harness`: build the payload and the harness to make it runnable. see [this section](#rebuilding-harness) for how to swap `bf.bin` files
- `size`: print the size of everything
- `clean-objs`: clear out all `.o` files
- `clean`: clean (duh)

## `codec.sh`
A simple encoder and decoder to convert everything. `./codec.sh dec` takes in base64 data. `./codec.sh enc` takes in the filepath to the bin

## Rebuilding Harness
0. ensure you have a payload in the directory
1. run `make -o build/bf.bin harness` (builds harness without rebuilding bf.bin)
