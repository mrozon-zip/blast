#!/usr/bin/env bash
set -euo pipefail

# Usage check
if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <input_txt_file> <gene_ids_comma_separated> <base_folder_for_db>"
  echo "Example: $0 data/PCR_sequences.txt gadA,gadB,gadC /path/to/project"
  exit 1
fi

INPUT_TXT="$1"
GENE_IDS="$2"
BASE_FOLDER="$3"
FNA_FILE="${BASE_FOLDER}/$(basename "${BASE_FOLDER}")_bakta_annotation/$(basename "${BASE_FOLDER}").fna"

# Resolve script directory so we can call the scripts relative to this file
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Step 1/4: make_fasta.py -> pcr_sequences.fasta"
python "$SCRIPT_DIR/make_fasta.py" "$INPUT_TXT" "$GENE_IDS"

# Ensure db directory exists
mkdir -p "$BASE_FOLDER/db"

echo "==> Step 2/4: local_blastdb.sh -> BLAST db in $BASE_FOLDER/db/genome"
# NOTE: current local_blastdb.sh expects:
#   arg1 = input fna file path
#   arg2 = output base folder; script appends /db/genome
"$SCRIPT_DIR/local_blastdb.sh" "$FNA_FILE" "$BASE_FOLDER"

echo "==> Step 3/4: local_blast.sh -> TSV in $BASE_FOLDER/blast_genome.tsv"
# NOTE: current local_blast.sh expects:
#   arg1 = base folder containing /db/genome and where output TSV will be written
"$SCRIPT_DIR/local_blast.sh" "$BASE_FOLDER"

BLAST_TSV="$BASE_FOLDER/blast_genome.tsv"
BLAST_OUT="$BASE_FOLDER/blast_results.tsv"
if [ ! -f "$BLAST_TSV" ]; then
  echo "ERROR: Expected BLAST output not found at $BLAST_TSV"
  exit 1
fi

echo "==> Step 4/4: scores.py -> scores TSV (produced by scores.py)"
# scores.py takes the BLAST TSV as its single argument
python "$SCRIPT_DIR/scores.py" "$BLAST_TSV" "$BLAST_OUT"

echo "✅ Pipeline finished."
echo "   - FASTA: $SCRIPT_DIR/pcr_sequences.fasta"
echo "   - DB:    $BASE_FOLDER/db/genome.*"
echo "   - BLAST: $BLAST_TSV"
echo "   - Scores: $BLAST_OUT"