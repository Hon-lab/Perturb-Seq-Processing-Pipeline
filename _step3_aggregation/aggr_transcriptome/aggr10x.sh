#!/bin/bash

#SBATCH --job-name=AGGR_lib_10x_All
#SBATCH --partition=256GB,256GBv1
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --time=30-00:00:00
#SBATCH --output=job_log.%j.out
#SBATCH --error=job_log.%j.err
#SBATCH --mail-user=user@website.com
#SBATCH --mail-type=end

# Requires Cell Ranger >= 7.0.1 (any version at or above this is fine).
module load cellranger/VERSION   # set VERSION to any Cell Ranger release >= 7.0.1 installed on your cluster, e.g. 7.0.1 or 8.0.1

### id is what you want the final aggregated library to be called, csv is the information for the mapped transcriptome locations
cellranger aggr\
           --id=experiment_name_no_normalization_all\
	   --csv=aggr_libraries.csv\
	   --normalize=none
