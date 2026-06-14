#!/bin/sh
#$ -S /bin/bash

for name in 5804_14_WT_F_1_H3K27ac 5807_14_WT_F_2_H3K27ac 5807_32_WT_F_3_H3K27ac 5804_16_Sey_F_1_H3K27ac 5807_16_Sey_F_2_H3K27ac 5807_34_Sey_F_3_H3K27ac 5804_18_SeySey_F_1_H3K27ac 5807_18_SeySey_F_2_H3K27ac 5807_36_SeySey_F_3_H3K27ac 5804_13_WT_M_1_H3K27ac 5807_13_WT_M_2_H3K27ac 5807_31_WT_M_3_H3K27ac 5804_15_Sey_M_1_H3K27ac 5807_15_Sey_M_2_H3K27ac 5807_33_Sey_M_3_H3K27ac 5804_17_SeySey_M_1_H3K27ac 5807_17_SeySey_M_2_H3K27ac 5807_35_SeySey_M_3_H3K27ac 5804_8_WT_F_1_H3K27me3 5807_8_WT_F_2_H3K27me3 5807_26_WT_F_3_H3K27me3 5804_10_Sey_F_1_H3K27me3 5807_10_Sey_F_2_H3K27me3 5807_28_Sey_F_3_H3K27me3 5804_12_SeySey_F_1_H3K27me3 5807_12_SeySey_F_2_H3K27me3 5807_30_SeySey_F_3_H3K27me3 5804_7_WT_M_1_H3K27me3 5807_7_WT_M_2_H3K27me3 5807_25_WT_M_3_H3K27me3 5804_9_Sey_M_1_H3K27me3 5807_9_Sey_M_2_H3K27me3 5807_27_Sey_M_3_H3K27me3 5804_11_SeySey_M_1_H3K27me3 5807_11_SeySey_M_2_H3K27me3 5807_29_SeySey_M_3_H3K27me3 5804_2_WT_F_1_H3K4me3 5807_2_WT_F_1_H3K4me3 5807_20_WT_F_3_H3K4me3 5804_4_Sey_F_1_H3K4me3 5807_4_Sey_F_1_H3K4me3 5807_22_Sey_F_3_H3K4me3 5804_6_SeySey_F_1_H3K4me3 5807_6_SeySey_F_1_H3K4me3 5807_24_SeySey_F_3_H3K4me3 5804_1_WT_M_1_H3K4me3 5807_1_WT_M_1_H3K4me3 5807_19_WT_M_3_H3K4me3 5804_3_Sey_M_1_H3K4me3 5807_3_Sey_M_1_H3K4me3 5807_21_Sey_M_3_H3K4me3 5804_5_SeySey_M_1_H3K4me3 5807_5_SeySey_M_1_H3K4me3 5807_23_SeySey_M_3_H3K4me3
do

module load samtools # Add samtools to the path. You do not have to do this if samtools is already in your path.
samtools view -Sb ${name}_cutadapt_unique.sam | samtools sort > ${name}_cutadapt_unique_sorted.bam

module load samtools # Add samtools to the path. You do not have to do this if samtools is already in your path.
samtools rmdup -S ${name}_cutadapt_unique_sorted.bam ${name}_cutadapt_unique_sorted_dedup.bam

module load bedtools2 # Add bedtools to the path. You do not have to do this if bedtools is already in your path.
bedtools intersect -v -abam ${name}_cutadapt_unique_sorted_dedup.bam \
-b /home/msaeki/ref/annotation_Sakai/mm10.blacklist_from_ENCODE.bed \
> ${name}_cutadapt_unique_sorted_dedup_rmblack.bam

module load samtools # Add samtools to the path. You do not have to do this if samtools is already in your path.
samtools index ${name}_cutadapt_unique_sorted_dedup_rmblack.bam

module load deeptools # Add deeptools to the path. You do not have to do this if deeptools is already in your path.
bamCoverage --bam ${name}_cutadapt_unique_sorted_dedup_rmblack.bam -o ${name}_cutadapt_unique_sorted_dedup_rmblack_normCPM.bw -of bigwig --binSize=10 --minMappingQuality 10 --normalizeUsing CPM --extendReads 200


done

mkdir bigwig
mv *.bw ./bigwig
