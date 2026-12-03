#!/bin/bash

# Pull out the exon annotations in the bw gene region
awk '$1 == "2R" && $3 == "exon" && $4 >= 23527805 && $5 <= 23538499' data/dmel-all-r6.69.gff > results/bw_exons.gff

# Check sequence lengths (in bp)
echo "Reference bw length:" > results/sequence_lengths.txt
grep -v "^>" results/bw_reference.fa | tr -d '\n' | wc -c >> results/sequence_lengths.txt

echo "Wild-type length:" >> results/sequence_lengths.txt
grep -v "^>" results/Th2_G46_wild-type.fa | tr -d '\n' | wc -c >> results/sequence_lengths.txt

echo "Mutant length:" >> results/sequence_lengths.txt
grep -v "^>" data/Th2_G46_mutant.fa | tr -d '\n' | wc -c >> results/sequence_lengths.txt
