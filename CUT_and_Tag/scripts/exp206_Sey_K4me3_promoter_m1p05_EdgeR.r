#2026.1.29
setwd("~/Library/CloudStorage/Box-Box/Mai_Saeki/exp206_Sey_CT_Osumi/BAMscale_promoter_m1p05/BAMscale_promoter_K4me3_output")

data <- read.table("exp206_Sey_K4me3_promoter_raw_coverages.txt", header=TRUE, sep="\t", quote="")
data<-data[!duplicated(data$coordinate),] #
rownames(data)<-c(data$coordinate)

gene_list<-read.table("common_gene_list.txt", header=TRUE, sep="\t", quote="")#49352
gene_list<-gene_list[!duplicated(gene_list$locus.id),] 
rownames(gene_list)<-c(gene_list$locus.id)#49,325

data<-data[rownames(gene_list),]

##all_6groups
out_f1 <- "exp206_Sey_K4me3_promoter_m1p05_all_EdgeR_out.txt"

param_G1 <- 3
param_G2 <- 3
param_G3 <- 3
param_G4 <- 3
param_G5 <- 3
param_G6 <- 3

param_FDR <- 0.05

library(TCC)
data<-data[,-1]
data.cl <- c(rep(1, param_G1), rep(2, param_G2),rep(3, param_G3),rep(4, param_G4),rep(5, param_G5),rep(6, param_G6))
tcc <- new("TCC", data, data.cl)
tcc <- calcNormFactors(tcc, norm.method="tmm", test.method="edger",iteration=3, FDR=0.1, floorPDEG=0.05)
tcc <- estimateDE(tcc, test.method="edger", FDR=param_FDR)
result <- getResult(tcc, sort=FALSE)
sum(tcc$stat$q.value < param_FDR)
#[1] 823
tmp <- cbind(rownames(tcc$count), tcc$count, result)
write.table(tmp, out_f1, sep="\t", append=F, quote=F, row.names=F)

sum(tmp$p.value < 0.01)
# 1622

##Female_3groups
out_f1 <- "exp206_Sey_K4me3_promoter_m1p05_Female_EdgeR_out.txt"

param_G1 <- 3
param_G2 <- 3
param_G3 <- 3

data_F<-data[,1:9]
data.cl <- c(rep(1, param_G1), rep(2, param_G2),rep(3, param_G3))
tcc <- new("TCC", data_F, data.cl)
tcc <- calcNormFactors(tcc, norm.method="tmm", test.method="edger",iteration=3, FDR=0.1, floorPDEG=0.05)
tcc <- estimateDE(tcc, test.method="edger", FDR=param_FDR)
result <- getResult(tcc, sort=FALSE)
sum(tcc$stat$q.value < param_FDR)
#[1] 323
tmp <- cbind(rownames(tcc$count), tcc$count, result)
write.table(tmp, out_f1, sep="\t", append=F, quote=F, row.names=F)

sum(tmp$p.value < 0.01)
# 1111

##Sey_F vs Sey_M
out_f1 <- "exp206_Sey_K4me3_promoter_m1p05_Sey_F_vs_Sey_M_EdgeR_out.txt"
out_f2 <- "exp206_Sey_K4me3_promoter_m1p05_Sey_F_vs_Sey_M_EdgeR_out.png"
param_fig <- c(400, 380)

param_G1 <- 3
param_G2 <- 3

data_SeyFM<-cbind(data[,4:6],data[,13:15])
data.cl <- c(rep(1, param_G1), rep(2, param_G2))
tcc <- new("TCC", data_SeyFM, data.cl)
tcc <- calcNormFactors(tcc, norm.method="tmm", test.method="edger",iteration=3, FDR=0.1, floorPDEG=0.05)
tcc <- estimateDE(tcc, test.method="edger", FDR=param_FDR)
result <- getResult(tcc, sort=FALSE)
sum(tcc$stat$q.value < param_FDR)
#[1] 35
tmp <- cbind(rownames(tcc$count), tcc$count, result)
write.table(tmp, out_f1, sep="\t", append=F, quote=F, row.names=F)

sum(tmp$p.value < 0.01)
# 417

png(out_f2, pointsize=13, width=param_fig[1], height=param_fig[2])
plot(tcc, FDR=param_FDR)
legend("topright", c(paste("DEG(FDR<", param_FDR, ")", sep=""), "non-DEG"),col=c("magenta", "black"), pch=20)
dev.off()

data_FPKM<-read.table("exp206_Sey_K4me3_promoter_FPKM_normalized_coverages.txt", header=TRUE, sep="\t", quote="")
data_FPKM<-data_FPKM[!duplicated(data_FPKM$coordinate),] #
rownames(data_FPKM)<-c(data_FPKM$coordinate)
data_FPKM<-data_FPKM[rownames(gene_list),]
write.table(data_FPKM, "exp206_Sey_K4me3_promoter_FPKM_common_genes.txt", sep="\t", append=F, quote=F, row.names=F)

