#!/bin/bash
# countEq.sh: count earthquakes for a given country (exact match in column 3)

if [ -z "$1" ]; then
  echo "Usage: ./countEq.sh <COUNTRY>"
  exit 1
fi

awk -F'\t' -v c="$1" 'NR>1 && $3==c {n++} END {print n+0}' Year_Mag_Country.tsv
