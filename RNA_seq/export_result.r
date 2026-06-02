iloo <- read.delim(
  "20230120_SeyRNASeq_edgeR_Reanalysis_Count_iLOO.txt",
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
  file = "20230120_SeyRNASeq_edgeR_Reanalysis_Count_iLOO_outlier_genes_all_samples.txt",
  sep = "\t",
  quote = FALSE,
  row.names = FALSE,
  na = "NA"
)