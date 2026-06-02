# RNA-seq analysis for Manabe, Osumi et al., 2025
## Overview
Primary gene level-RNA-seq data analysis was performed at NIG (National Institute of Genetics) supercomputer system using Rhelixa RNA-seq analysis pipeline as following steps:  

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

Isoform level-RNA-seq analysis was performed by ourselves using salmon software.  

The transcript-level workflow starts with paired-end read filtering by `fastp`. The filtered FASTQ files are used directly by Salmon for isoform-level quantification, while HISAT2 and SAMtools are run as a separate alignment-preparation branch from the same filtered reads.

```mermaid
flowchart TD
    fastp["<b>transcript_level_fastp.sh</b><br/>filter paired-end reads with fastp"]

    fastp --> salmon["<b>transcript_level_salmon.sh</b><br/>quantify isoform-level expression with Salmon"]
    
    classDef script fill:#eef6ff,stroke:#2f6fed,stroke-width:2px,color:#000000;
    class fastp,salmon script;
```



## Data availability
Raw sequence data is available at DDBJ under accession number XXX  

## Scripts
### Isoform-level analysis by salmon
- 


## Script descriptions
