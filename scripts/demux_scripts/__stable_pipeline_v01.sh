#!/bin/tcsh

#SBATCH --job-name=LWxxx_S1_apptainer_processing                  # job name
#SBATCH --partition=256GB,512GB,384GB                  # select partion from 128GB, 256GB, 384GB, GPU and super
#SBATCH --nodes=1                                         # number of nodes requested by user
#SBATCH --time=01-00:00:00                                # run time, format: D-H:M:S (max wallclock time)
#SBATCH --output=serialJob.%j.out_LWxxx_full                         # standard output file name
#SBATCH --error=serialJob.%j.time_LWxxx_full                         # standard error output file name
#SBATCH --mail-user=user@website.com           # specify an email address
#SBATCH --mail-type=end                                   # send email when job status change (start, end, abortion and etc.)

# setenv PATH /path/to/.conda/envs/fba/bin:$PATH


### Each data dir points to the location of a separate sequencing run. Both are combined before mapping.
### The sgRNA/HTO reference files are the annotation files with sgRNA/HTO sequences.

set sgRNA_ref=/path/to/reference/sgrna_mapping_ref.csv

set hto_ref=/path/to/reference/hto_ref.tsv

### the directories for each sequencing run (add/remove DATA_DIR_* pairs if you have more or fewer runs to combine)
set DATA_DIR_sgrna=/path/to/sequencing_run_1/sgRNA/
set DATA_DIR_sgrna_2=/path/to/sequencing_run_2/sgRNA/

set DATA_DIR_hto=/path/to/sequencing_run_1/HTO/
set DATA_DIR_hto_2=/path/to/sequencing_run_2/HTO/


module load apptainer

set library_name=`pwd | perl -ne '@a = split(/\//, $_); pop(@a); print(pop(@a));'`
echo $library_name

set container_image=/path/to/container_images/fba/fba_v0.sif
echo $container_image

### combine the libraries for the different features (i.e sgRNA libraries and HTO Libraries)


## Get the fastq files

# echo "catting sgRNA QC fastqs"
# zcat $DATA_DIR_sgrna/$library_name\B_S*_L00*_R1_001.fastq.gz | head -1000000 | gzip > $library_name\_sgrna_R1.fastq.gz
# zcat $DATA_DIR_sgrna/$library_name\B_S*_L00*_R2_001.fastq.gz | head -1000000 | gzip > $library_name\_sgrna_R2.fastq.gz
#
# echo "catting HTO QC fastqs"
# zcat $DATA_DIR_hto/$library_name\C_S*_L00*_R1_001.fastq.gz | head -1000000 | gzip > $library_name\_hto_R1.fastq.gz
# zcat $DATA_DIR_hto/$library_name\C_S*_L00*_R2_001.fastq.gz | head -1000000 | gzip > $library_name\_hto_R2.fastq.gz

echo "catting sgRNA fastqs"
cat $DATA_DIR_sgrna/$library_name\B_S*_L00*_R1_001.fastq.gz $DATA_DIR_sgrna_2/$library_name\B-2_S*_L00*_R1_001.fastq.gz > $library_name\_sgrna_R1.fastq.gz
cat $DATA_DIR_sgrna/$library_name\B_S*_L00*_R2_001.fastq.gz $DATA_DIR_sgrna_2/$library_name\B-2_S*_L00*_R2_001.fastq.gz > $library_name\_sgrna_R2.fastq.gz

echo "catting HTO fastqs"
cat $DATA_DIR_hto/$library_name\C_S*_L00*_R1_001.fastq.gz $DATA_DIR_hto_2/$library_name\C_S*_L00*_R1_001.fastq.gz > $library_name\_hto_R1.fastq.gz
cat $DATA_DIR_hto/$library_name\C_S*_L00*_R2_001.fastq.gz $DATA_DIR_hto_2/$library_name\C_S*_L00*_R2_001.fastq.gz > $library_name\_hto_R2.fastq.gz


## Get the cell barcode ID's

zcat /path/to/project_dir/$library_name\/_step1_process_transcriptome/$library_name\_10x/outs/filtered_feature_bc_matrix/barcodes.tsv.gz > $library_name\.barcodes.tsv \


## Feature extraction

echo "beginning sgRNA extract"
apptainer exec $container_image \
fba extract \
	-1 $library_name\_sgrna_R1.fastq.gz \
	-2 $library_name\_sgrna_R2.fastq.gz \
	-w $library_name\.barcodes.tsv \
	-f $sgRNA_ref \
	-o $library_name\_sgrna_feature_barcoding_output.tsv.gz \
	-r1_c 0,16 \
	-r2_c 63,82

echo "beginning HTO extract"
apptainer exec $container_image \
fba extract \
	-1 $library_name\_hto_R1.fastq.gz \
	-2 $library_name\_hto_R2.fastq.gz \
	-w $library_name\.barcodes.tsv \
	-f $hto_ref \
	-o $library_name\_hto_feature_barcoding_output.tsv.gz \
	-r1_c 0,16 \
	-r2_c 10,25

echo "beginning sgRNA count"
apptainer exec $container_image \
fba count \
	-i $library_name\_sgrna_feature_barcoding_output.tsv.gz \
	-o $library_name\_sgrna_matrix_featurecount.csv.gz \
	-us 16 \
	-ul 12 \
	-um 2 \
	-ud percentile

echo "beginning HTO count"
apptainer exec $container_image \
fba count \
	-i $library_name\_hto_feature_barcoding_output.tsv.gz \
	-o $library_name\_hto_matrix_featurecount.csv.gz \
	-us 16 \
	-ul 12 \
	-um 1 \
	-ud percentile

echo "beginning HTO demux"
apptainer exec $container_image \
fba demultiplex \
	-dm 5-2019\
	-i $library_name\_hto_matrix_featurecount.csv.gz\
	--output_directory hto_demultiplexed_$library_name\
	-nc 20\

echo "removing fastqs"
rm *fastq.gz

echo "\n this is the end for now"
