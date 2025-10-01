# 03_deseq2_analysis.R

library(DESeq2)
library(ggplot2)
library(pheatmap)

# Load counts and metadata
counts <- read.csv("data/example_counts.tsv", sep="\t", row.names=1)
metadata <- read.csv("data/sample_metadata.csv")

dds <- DESeqDataSetFromMatrix(countData=counts,
                              colData=metadata,
                              design=~condition)

dds <- DESeq(dds)
res <- results(dds)

# Save results
write.csv(as.data.frame(res), file="results/deseq2_results.csv")

# Volcano plot
res$logP <- -log10(res$pvalue)
png("results/volcano_plot.png")
plot(res$log2FoldChange, res$logP, pch=20, col=ifelse(res$padj<0.05,"red","black"),
     xlab="Log2 Fold Change", ylab="-Log10 p-value", main="Volcano Plot")
dev.off()

# Heatmap of top genes
topgenes <- head(order(res$padj), 20)
png("results/heatmap_topgenes.png")
pheatmap(assay(dds)[topgenes, ], cluster_rows=TRUE, cluster_cols=TRUE)
dev.off()
