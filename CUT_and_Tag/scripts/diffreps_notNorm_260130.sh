#!/bin/sh
#$ -S /bin/bash

perl /home/msaeki/.local/bin/diffReps-1.55.4/bin/diffReps.pl \
	     -tr 5804_2_Sey_F_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bed 5807_2_Sey_F_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bed 5807_20_Sey_F_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bed \
	     -co 5804_5_Sey_M_1_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bed 5807_5_Sey_M_2_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bed 5807_23_Sey_M_3_H3K4me3_cutadapt_unique_sorted_dedup_rmblack.bed \
	     -chrlen ~/ref/genometable_mm10.txt --report exp206_diffreps_read_notNorm.txt \
	          --mode peak -me nb --nsd sharp --frag 500 --pval 0.001
