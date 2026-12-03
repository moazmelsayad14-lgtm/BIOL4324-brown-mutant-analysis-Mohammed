# BIOL 4324 Workbook Notes

**Name:** Mohammed Elsayad  
**Project:** *Drosophila melanogaster* *brown* (*bw*) mutant analysis

## Steps Taken
1. **Setup and Reference Download (`01_download_data.sh`)**
   - Made `data/`, `scripts/`, and `results/` folders and connected the repo to GitHub.
   - Downloaded the FlyBase Release 6.69 chromosome FASTA and GFF annotation files.

2. **Extract the *bw* Reference (`02_extract_bw.sh`)**
   - Used `awk` to filter out the *bw* gene (`FBgn0000241`) from the GFF file into `results/bw_gene.gff`.
   - Loaded `miniforge/25.11.0` and used `bedtools getfasta` (`bedtools v2.31.1`) to pull out the 10,695 bp *bw* reference sequence (`results/bw_reference.fa`).

3. **Upload Lab Files and `.gitignore`**
   - Uploaded `Th2_G46_wild-type.ab1` and `Th2_G46_mutant.fa` to `data/`.
   - Added a `.gitignore` file so Git wouldn't try to upload the huge FlyBase genome and GFF files.

4. **Convert `.ab1` and Align Sequences (`extract_ab1.py`, `03_align_sequences.sh`)**
   - Used a Python script (`Python 3.12.12`) to pull the basecalled wild-type sequence (`WT-brown`, 699 bp) out of the `.ab1` file into FASTA format.
   - Aligned the reference, wild-type, and mutant sequences with `MAFFT v7.525` using `--auto --adjustdirection` since *bw* is on the minus strand.

5. **Exons and Sequence Lengths (`04_get_exons_and_lengths.sh`)**
   - Pulled the *bw* exon lines from the GFF file (`results/bw_exons.gff`) and counted sequence lengths in `results/sequence_lengths.txt` (reference: 10,695 bp, wild-type: 699 bp, mutant: 7,833 bp).

6. **BLAST and SnapGene**
   - Ran NCBI BLASTn on the trimmed wild-type sequence (292 bp) to confirm it matched the *bw* gene.
   - Mapped the mutant sequence in SnapGene to see the insertion boundaries (bp 1351-8873), the 4 bp `AGGG` duplication, and the premature stop codon at amino acid 329.
   - Ran FlyBase BLAST on the inserted sequence and identified it as a 7,519 bp *412* LTR retrotransposon (`412{}6501`).
