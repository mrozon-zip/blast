#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Usage: ./local_blastdb.sh <input_fna_file> <output_folder>"
    exit 1
fi
input_file="$1"
output_folder="$2/db/genome"

makeblastdb \
  -in "$input_file" \
  -dbtype nucl \
  -parse_seqids \
  -out "$output_folder"