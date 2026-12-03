# BIOL 4324 - Drosophila brown Mutant Analysis

## About This Project
For this project, I analyzed a brown-eyed mutant strain of *Drosophila melanogaster* (`Th2_G46`) using my lab sequencing files and command-line tools on the UH Sabine cluster. By comparing the wild-type and mutant sequences to the FlyBase reference genome, I found a 7,519 bp *412* retrotransposon insertion in the *brown* (*bw*) gene that causes a frameshift and a premature stop codon at amino acid 329.

## Folders
- `data/` - My wild-type (`.ab1`) and mutant (`.fa`) sequencing files. The big FlyBase genome and GFF files are ignored in `.gitignore` because they are too large for GitHub.
- `scripts/` - The Bash and Python scripts I ran on Sabine.
- `results/` - Extracted *bw* sequences, exon annotations, MAFFT alignment, sequence lengths, software versions, and report figures.
- `WORKBOOK.md` - Step-by-step notes of what I ran.

## Tools Used
- UH Sabine cluster (`miniforge v25.11.0`)
- `bedtools v2.31.1`
- `Python 3.12.12`
- `MAFFT v7.525`
- FlyBase Release 6.69 (`FBgn0000241`)
- SnapGene, NCBI BLASTn, and FlyBase BLAST

## How to Run the Scripts
Run these in order from the main repo folder on Sabine:

    bash scripts/01_download_data.sh
    bash scripts/02_extract_bw.sh
    bash scripts/03_align_sequences.sh
    bash scripts/04_get_exons_and_lengths.sh

## Main Results
- FlyBase *bw* reference length: 10,695 bp (chromosome 2R: 23,527,805-23,538,499, minus strand)
- Wild-type Sanger sequence length: 699 bp raw (292 bp trimmed; 100% NCBI BLAST match to *bw*)
- Mutant sequence length: 7,833 bp
- Insertion: 7,519 bp *412* LTR retrotransposon (7,523 bp in SnapGene including the 4 bp `AGGG` duplication), causing a premature stop codon at residue 329.
