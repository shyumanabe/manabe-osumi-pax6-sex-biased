# Caution: name of the data file is hard coded in the script (COUNT_Data.txt), please change it if you want to run the script with your own data
# Caution: the input data should have one column for gene id and the other columns for samples

source("George_PlosOne_2015_formatted.r")

counts <- read.delim(
  "COUNT_Data.txt",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

geneid <- counts[[1]]
mat <- as.matrix(counts[-1])
storage.mode(mat) <- "numeric"
rownames(mat) <- geneid

res <- iLOO(mat)

out <- data.frame(
  Geneid = rownames(res),
  res,
  check.names = FALSE
)

write.table(
  out,
  file = "SeyRNASeq_edgeR_Reanalysis_Count_iLOO.txt",
  sep = "\t",
  quote = FALSE,
  row.names = FALSE,
  na = "NA"
)

iloo <- read.delim(
  "SeyRNASeq_edgeR_Reanalysis_Count_iLOO.txt",
  check.names = FALSE,
  stringsAsFactors = FALSE,
  na.strings = "NA"
)

mat <- as.matrix(iloo[-1])
storage.mode(mat) <- "numeric"

keep <- rowSums(!is.na(mat)) > 0
out <- iloo[keep, , drop = FALSE]

write.table(
  out,
  file = "SeyRNASeq_edgeR_Reanalysis_Count_iLOO_outlier_genes_all_samples.txt",
  sep = "\t",
  quote = FALSE,
  row.names = FALSE,
  na = "NA"
)