# txt_to_fasta.py
import sys

# Input and output file names
if len(sys.argv) != 3:
    print("Usage: python make_fasta.py <input_txt_file> <gene_ids_comma_separated>")
    sys.exit(1)
input_file = sys.argv[1]
gene_ids = sys.argv[2].split(",")
output_file = "pcr_sequences.fasta"

with open(input_file, "r") as infile, open(output_file, "w") as outfile:
    for gene, line in zip(gene_ids, infile):
        seq = line.strip().upper()
        outfile.write(f">{gene}\n{seq}\n")

print(f"FASTA file saved as: {output_file}")