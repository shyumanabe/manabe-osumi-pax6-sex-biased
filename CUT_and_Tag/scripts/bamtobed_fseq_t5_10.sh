#!/bin/sh
#$ -S /bin/bash

for name in 5804_2_Sey_F_1_H3K4me3 5807_2_Sey_F_2_H3K4me3 5807_20_Sey_F_3_H3K4me3 5804_4_SeySey_M_1_H3K4me3 5807_4_SeySey_M_2_H3K4me3 5807_22_SeySey_M_3_H3K4me3 5804_6_SeySey_F_1_H3K4me3 5807_6_SeySey_F_2_H3K4me3 5807_24_SeySey_F_3_H3K4me3 5804_1_WT_M_1_H3K4me3 5807_1_WT_M_2_H3K4me3 5807_19_WT_M_3_H3K4me3 5804_3_WT_F_1_H3K4me3 5807_3_WT_F_2_H3K4me3 5807_21_WT_F_3_H3K4me3 5804_5_Sey_M_1_H3K4me3 5807_5_Sey_M_2_H3K4me3 5807_23_Sey_M_3_H3K4me3
do

module load bedtools2 # Add bedtools to the path. You do not have to do this if bedtools is already in your path.
bedtools bamtobed -i ${name}_cutadapt_unique_sorted_dedup_rmblack.bam > ${name}_cutadapt_unique_sorted_dedup_rmblack.bed

done

for thre in 5 6 7 8 9 10
do
	        for name in 5804_2_Sey_F_1_H3K4me3 5807_2_Sey_F_2_H3K4me3 5807_20_Sey_F_3_H3K4me3 5804_4_SeySey_M_1_H3K4me3 5807_4_SeySey_M_2_H3K4me3 5807_22_SeySey_M_3_H3K4me3 5804_6_SeySey_F_1_H3K4me3 5807_6_SeySey_F_2_H3K4me3 5807_24_SeySey_F_3_H3K4me3 5804_1_WT_M_1_H3K4me3 5807_1_WT_M_2_H3K4me3 5807_19_WT_M_3_H3K4me3 5804_3_WT_F_1_H3K4me3 5807_3_WT_F_2_H3K4me3 5807_21_WT_F_3_H3K4me3 5804_5_Sey_M_1_H3K4me3 5807_5_Sey_M_2_H3K4me3 5807_23_Sey_M_3_H3K4me3
		do

		mkdir ${name}_fseq_t${thre}
		module load fseq # Add fseq to the path. You do not have to do this if fseq is already in your path.
		fseq -of bed -t ${thre} -o ${name}_fseq_t${thre} ${name}_cutadapt_unique_sorted_dedup_rmblack.bed
# -of,output format  -t,threshold  -o,output dir  最後に入力ファイル名
		cd ${name}_fseq_t${thre}
		cat chr*> ${name}_fseq_t${thre}.bed
		cd ..
	done
																	done
