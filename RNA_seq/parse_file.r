source("George_PlosOne_2015_formatted.r")

counts <- read.delim(
  "20230120_SeyRNASeq_edgeR_Reanalysis_Count.txt",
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
  file = "20230120_SeyRNASeq_edgeR_Reanalysis_Count_iLOO.txt",
  sep = "\t",
  quote = FALSE,
  row.names = FALSE,
  na = "NA"
)