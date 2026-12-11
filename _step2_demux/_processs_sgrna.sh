#!/bin/tcsh

#SBATCH --job-name=process_sgrna               # job name
#SBATCH --partition=128GB,256GB,384GB,512GB                  # select partion from 128GB, 256GB, 384GB, GPU and super
#SBATCH --nodes=1                                         # number of nodes requested by user
#SBATCH --time=60-00:00:00                                # run time, format: D-H:M:S (max wallclock time)
#SBATCH --output=serialJob.%j.out                         # standard output file name
#SBATCH --error=serialJob.%j.time                         # standard error output file name
#SBATCH --mail-user=user@website.com        # specify an email address
#SBATCH --mail-type=end                                   # send email when job status change (start, end, abortion and etc.)

setenv PATH ~/.conda/envs/Single-Cell/bin:$PATH

### set the directory for the sgRNA processing python file
set SGRNA_DEMUX=/path/to/repo/_step2_demux/_Call_sgRNA.py

### Definte the directories for any relevant sgRNA Marix Feature Count file
set lib1_csv = `ls *_sgrna_matrix_featurecount.csv.gz`
# set sgrna_ref= `ls ../../sgrna_mapping_ref.csv`
set sgrna_ref=/path/to/reference/sgrna_mapping_ref.csv



echo $lib1_csv

### call the sgrna demultiplexing file and define the input file
$SGRNA_DEMUX $lib1_csv $sgrna_ref
