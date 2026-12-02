#!/bin/bash
mkdir -p data

wget -P data/ https://s3ftp.flybase.org/genomes/Drosophila_melanogaster/current/fasta/dmel-all-chromosome-r6.69.fasta.gz
wget -P data/ https://s3ftp.flybase.org/genomes/Drosophila_melanogaster/current/gff/dmel-all-r6.69.gff.gz

gunzip data/dmel-all-chromosome-r6.69.fasta.gz
gunzip data/dmel-all-r6.69.gff.gz
