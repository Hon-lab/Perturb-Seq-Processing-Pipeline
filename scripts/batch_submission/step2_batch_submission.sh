#!/bin/bash

### Submits the Step 2 feature-barcoding/extract/count/demux SLURM job
### (__stable_pipeline_v01.sh) for a range of libraries. Run this after
### Step 1 has completed for each library.

for i in {001..014}; do
    echo $i
    cd LW${i}/_step2_demux/
    pwd
    sbatch __stable_pipeline_v01.sh
    cd ../..
    pwd
done
