# RNA-seq analysis for Manabe, Osumi et al., 2025
## Overview
Primary gene level-RNA-seq data analysis was performed at NIG (National Institute of Genetics) supercomputer system using Rhelixa RNA-seq analysis pipeline as following steps:  

### Gene-level
```
[Versions]
 - FastQC v0.11.7
 - Trimmomatic v0.38
 - HISAT2 v2.1.0
 - Samtool v1.9
 - RSeQC (infer_experiment.py) v3.0.1
 - featureCounts v1.6.3
 
[Phase.1] Quality check of the sequence data by FastQC  
fastqc --nogroup -o 20220117_Test/fastqc/ RNASeq_Project/2020114_Trial_fastq/CBDEMANXX_PR0721_01A02_H1_L001_R1.fastq.gz  
fastqc --nogroup -o 20220117_Test/fastqc/ RNASeq_Project/2020114_Trial_fastq/CBDEMANXX_PR0721_01A02_H1_L001_R2.fastq.gz  

[Phase.2] Trimming of the sequence data by Trimmomatic  
java -Xmx3544m -jar /usr/local/bioinfo_tools/src/Trimmomatic-0.38/trimmomatic-0.38.jar PE -threads 4 RNASeq_Project/2020114_Trial_fastq/CBDEMANXX_PR0721_01A02_H1_L001_R1.fastq.gz RNASeq_Project/2020114_Trial_fastq/CBDEMANXX_PR0721_01A02_H1_L001_R2.fastq.gz 20220117_Test/trimmomatic/20220117_Test_R1_paired.fastq 20220117_Test/trimmomatic/20220117_Test_R1_unpaired.fastq 20220117_Test/trimmomatic/20220117_Test_R2_paired.fastq 20220117_Test/trimmomatic/20220117_Test_R2_unpaired.fastq ILLUMINACLIP:/lustre7/singularity/images/gene_expression_analysis/refs/adapters/paired_end.fa:2:30:10 LEADING:20 TRAILING:20 SLIDINGWINDOW:4:15 MINLEN:36  

[Phase.3] Fetching strand information by RSeQC (infer_experiment.py)
infer_experiment.py -r /lustre7/singularity/images/gene_expression_analysis/refs/mm10/refGene_mm10.bed -i 20220117_Test/hisat2/20220117_Test.sort.bam

[Phase.4] Mapping of the sequence data by HISAT2  
hisat2 --rna-strandness RF --dta -p 4 -x /lustre7/singularity/images/gene_expression_analysis/refs/mm10/mm10 -1 20220117_Test/trimmomatic/20220117_Test_R1_paired.fastq -2 20220117_Test/trimmomatic/20220117_Test_R2_paired.fastq -S 20220117_Test/hisat2/20220117_Test.sam  

[Phase.5] bam file preparation by SAMtools  
samtools view -bS 20220117_Test/hisat2/20220117_Test.sam > 20220117_Test/hisat2/20220117_Test.bam  
samtools sort 20220117_Test/hisat2/20220117_Test.bam > 20220117_Test/hisat2/20220117_Test.sort.bam  
samtools index 20220117_Test/hisat2/20220117_Test.sort.bam  

[Phase.6] calculation of count values by featureCounts  
featureCounts -p -s 2 -T 4 -F GTF -t exon -g gene_id -a /lustre7/singularity/images/gene_expression_analysis/refs/mm10/Mus_musculus.GRCm38.87.processed.gtf -o 20220117_Test/featureCounts/20220117_Test_count.txt 20220117_Test/hisat2/20220117_Test.sort.bam  

Please see NIG super computer sysytem "Rhelixa RNAseq pipline" for detail:  
https://sc.ddbj.nig.ac.jp/advanced_guides/Rhelixa_RNAseq/  
```

### Transcript level
Transcript (isoform) level-RNA-seq analysis was performed by ourselves using salmon software.  

The transcript-level workflow starts with paired-end read filtering by `fastp`. The filtered FASTQ files are used directly by Salmon for isoform-level quantification, while HISAT2 and SAMtools are run as a separate alignment-preparation branch from the same filtered reads.

```mermaid
flowchart TD
    fastp["<b>transcript_level_fastp.sh</b><br/>filter paired-end reads with fastp"]

    fastp --> salmon["<b>transcript_level_salmon.sh</b><br/>quantify isoform-level expression with Salmon"]

    salmon --> manual["Manually integrate salmon outputs"]

    manual --> edgeR["<b>transcript_level_edgeR.r</b><br/>differential expression analysis at transcript level"]
    
    classDef script fill:#eef6ff,stroke:#2f6fed,stroke-width:2px,color:#000000;
    class fastp,salmon,edgeR script;
```

## Data availability
Raw read data for RNA-seq analysis in the paper is available at DDBJ under accession number PRJDB37737  

## Scripts description
### Gene-level analyses
- `gene_level_edgeR.r`: Performs gene-level differential expression analysis with `edgeR`, including TMM normalization, CPM/logCPM export, sex comparisons, and Pax6 genotype comparisons.
- `gene_level_iloo.r`: Runs iterative leave-one-out (`iLOO`) outlier detection on a gene count matrix and exports genes with detected outlier samples.
- `George_PlosOne_2015_formatted.r`: Defines the `iLOO` function used by `gene_level_iloo.r` to identify count outliers with negative binomial or Poisson models.
- `gene_level_PCA.py`: Performs PCA on selected gene-level expression data and saves PCA plots and coordinate tables.
- `gene_level_UMAP.py`: Performs UMAP dimensionality reduction on all-gene CPM data and saves the resulting UMAP plot.
- `gene_level_hie_clustering.py`: Selects genes by DEG thresholds and generates hierarchical clustering heatmaps from CPM values.

### Isoform-level analyses by salmon
- `transcript_level_fastp.sh`: Filters paired-end RNA-seq FASTQ files with `fastp` and writes filtered reads plus HTML/JSON quality reports.
- `transcript_level_salmon.sh`: Quantifies transcript/isoform-level expression for each sample with `salmon quant` using filtered paired-end reads.
- `transcript_level_edgeR.r`: Performs transcript-level differential expression analysis on the merged Salmon quantification matrix using `edgeR` GLM models.

## Usage
> [!WARNING]
> Please replace local paths in scripts with paths to your local data and reference files.

Please execute `conda create -f environemt.yml` and run each script

### Requirement (see our manuscripts for the version information)
- Bash/POSIX shell and standard Unix command-line utilities
- Conda
- Rhelixa RNA-seq analysis pipeline on NIG (National Institute of Genetics) supercomputer system (please see　https://sc.ddbj.nig.ac.jp/advanced_guides/Rhelixa_RNAseq/ for version and detailed information)
    - FastQC
    - Java and Trimmomatic
    - RSeQC (`infer_experiment.py`)
    - HISAT2
    - SAMtools
    - featureCounts
- fastp (v1.10.3)
- Salmon (v1.10.3)
- R (v4.3.3)
    - edgeR (v4.0.16)
- Python (v3.9.18)
