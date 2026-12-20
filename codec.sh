#!/usr/bin/env bash

case "$1" in
    "dec")
        echo $2 | base64 -d > bf.bin
        ;;
    "enc")
        cat $2 | base64 -w 0
        ;;
    *)
        echo "usage: codec [dec <data> | enc <filepath>]"
        ;;
esac
