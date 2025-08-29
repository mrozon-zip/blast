# Local BLAST pipeline

## Usage
Prior to running make sure to install dependecies present in requirements.txt. \
\
Run the pipeline using the following command:

```bash
bash workflow.sh <path_to_PCR_sequences.txt> <comma_separated_gene_names> <absolute_path_to_WGS_folder>
```

Where:
- `<path_to_PCR_sequences.txt>`: Path to the input file containing PCR sequences.
- `<comma_separated_gene_names>`: Comma-separated list of gene names corresponding to the sequences.
- `<absolute_path_to_WGS_folder>`: Absolute path to the folder containing Whole Genome Sequencing (WGS) data.

*Note:* Pipeline was tested by running the command in the directory of the pipeline, and the pipeline was placed in the same directory where WGS directories were placed.

## Result file

The results will be saved in the output directory. By default, the result contains **only the 20 best hits per query**. If you want to change this number, edit the `-max_target_seqs <int>` parameter in the `local_blast.sh` script.

## make_fasta.py

This script assumes you have a `.txt` file with sequences separated by newlines. It normalizes sequences to uppercase. You must provide gene names in the correct order when running the script.