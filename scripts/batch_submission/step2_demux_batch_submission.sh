#!/bin/bash

### Submits the Step 2 demux/singlet-calling SLURM job (__stable_pipeline_v01_demux.sh)
### for a range of libraries. Run this after the step2_batch_submission.sh jobs
### (feature extraction/count) have completed for each library.

for i in {001..014}; do
    echo $i
    cd LW${i}/_step2_demux/
    pwd
    sbatch __stable_pipeline_v01_demux.sh
    cd ../..
    pwd
done
