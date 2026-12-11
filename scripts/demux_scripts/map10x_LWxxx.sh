#!/bin/bash

#SBATCH --job-name=map_10x_LWxxx
#SBATCH --partition=256GB,384GB,512GB
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --time=30-00:00:00
#SBATCH --output=job_log.%j.out
#SBATCH --error=job_log.%j.err
#SBATCH --mail-user=user@website.com
#SBATCH --mail-type=ALL

# Requires Cell Ranger >= 7.0.1 (any version at or above this is fine). Load
# whichever modern Cell Ranger module is available on your cluster.
module load cellranger/VERSION   # set VERSION to any Cell Ranger release >= 7.0.1 installed on your cluster, e.g. 7.0.1 or 8.0.1

# The genome reference build to be mapped on
GENOME_REFERENCE_DIR=/path/to/reference/CELLRANGER_hg38/refdata-gex-GRCh38-2020-A

echo $SLURM_CPUS_ON_NODE
export PATH=$PATH:$CELLRANGER

RESULTS_DIR=$PWD


### id is the name of the 10x library (must match name in csv file to keep track of data)
### libraries is the location of the csv file with information on library, modify if not stored in the directory the file is run in
### expect-cells is not necessary but can help 10x call cells, since Cell Ranger tends to overcall cells naturally
### create-bam=false is supported on Cell Ranger >= 7.0.1 and skips BAM generation to save disk space/runtime when the BAM is not needed downstream

cellranger count \
    --id='LWxxx_10x' \
    --create-bam=false \
    --libraries=lib_info_LWxxx.csv\
    --expect-cells=90000\
    --transcriptome=$GENOME_REFERENCE_DIR
