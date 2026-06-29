# manabe-osumi-pax6-sex-biased
## About
- This repository shares the scripts used in Manabe, Osumi et al., 2026.
- This project contains two omics data: bulk RNA-seq and CUT&Tag.
- Bulk RNA-seq data are derived from both sexes of WT, Pax6 mutant heterozygote (Sey/+) and homozygote (Sey/Sey) embryonic telencephalon at E14.5.
- CUT&Tag data are derived from both sexes of WT, Pax6 mutant heterozygote (Sey/+) and homozygote (Sey/Sey) embryonic dorsal cortex at E14.5.

Please see each directory to check the scripts used for the analyses

## Citation
If you use the code or data in this repository, please cite:  
Manabe, S., Ochi, S., Kikkawa, T., Naher, S., Germeraad, J., Saeki, M., Yamada, K., Kosako, H., Kishi, Y., Sawasaki, T., & Osumi, N. (2025). “Sex-biased transcriptome in embryonic mouse cortices under Pax6 haploinsufficiency highlights Pbdc1 as a candidate regulator.”
bioRxiv.  
https://doi.org/10.1101/2025.10.19.683266


## Data availability
- Raw read data for RNA-seq analysis in the paper is available at DDBJ under accession number PRJDB37737
- Raw read data for CUT&Tag analysis in the paper is available at DDBJ under accession number PRJDB37690

## Usage
> [!WARNING]
> Please replace local paths in scripts with paths to your local data and reference files.

## Environment and reproducibility
The scripts in this repository were written for command-line execution with shell scripts, R scripts, and Python scripts. The exact versions used in the original analyses should be recorded when rerunning the workflow. The NIG/Rhelixa RNA-seq pipeline described in `RNA_seq/README.md` was run externally and is not included in the software list below.

### Computing environment
- Unix-like environment such as Linux, macOS, or an HPC cluster.
- Shell: `bash` or compatible shell for `.sh` scripts.
- Package management: conda/mamba, Homebrew, or an HPC module system can be used, depending on the computing environment.
- R is required for differential expression and coverage analyses.
- Python 3 is required for gene-level PCA, UMAP, and hierarchical clustering scripts.
- Perl is required to run `diffReps`.

### Required software
#### RNA-seq scripts
The RNA-seq scripts in `RNA_seq/scripts_transcript_level` and `RNA_seq/scripts_gene_level` require:

- CLI tools:
  - `fastp (v1.10.3)`
  - `salmon (v1.10.3)`
- R (v4.3.3) packages:
  - `edgeR (v4.0.16)`
- Python (v3.9.18) packages:
  - `numpy`
  - `pandas`
  - `matplotlib`
  - `seaborn`
  - `scikit-learn`
  - `scipy`
  - `umap-learn`
  - `openpyxl` or another pandas-compatible Excel reader for `.xlsx` inputs

#### CUT&Tag scripts
The CUT&Tag scripts in `CUT_and_Tag/scripts` require:

- CLI tools:
  - `FastQC (v0.11.8)`
  - `cutadapt (v2.6)`
  - `Bowtie2 (v2.3.5.1)`
  - `SAMtools (v1.9)`
  - `BEDTools (v2.29.0)`
  - `deepTools` (`bamCoverage (v3.3.1)`)
  - `Fseq (v1.84)`
  - `BAMscale (v1.0)`
  - `diffReps (v1.55.4)`
  - standard Unix utilities such as `gzip`/`gunzip`, `grep`, `awk`, `cat`, `mv`, and `mkdir`
- R packages:
  - `TCC (v1.38.0)`
  - `edgeR (v3.40.2)`

### Input data
- RNA-seq raw paired-end FASTQ files are required for transcript-level filtering and Salmon quantification.
- RNA-seq gene-level scripts require gene count or expression tables, such as count matrices, CPM tables, or Excel files specified in each script.
- Transcript-level edgeR analysis requires a merged Salmon quantification matrix, such as `FILNAME.txt` or `salmon_quant_emb.txt` as used in the scripts.
- CUT&Tag raw paired-end FASTQ files are required for read renaming, adapter trimming, alignment, and downstream analyses.
- CUT&Tag downstream R analysis requires BAMscale promoter coverage tables, including raw and FPKM-normalized coverage files.

### Reference files
#### RNA-seq
- Salmon transcriptome index, referred to as `salmon_index_default` in `transcript_level_salmon.sh`.
- The transcriptome FASTA and annotation files used to build the Salmon index should be documented when rerunning the analysis.

#### CUT&Tag
- Mouse genome reference: `mm10`.
- Bowtie2 genome index for mm10, used by `pairedBowtie2_mm10_unique.sh`.
- ENCODE mm10 blacklist BED file, used by `dedup_rmblack_bigwig.sh`.
- Promoter BED reference for BAMscale, corresponding to TSS -1 kb to +0.5 kb regions, used by `BAMscale_promoter_m1p05.sh`.
- mm10 chromosome length table for `diffReps`, used by `diffreps_notNorm_260130.sh`.
- Gene list file such as `common_gene_list.txt`, used by the CUT&Tag promoter-level edgeR analysis.

