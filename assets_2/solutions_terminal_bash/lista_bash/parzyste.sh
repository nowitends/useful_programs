#!/usr/bin/env bash

i=2
while [ "$i" -le 100 ]; do
    echo "$i"
    i=$((i + 2))
done > parzyste.txt
