# RNA-Seq Differential Expression Analysis

This repository contains an RNA-seq differential expression workflow using **R (DESeq2)**.  
The analysis identifies key differentially expressed genes (**TP53, MYC, BCL2**) between experimental conditions and highlights enrichment in cancer-related **PI3K-Akt signaling cascades**.

## Workflow
1. Quality Control – Raw reads assessed with FastQC/MultiQC.  
2. Alignment – Reads aligned to reference genome (STAR/Hisat2).  
3. Normalization & Differential Expression – DESeq2 applied to identify DEGs.  
4. Pathway Analysis – Enrichment via clusterProfiler/GSEA.  

## Repository Structure
- `data/` – Example input data and metadata.  
- `scripts/` – Analysis scripts for reproducibility.  
- `results/` – Differential expression results, plots, and pathway analysis.  
- `docs/` – Report summarizing findings.  

## Key Results
- Differentially expressed genes: **TP53, MYC, BCL2**.  
- Enriched pathway: **PI3K-Akt signaling cascade**.  
- Visualizations: volcano plots, heatmaps, and pathway enrichment plots.  

## Environment
Reproducible analysis via R and conda environment:  

```bash
conda env create -f environment.yml
conda activate rnaseq
```
