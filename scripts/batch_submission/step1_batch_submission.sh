#!/bin/bash

### Submits the Step 1 (transcriptome mapping) SLURM job for a range of libraries.
### Update the library ID range to match the libraries you have created with
### scripts/_make_folders_and_files.sh.

for i in {001..014}; do
    cd LW${i}/_step1_process_transcriptome/
    pwd
    sbatch map10x_LW${i}.sh
    cd ../..
    pwd
done
