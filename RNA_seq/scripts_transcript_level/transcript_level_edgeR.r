# Caution: name of the data file is hard coded in the script (FILNAME.txt), please change it if you want to run the script with your own data
# Caution: input data is the merged count matrix of salmon analysis

library(edgeR)

# imoprt data
dat <- read.delim("FILNAME.txt", row.name=1)
new.colnames <- (c("WT_Male_01", "WT_Male_02", "WT_Male_03", "WT_Female_04", "WT_Female_05", "WT_Female_06", "Sey_Male_07", "Sey_Male_08", "Sey_Male_09", "Sey_Female_10", "Sey_Female_11", "Sey_Female_12", "SeySey_Male_13", "SeySey_Male_14", "SeySey_Male_15", "SeySey_Female_16", "SeySey_Female_17", "SeySey_Female_18"))
colnames(dat) <- new.colnames

# define biological group
treat <- factor(c("WT_M", "WT_M", "WT_M", "WT_F", "WT_F", "WT_F", "Sey_M", "Sey_M", "Sey_M", "Sey_F", "Sey_F", "Sey_F", "SeySey_M", "SeySey_M", "SeySey_M", "SeySey_F", "SeySey_F", "SeySey_F"))
treat <- relevel(treat, ref="WT_M")
y <- DGEList(dat, group=treat)

# TMM normalizaion
y <- calcNormFactors(y, method="TMM")

# define design matrix
design <- model.matrix(~treat)
rownames(design) <- colnames(y)

# GLM fit
y <- estimateDisp(y, design)
y$common.dispersion
# GLM specific process
fit <- glmFit(y, design)
head(fit$coefficients)


# 2-Sey_F, 3-Sey_M, 4-SeySey_F, 5-SeySey_M, 6-WT_F
# flmFit for DEG test
# WT Male vs WT Female
lrt.a <- glmLRT(fit, coef=6)
topTags(lrt.a)
tab <- topTags(lrt.a, n=nrow(lrt.a$table))
write.table(tab$table, "WTM_vs_WTF_GLM.txt", sep="\t", quote=F)

# WT Male vs Sey Male
lrt.b <- glmLRT(fit, coef=3)
topTags(lrt.b)
tab <- topTags(lrt.b, n=nrow(lrt.b$table))
write.table(tab$table, "WTM_vs_SeyM_GLM.txt", sep="\t", quote=F)

# WT Male vs SeySey Male
lrt.d <- glmLRT(fit, coef=5)
topTags(lrt.d)
tab <- topTags(lrt.d, n=nrow(lrt.d$table))
write.table(tab$table, "WTM_vs_SeySeyM_GLM.txt", sep="\t", quote=F)



# imoprt data
dat <- read.delim("salmon_quant_emb.txt", row.name=1)
new.colnames <- (c("WT_Male_01", "WT_Male_02", "WT_Male_03", "WT_Female_04", "WT_Female_05", "WT_Female_06", "Sey_Male_07", "Sey_Male_08", "Sey_Male_09", "Sey_Female_10", "Sey_Female_11", "Sey_Female_12", "SeySey_Male_13", "SeySey_Male_14", "SeySey_Male_15", "SeySey_Female_16", "SeySey_Female_17", "SeySey_Female_18"))
colnames(dat) <- new.colnames

# define biological group
treat <- factor(c("WT_M", "WT_M", "WT_M", "WT_F", "WT_F", "WT_F", "Sey_M", "Sey_M", "Sey_M", "Sey_F", "Sey_F", "Sey_F", "SeySey_M", "SeySey_M", "SeySey_M", "SeySey_F", "SeySey_F", "SeySey_F"))
treat <- relevel(treat, ref="WT_F")
y <- DGEList(dat, group=treat)

# TMM normalizaion
y <- calcNormFactors(y, method="TMM")

# define design matrix
design <- model.matrix(~treat)
rownames(design) <- colnames(y)

# GLM fit
y <- estimateDisp(y, design)
y$common.dispersion
# GLM specific process
fit <- glmFit(y, design)
head(fit$coefficients)


# 2-Sey_F, 3-Sey_M, 4-SeySey_F, 5-SeySey_M, 6-WT_M
# flmFit for DEG test
# WT Female vs Sey Female
lrt.a <- glmLRT(fit, coef=2)
topTags(lrt.a)
tab <- topTags(lrt.a, n=nrow(lrt.a$table))
write.table(tab$table, "WTF_vs_SeyF_GLM.txt", sep="\t", quote=F)

# WT Female vs SeySeyFemale
lrt.b <- glmLRT(fit, coef=4)
topTags(lrt.b)
tab <- topTags(lrt.b, n=nrow(lrt.b$table))
write.table(tab$table, "WTF_vs_SeySeyF_GLM.txt", sep="\t", quote=F)




# imoprt data
dat <- read.delim("salmon_quant_emb.txt", row.name=1)
new.colnames <- (c("WT_Male_01", "WT_Male_02", "WT_Male_03", "WT_Female_04", "WT_Female_05", "WT_Female_06", "Sey_Male_07", "Sey_Male_08", "Sey_Male_09", "Sey_Female_10", "Sey_Female_11", "Sey_Female_12", "SeySey_Male_13", "SeySey_Male_14", "SeySey_Male_15", "SeySey_Female_16", "SeySey_Female_17", "SeySey_Female_18"))
colnames(dat) <- new.colnames

