#!/bin/bash
# countEq_getLargestEq.sh: count earthquakes AND find largest EQ_PRIMARY for a given country

if [ -z "$1" ]; then
  echo "Usage: ./countEq_getLargestEq.sh <COUNTRY>"
  exit 1
fi

echo "Total Earthquakes:"
awk -F'\t' -v c="$1" 'NR>1 && $3==c {n++} END {print n+0}' Year_Mag_Country.tsv

echo "Largest EQ_PRIMARY:"
awk -F'\t' -v c="$1" '
NR>1 && $3==c && $2!=" " && $2!="" {
  if ($2+0 > max) max=$2+0
}
END {
  if (max=="") print "NA";
  else print max
}' Year_Mag_Country.tsv
