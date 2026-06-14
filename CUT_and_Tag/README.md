# CUT&Tag analysis for Manabe, Osumi et al., 2025
## Overview

The CUT&Tag analysis proceeds from raw paired-end FASTQ files through adapter trimming, mm10 alignment, unique-read filtering, duplicate and blacklist removal, and then branches into QC summaries, peak analysis, BigWig generation, promoter coverage quantification, and differential analysis.

```mermaid
%%{init: {"themeVariables": {"fontSize": "32px"}}}%%
flowchart TD
    raw["Raw paired-end FASTQ.gz sequencing files"]

    subgraph prep [Preprocessing and alignment]
        raw --> rename_fastqc["<b>rename_fastqc.sh</b><br/>FASTQ files are renamed to sample names<br/>FastQC is run on raw reads"]
        rename_fastqc --> raw_qc["Renamed FASTQ.gz<br/>fastqc_html/ and fastqc_zip/"]
        raw_qc --> cutadapt["<b>Nextera_cutadapt_paired_fastqc.sh</b><br/>trim Nextera adapters with cutadapt<br/>discard reads shorter than 20 bp<br/>FastQC is run on trimmed reads"]
        cutadapt --> trimmed["*_R1_cutadapt.fastq<br/>*_R2_cutadapt.fastq<br/>cutadapt_fastqc_html/ and cutadapt_fastqc_zip/"]
        trimmed --> bowtie2["<b>pairedBowtie2_mm10_unique.sh</b><br/>align paired reads to mm10 with bowtie2<br/>summarize mapping statistics<br/>remove alignments with XS: tag"]
        bowtie2 --> unique_sam["*_cutadapt_unique.sam<br/>stats_txt/"]
        unique_sam --> clean_bam_step["<b>dedup_rmblack_bigwig.sh</b><br/>SAM to sorted BAM<br/>remove duplicates<br/>remove ENCODE blacklist regions<br/>index BAM<br/>make CPM-normalized BigWig"]
        clean_bam_step --> qc_bam["*_cutadapt_unique_sorted.bam<br/>*_cutadapt_unique_sorted_dedup.bam"]
        clean_bam_step --> clean_bam["*_cutadapt_unique_sorted_dedup_rmblack.bam(.bai)"]
        clean_bam_step --> sample_bigwig["Per-sample CPM BigWig<br/>bigwig/*.bw"]
    end

    subgraph qc [Read count summaries]
        qc_bam --> readcounts["<b>bamreadcounts.sh</b><br/>count mapped reads after deduplication<br/>extract pre-dedup unique mapping counts"]
        readcounts --> count_outputs["exp206_after_dedup_readcounts.txt<br/>exp206_before_dedup_stats.txt<br/>summary folders"]
    end

    subgraph downstream [Downstream analyses from cleaned BAM]
        clean_bam --> rename_bam["<b>rename_bam_bai.sh</b><br/>rename BAM/BAI files to corrected sample names"]
        rename_bam --> corrected_bam["Corrected cleaned BAM/BAI files"]

        corrected_bam --> bed_fseq["<b>bamtobed_fseq_t5_10.sh</b><br/>convert H3K4me3 BAM to BED<br/>run fseq with thresholds 5 to 10"]
        bed_fseq --> h3k4_bed["H3K4me3 rmblack BED files"]
        bed_fseq --> fseq_peaks["Fseq peak BED files<br/>*_fseq_t5 to *_fseq_t10"]
        h3k4_bed --> diffreps["<b>diffreps_notNorm_260130.sh</b><br/>compare Sey_F vs Sey_M H3K4me3 peaks<br/>diffReps without additional normalization"]
        fseq_peaks --> diffreps
        diffreps --> diffreps_out["exp206_diffreps_read_notNorm.txt"]

        corrected_bam --> merge_bigwig["<b>bam_merge_bigwig.sh</b><br/>merge H3K4me3 biological replicates by condition<br/>index merged BAM<br/>make CPM-normalized BigWig"]
        merge_bigwig --> merged_bigwig["Merged H3K4me3 BAM files<br/>merged_bigwig/*.bw"]

        corrected_bam --> bamscale["<b>BAMscale_promoter_m1p05.sh</b><br/>calculate promoter coverage<br/>reference: TSS -1 kb to +0.5 kb<br/>H3K27ac, H3K27me3, H3K4me3"]
        bamscale --> promoter_cov["BAMscale promoter coverage tables<br/>raw and FPKM-normalized coverages"]
        promoter_cov --> edger["<b>exp206_Sey_K4me3_promoter_m1p05_EdgeR.r</b><br/>filter to common genes<br/>TCC/edgeR differential analysis"]
        edger --> edger_out["K4me3 promoter differential outputs<br/>all six groups<br/>female groups<br/>Sey_F vs Sey_M<br/>plot and common-gene FPKM table"]
    end

    classDef script fill:#eef6ff,stroke:#2f6fed,stroke-width:2px,color:#000000;
    class rename_fastqc,cutadapt,bowtie2,clean_bam_step,readcounts,rename_bam,bed_fseq,diffreps,merge_bigwig,bamscale,edger script;
```


## Data availability
Raw read data for CUT&Tag analysis in the paper is available at DDBJ under accession number XXXXXX.  
（この文は後で削除）それぞれのスクリプトを順に実行することで解析が進行するように並べています。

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

## Usage
> [!WARNING]
> Please replace local paths in scripts with paths to your local data and reference files.

### Requirement (see our manuscripts for the version information)
- Bash/POSIX shell and standard Unix command-line utilities (`mv`, `mkdir`, `cat`, `grep`, `awk`, `gunzip`)
- FastQC
- cutadapt
- Bowtie2
- SAMtools
- BEDTools
- deepTools (`bamCoverage`)
- Fseq
- Perl and diffReps
- BAMscale
- R with the `TCC` package and its `edgeR` backend


