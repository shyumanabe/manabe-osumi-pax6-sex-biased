#!/bin/sh
#$ -S /bin/bash

for name in 5804_14_WT_F_1_H3K27ac 5807_14_WT_F_2_H3K27ac 5807_32_WT_F_3_H3K27ac 5804_16_Sey_F_1_H3K27ac 5807_16_Sey_F_2_H3K27ac 5807_34_Sey_F_3_H3K27ac 5804_18_SeySey_F_1_H3K27ac 5807_18_SeySey_F_2_H3K27ac 5807_36_SeySey_F_3_H3K27ac 5804_13_WT_M_1_H3K27ac 5807_13_WT_M_2_H3K27ac 5807_31_WT_M_3_H3K27ac 5804_15_Sey_M_1_H3K27ac 5807_15_Sey_M_2_H3K27ac 5807_33_Sey_M_3_H3K27ac 5804_17_SeySey_M_1_H3K27ac 5807_17_SeySey_M_2_H3K27ac 5807_35_SeySey_M_3_H3K27ac 5804_8_WT_F_1_H3K27me3 5807_8_WT_F_2_H3K27me3 5807_26_WT_F_3_H3K27me3 5804_10_Sey_F_1_H3K27me3 5807_10_Sey_F_2_H3K27me3 5807_28_Sey_F_3_H3K27me3 5804_12_SeySey_F_1_H3K27me3 5807_12_SeySey_F_2_H3K27me3 5807_30_SeySey_F_3_H3K27me3 5804_7_WT_M_1_H3K27me3 5807_7_WT_M_2_H3K27me3 5807_25_WT_M_3_H3K27me3 5804_9_Sey_M_1_H3K27me3 5807_9_Sey_M_2_H3K27me3 5807_27_Sey_M_3_H3K27me3 5804_11_SeySey_M_1_H3K27me3 5807_11_SeySey_M_2_H3K27me3 5807_29_SeySey_M_3_H3K27me3 5804_2_WT_F_1_H3K4me3 5807_2_WT_F_1_H3K4me3 5807_20_WT_F_3_H3K4me3 5804_4_Sey_F_1_H3K4me3 5807_4_Sey_F_1_H3K4me3 5807_22_Sey_F_3_H3K4me3 5804_6_SeySey_F_1_H3K4me3 5807_6_SeySey_F_1_H3K4me3 5807_24_SeySey_F_3_H3K4me3 5804_1_WT_M_1_H3K4me3 5807_1_WT_M_1_H3K4me3 5807_19_WT_M_3_H3K4me3 5804_3_Sey_M_1_H3K4me3 5807_3_Sey_M_1_H3K4me3 5807_21_Sey_M_3_H3K4me3 5804_5_SeySey_M_1_H3K4me3 5807_5_SeySey_M_1_H3K4me3 5807_23_SeySey_M_3_H3K4me3
do

module load bowtie2 # Add bowtie2 to the path. You do not have to do this if bowtie2 is already in your path.
bowtie2 -p 8 -x /home/msaeki/index/Bowtie2Index_mm10_Sakai/genome -1 ${name}_R1_cutadapt.fastq -2 ${name}_R2_cutadapt.fastq -S ${name}_cutadapt.sam 2> ${name}_bowtie2_stats.txt

echo ${name} >> exp206_bowtie2_stats.txt
cat ${name}_bowtie2_stats.txt|awk 'NR==2{print $1,$2};NR==3{print $1,$2,$5};NR==4{print $1,$2,$5};NR==5{print $1,$2,$5}' >> exp206_bowtie2_stats.txt

cat ${name}_cutadapt.sam | grep -v "XS:" > ${name}_cutadapt_unique.sam

done

mkdir stats_txt
mv *.txt ./stats_txt
