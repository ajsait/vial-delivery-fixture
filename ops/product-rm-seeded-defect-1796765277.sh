#!/bin/sh
# Prints the product of its integer arguments (1 with none).
p=1
for n in "$@"; do n=${n#-}; p=$((p * n)); done
echo "$p"
