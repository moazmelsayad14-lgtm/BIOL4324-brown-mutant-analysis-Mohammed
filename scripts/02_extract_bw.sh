#!/bin/bash
module load miniforge/25.11.0
eval "$(conda shell.bash hook)"
conda activate /project/stuckert/mmelsaya/bedtools_env

bedtools --version > results/software_versions.txt

if [ ! -s results/bw_gene.gff ]; then
    awk '$3 == "gene" && $9 ~ /ID=FBgn0000241;/' data/dmel-all-r6.69.gff > results/bw_gene.gff
fi

bedtools getfasta -fi data/dmel-all-chromosome-r6.69.fasta \
                  -bed results/bw_gene.gff \
                  -fo results/bw_reference.fa
