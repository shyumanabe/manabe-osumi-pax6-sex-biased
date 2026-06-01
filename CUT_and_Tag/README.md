# CUT&Tag analysis for Manabe, Osumi et al., 2025
## Data availability
Raw read data for CUT&Tag analysis in the paper is available at DDBJ under accession number XXXXXX.

## Scripts
- rename_fastqc.sh
- Nextera_cutadapt_paired_fastqc.sh
- pairedBowtie2_mm10_unique.sh
- dedup_rmblack_bigwig.sh
- bamreadcounts.sh
- bamtobed_fseq_t5_10.sh
- bam_merge_bigwig.sh
- BAMscale_promoter_m1p05.sh
- diffreps_notNorm_260130.sh
- exp206_Sey_K4me3_promoter_m1p05_EdgeR.r
- rename_bam_bai.sh



## Script descriptions
- `rename_fastqc.sh`: Rename raw FASTQ files from sequencing lane/sample IDs to meaningful sample names including condition, sex, replicate, and antibody.
- `Nextera_cutadapt_paired_fastqc.sh`: Run `cutadapt` to trim Nextera adapters from paired-end FASTQ files, discard reads shorter than 20 bp, and run `fastqc` on trimmed reads.
- `pairedBowtie2_mm10_unique.sh`: Align trimmed paired-end reads to mm10 using `bowtie2`, record alignment statistics, and extract uniquely mapped reads by removing alignments with the `XS:` tag.
- `dedup_rmblack_bigwig.sh`: Convert SAM to sorted BAM, remove duplicate reads, remove ENCODE blacklist regions, index the cleaned BAM, and generate CPM-normalized BIGWIG coverage tracks.
- `bamreadcounts.sh`: Generate mapped read counts after deduplication and extract pre-deduplication mapping statistics from `samtools flagstat`, then organize outputs into summary text files.
- `bamtobed_fseq_t5_10.sh`: Convert cleaned BAM files to BED format and run `fseq` for threshold values from 5 to 10 to identify enriched regions, saving results in separate directories.
- `bam_merge_bigwig.sh`: Merge biological replicate BAM files for each condition with `samtools merge`, index merged BAMs, and create CPM-normalized BIGWIG tracks from the merged data.
- `BAMscale_promoter_m1p05.sh`: Compute promoter coverage with `BAMscale cov` using a promoter BED reference (`-1,+0.5` around TSS) for H3K27ac, H3K27me3, and H3K4me3 sample sets.
- `diffreps_notNorm_260130.sh`: Run `diffReps` for differential peak analysis on H3K4me3 BED files, comparing `Sey_F` vs `Sey_M` without additional normalization.
- `exp206_Sey_K4me3_promoter_m1p05_EdgeR.r`: Perform differential analysis on K4me3 promoter coverage using `TCC`/`edgeR`, including six-group comparisons, female-group comparisons, and `Sey_F` vs `Sey_M` contrasts, and output results and a volcano-like plot.
- `rename_bam_bai.sh`: Rename BAM and BAI files to standardized sample names; includes sample-specific file renaming for alignment and downstream data organization.
