#!/bin/bash

### If there are different source fastq locations for different batches/lanes of libraries, this is the
### script to use. It will create all the folders and subfolders in the range, then copy the template
### scripts from the demux_scripts folder into the relevant per-library directories to run.
###
### Uncomment/comment the lines below depending on which steps you need generated for a given batch.
### LWxxx in the template files is replaced in-place with the real library name via sed.

for i in {001..014}; do
    echo $i
    mkdir LW${i}

    mkdir LW${i}/_step1_process_transcriptome/
    cp demux_scripts/map10x_LWxxx.sh LW${i}/_step1_process_transcriptome/map10x_LW${i}.sh
    cp demux_scripts/lib_info_LWxxx.csv LW${i}/_step1_process_transcriptome/lib_info_LW${i}.csv

    mkdir LW${i}/_step2_demux/
    cp demux_scripts/__stable_pipeline_v01.sh LW${i}/_step2_demux/
    cp demux_scripts/__stable_pipeline_v01_demux.sh LW${i}/_step2_demux/
    cp demux_scripts/_processs_hto.sh LW${i}/_step2_demux/
    cp demux_scripts/_processs_sgrna.sh LW${i}/_step2_demux/
    cp demux_scripts/_processs_singlets.sh LW${i}/_step2_demux/
    cp demux_scripts/_util_updated.py LW${i}/_step2_demux/
    cp demux_scripts/_Call_HTO.py LW${i}/_step2_demux/
    cp demux_scripts/_Call_sgRNA.py LW${i}/_step2_demux/
    cp demux_scripts/_Singlet_sgRNA.py LW${i}/_step2_demux/

    sed -i "s/LWxxx/LW${i}/g" LW${i}/_step1_process_transcriptome/map10x_LW${i}.sh
    sed -i "s/LWxxx/LW${i}/g" LW${i}/_step1_process_transcriptome/lib_info_LW${i}.csv

    sed -i "s/LWxxx/LW${i}/g" LW${i}/_step2_demux/__stable_pipeline_v01.sh
    sed -i "s/LWxxx/LW${i}/g" LW${i}/_step2_demux/__stable_pipeline_v01_demux.sh
done
