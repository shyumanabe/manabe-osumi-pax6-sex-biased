# 2023/1/20 CPMの値を直接知りたい
# SeyのRNA-SeqデータについてedgeRを用いて、DE analysisを再度実施

fpath = '/Users/shyu_manabe/OsumiLab_Research/2212/DataAnaysis/20221209_edgeR_ReAnalysis/SourceData/20221209_GENEID_Counts.txt'
dat <- read.delim(fpath, row.names=1)
#head(dat)

library(edgeR)

# Defining biological group
grp <- c(rep('WT_M', 3), rep('WT_F', 3), rep('Het_M', 3), rep('Het_F', 3), rep('Hom_M', 3), rep('Hom_F', 3))

# Load the count data using edgeR's DGEList function
D <- DGEList(dat, group=grp)

# Normalizing with TMM method
D <-  calcNormFactors(D, method='TMM')
# Check the result
D$samples

# estimate disperion
D <- estimateCommonDisp(D)
D$common.dispersion

D <- estimateTagwiseDisp(D)
summary(D$tagwise.dispersion)
cpm <- cpm(D, log=FALSE)
write.table(cpm, 'CPM_Values.txt', sep='\t', quote=F)

logcpm <- cpm(D, log=TRUE)
write.table(logcpm, 'LogCPM_Values.txt', sep='\t', quote=F)

# 以下実行していない

##################### DE analysis #####################
################# Sex difference #################
# Sex WT
de.tagwise <- exactTest(D, pair=c('WT_M', 'WT_F'))
topTags(de.tagwise, n=20)
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'WT_M_WT_F.txt', sep='\t', quote=F)

# Sex Hetero
# DE test
de.tagwise <- exactTest(D, pair=c('Het_M', 'Het_F'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'Het_M_Het_F.txt', sep='\t', quote=F)

# Sex Homo
de.tagwise <- exactTest(D, pair=c('Hom_M', 'Hom_F'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'Hom_M_Hom_F.txt', sep='\t', quote=F)

################# Pax6 difference #################
# Pax6 WT - Hetero Male
de.tagwise <- exactTest(D, pair=c('WT_M', 'Het_M'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'WT_M_Het_M.txt', sep='\t', quote=F)


# Pax6 Hetero - Homo Male
de.tagwise <- exactTest(D, pair=c('Het_M', 'Hom_M'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'Het_M_Hom_M.txt', sep='\t', quote=F)


# Pax6 WT - Homo Male
de.tagwise <- exactTest(D, pair=c('WT_M', 'Hom_M'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'WT_M_Hom_M.txt', sep='\t', quote=F)

# Pax6 WT - Hetero Female
de.tagwise <- exactTest(D, pair=c('WT_F', 'Het_F'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'WT_F_Het_F.txt', sep='\t', quote=F)


# Pax6 Hetero - Homo Female
de.tagwise <- exactTest(D, pair=c('Het_F', 'Hom_F'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'Het_F_Hom_F.txt', sep='\t', quote=F)


# Pax6 WT - Homo Female
de.tagwise <- exactTest(D, pair=c('WT_F', 'Hom_F'))
# Export the result
de.tagwise.sorted <- topTags(de.tagwise, n=nrow(de.tagwise$table))
write.table(de.tagwise.sorted$table, 'WT_F_Hom_F.txt', sep='\t', quote=F)