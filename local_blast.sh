#!/bin/bash
if [ "$#" -ne 1 ]; then
    echo "Usage: ./local_blast.sh <folder_with_input_and_db>"
    exit 1
fi
base_folder="$1"

blastn \
  -query "pcr_sequences.fasta" \
  -db "$base_folder/db/genome" \
  -strand both \
  -max_target_seqs 20 \
  -outfmt '6 qseqid sseqid pident length mismatch gapopen gaps qstart qend sstart send evalue bitscore qlen slen qcovs qcovhsp sstrand' \
  > "$base_folder/blast_genome.tsv"