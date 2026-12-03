#!/bin/bash
set -e
module load miniforge/25.11.0

# 1. Extract wild-type Sanger sequence from .ab1 to FASTA
python3 scripts/extract_ab1.py data/Th2_G46_wild-type.ab1 results/Th2_G46_wild-type.fa

# 2. Combine reference, wild-type, and mutant sequences
cat results/bw_reference.fa results/Th2_G46_wild-type.fa data/Th2_G46_mutant.fa > results/bw_combined.fa

# 3. Locate MAFFT v7.525
MAFFT_BIN=$(find /project/stuckert/bioinformatics -name mafft -type f -executable 2>/dev/null | head -n 1)
if [ -z "$MAFFT_BIN" ]; then
    MAFFT_BIN=$(which mafft 2>/dev/null || true)
fi

if [ -z "$MAFFT_BIN" ]; then
    echo "ERROR: Could not find executable mafft binary."
    exit 1
fi

echo "Using MAFFT at: $MAFFT_BIN"

# 4. Log software versions cleanly
grep -q "Python" results/software_versions.txt || python3 --version >> results/software_versions.txt
grep -q "MAFFT" results/software_versions.txt || (echo -n "MAFFT " && "$MAFFT_BIN" --version 2>&1) >> results/software_versions.txt

# 5. Run multiple sequence alignment
"$MAFFT_BIN" --auto --adjustdirection results/bw_combined.fa > results/bw_aligned.fa
echo "Alignment complete -> results/bw_aligned.fa"
