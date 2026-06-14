#!/bin/sh
#$ -S /bin/bash

module load samtools # Add samtools to the path. You do not have to do this if samtools is already in your path.
samtools merge Sey_F_H3K4me3_merged.bam 5804_2_Sey_F_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_2_Sey_F_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_20_Sey_F_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam

samtools merge SeySey_M_H3K4me3_merged.bam 5804_4_SeySey_M_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_4_SeySey_M_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_22_SeySey_M_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam

samtools merge SeySey_F_H3K4me3_merged.bam 5804_6_SeySey_F_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_6_SeySey_F_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_24_SeySey_F_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam

samtools merge WT_M_H3K4me3_merged.bam 5804_1_WT_M_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_1_WT_M_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_19_WT_M_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam

samtools merge WT_F_H3K4me3_merged.bam 5804_3_WT_F_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_3_WT_F_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_21_WT_F_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam

samtools merge Sey_M_H3K4me3_merged.bam 5804_5_Sey_M_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_5_Sey_M_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam 5807_23_Sey_M_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bam


for name in WT_M WT_F Sey_M Sey_F SeySey_M SeySey_F
do

module load samtools # Add samtools to the path. You do not have to do this if samtools is already in your path.
samtools index ${name}_H3K4me3_merged.bam

module load deeptools # Add deeptools to the path. You do not have to do this if deeptools is already in your path.
bamCoverage --bam ${name}_H3K4me3_merged.bam -o ${name}_H3K4me3_merged_normCPM.bw -of bigwig --binSize=10 --minMappingQuality 10 --normalizeUsing CPM --extendReads 200


done

mkdir merged_bigwig
mv *.bw ./merged_bigwig
