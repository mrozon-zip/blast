import pandas as pd
import sys

cols = ["qseqid","sseqid","pident","length","mismatch","gapopen","gaps",
        "qstart","qend","sstart","send","evalue","bitscore","qlen","slen",
        "qcovs","qcovhsp","sstrand"]

input_file = sys.argv[1]
output_file = sys.argv[2]
df = pd.read_csv(input_file, sep="\t", names=cols)
df.to_csv(output_file, sep="\t", index=False)