# define biological group
treat <- factor(c("WT_M", "WT_M", "WT_M", "WT_F", "WT_F", "WT_F", "Sey_M", "Sey_M", "Sey_M", "Sey_F", "Sey_F", "Sey_F", "SeySey_M", "SeySey_M", "SeySey_M", "SeySey_F", "SeySey_F", "SeySey_F"))
treat <- relevel(treat, ref="Sey_M")
y <- DGEList(dat, group=treat)

# TMM normalizaion
y <- calcNormFactors(y, method="TMM")

# define design matrix
design <- model.matrix(~treat)
rownames(design) <- colnames(y)

# GLM fit
y <- estimateDisp(y, design)
y$common.dispersion
# GLM specific process
fit <- glmFit(y, design)
head(fit$coefficients)


# 2-Sey_F, 3-SeySey_F, 4-SeySey_M, 5-WT_F, 6-WT_M
# flmFit for DEG test
# Sey Male vs Sey Female
lrt.a <- glmLRT(fit, coef=2)
topTags(lrt.a)
tab <- topTags(lrt.a, n=nrow(lrt.a$table))
write.table(tab$table, "SeyM_vs_SeyF_GLM.txt", sep="\t", quote=F)

# Sey Male vs SeySeyMale
lrt.b <- glmLRT(fit, coef=4)
topTags(lrt.b)
tab <- topTags(lrt.b, n=nrow(lrt.b$table))
write.table(tab$table, "SeyM_vs_SeySeyM_GLM.txt", sep="\t", quote=F)




# imoprt data
dat <- read.delim("salmon_quant_emb.txt", row.name=1)
new.colnames <- (c("WT_Male_01", "WT_Male_02", "WT_Male_03", "WT_Female_04", "WT_Female_05", "WT_Female_06", "Sey_Male_07", "Sey_Male_08", "Sey_Male_09", "Sey_Female_10", "Sey_Female_11", "Sey_Female_12", "SeySey_Male_13", "SeySey_Male_14", "SeySey_Male_15", "SeySey_Female_16", "SeySey_Female_17", "SeySey_Female_18"))
colnames(dat) <- new.colnames

# define biological group
treat <- factor(c("WT_M", "WT_M", "WT_M", "WT_F", "WT_F", "WT_F", "Sey_M", "Sey_M", "Sey_M", "Sey_F", "Sey_F", "Sey_F", "SeySey_M", "SeySey_M", "SeySey_M", "SeySey_F", "SeySey_F", "SeySey_F"))
treat <- relevel(treat, ref="Sey_F")
y <- DGEList(dat, group=treat)

# TMM normalizaion
y <- calcNormFactors(y, method="TMM")

# define design matrix
design <- model.matrix(~treat)
rownames(design) <- colnames(y)

# GLM fit
y <- estimateDisp(y, design)
y$common.dispersion
# GLM specific process
fit <- glmFit(y, design)
head(fit$coefficients)


# 2-Sey_M, 3-SeySey_F, 4-SeySey_M, 5-WT_F, 6-WT_M
# flmFit for DEG test
# Sey Female vs SeySey Female
lrt.a <- glmLRT(fit, coef=3)
topTags(lrt.a)
tab <- topTags(lrt.a, n=nrow(lrt.a$table))
write.table(tab$table, "SeyF_vs_SeySeyF_GLM.txt", sep="\t", quote=F)




# imoprt data
dat <- read.delim("salmon_quant_emb.txt", row.name=1)
new.colnames <- (c("WT_Male_01", "WT_Male_02", "WT_Male_03", "WT_Female_04", "WT_Female_05", "WT_Female_06", "Sey_Male_07", "Sey_Male_08", "Sey_Male_09", "Sey_Female_10", "Sey_Female_11", "Sey_Female_12", "SeySey_Male_13", "SeySey_Male_14", "SeySey_Male_15", "SeySey_Female_16", "SeySey_Female_17", "SeySey_Female_18"))
colnames(dat) <- new.colnames

# define biological group
treat <- factor(c("WT_M", "WT_M", "WT_M", "WT_F", "WT_F", "WT_F", "Sey_M", "Sey_M", "Sey_M", "Sey_F", "Sey_F", "Sey_F", "SeySey_M", "SeySey_M", "SeySey_M", "SeySey_F", "SeySey_F", "SeySey_F"))
treat <- relevel(treat, ref="SeySey_M")
y <- DGEList(dat, group=treat)

# TMM normalizaion
y <- calcNormFactors(y, method="TMM")

# define design matrix
design <- model.matrix(~treat)
rownames(design) <- colnames(y)

# GLM fit
y <- estimateDisp(y, design)
y$common.dispersion
# GLM specific process
fit <- glmFit(y, design)
head(fit$coefficients)


# 2-Sey_F, 3-Sey_M, 4-SeySey_F, 5-WT_F, 6-WT_M
# flmFit for DEG test
# Sey Female vs SeySey Female
lrt.a <- glmLRT(fit, coef=4)
topTags(lrt.a)
tab <- topTags(lrt.a, n=nrow(lrt.a$table))
write.table(tab$table, "SeySeyM_vs_SeySeyF_GLM.txt", sep="\t", quote=F)
