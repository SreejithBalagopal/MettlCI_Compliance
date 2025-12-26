#!/bin/bash

for f in ./*.grm
do
    echo "$(git log --follow --format=%ad --date iso --reverse "$f" | head -n1) --> $f"
done | sort -n
