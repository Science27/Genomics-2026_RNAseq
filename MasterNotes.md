### Description of the research goals and experimental design
This project works with Candida albicans, a commensal yeast that can cause a variety of diseases, including urinary tract and blood infections. The goal of the proejct is to explore how Candida albicans gene expression differs in presence of thiamine and thiamine-deficient enviornments and whether this relates to C. albicans virulence. 

The data was constructed from a three biological replicate (A/B/C) that were each exposed to thiamine and thiamine-deficient enviornments. The data consists of the paired end fastqc sequencing files for both conditions. The forward read files for Candida albicans grown on a thiamine-containing media are WTA1_1.fq.gz WTB1_1.fq.gz, WTC1_1.fq.gz. The reverse read files for Candida albicans grown on a thiamine-containing media are WTA1_2.fq.gz, WTB1_2.fq.gz, WTC1_2.fq.gz. The forward read files for Candida albicans grown on a thiamine-deficient media are WTA2_1.fq.gz, WTB2_1.fq.gz, and WTC2_1.fq.gz. The reverese read files are WTA2_2.fq.gz, WTB2_2.fq.gz, WTC2_2.fq.gz. WTB1 refers to the population grown in thiamime-containing media. WTB2 refers to the population grown in thiamine deficient media. In this analysis, I worked with all files associated with biological replicate B. All files were used for the final alaysis using DESeq and subsequent gene ontology. 

### Initial assessment of read quality (fastQC analysis)
Forward and reverse read quality was assessed using fastQC. WTB1_1.fq.gz and WTB1_2.fq.gz each contained 20723512 reads while WTB2_1.fq.gz and WTB2_2.fq.gz had 20353936 reads. The per-base sequence quality was, on average, greater than 34 for each of the four files. The per-base sequence content in the first ten bases of reads exhibtied significant variability. Additionally, a significant number of sequecnes exhibited ten-fold or greater sequence duplication. Duplication issues were not addressed as it could affect downstream gene expression analysis. The distribution of GC content per read differed marginally from the theoretical distribution. The ends of reads exhibited elevated adapter content. 

Below are the FastQC reports for the WTB1 and WTB2 forward and reverse read files BEFORE cleaning:

[WTB1_1.fq.gz_FastQC Report.pdf](https://github.com/user-attachments/files/34608685/WTB1_1.fq.gz_fastQC.pdf)

[WTB1_2.fq.gz_FastQC Report.pdf](https://github.com/user-attachments/files/34608715/WTB1_2.fq.gz_FastQC.Report.pdf)

[WTB2_1.fq.gz_FastQC Report.pdf](https://github.com/user-attachments/files/34608747/WTB2_1.fq.gz_FastQC.Report.pdf)

[WTB2_2.fq.gz_FastQC Report.pdf](https://github.com/user-attachments/files/34608763/WTB2_2.fq.gz_FastQC.Report.pdf)

### Read cleaning and analysis (trimmomatic and post-cleaning fastQC)
Trimmomatic was used to clean the forward and reverse files of both experimental conditions. HEADCROP: 17 was chosen specifically remove the first few bases of each read, which exhibited greater variation in per-base sequence content before cleaning.

The trimmomatic sbatch files are trimmomatic_WTB1_1 and trimmomatic_WTB2_2 for the forward and reverse read files of the thiamine and thiamine-deficienyt conditions, respectively. The forward paired and single-end output files for WTB1 are WTB1_1_trmPE.fq.gz and WTB1_1_trmSE.fq.gz, respectively. The reverse paried and single-end output files for WTB1 are WTB1_2_trmPE.fq.gz and WTB1_2_trmSE.fq.gz. The forward paired and single-end output files for WTB2 are WTB2_1_trmPE.fq.gz and WTB2_1_trmSE.fq.gz. The reverse paried and single-end output files for WTB2 are WTB2_2_trmPE.fq.gz and WTB2_2_trmSE.fq.gz.

The trimmomatic_WTB1_1 and trimmomatic_WTB2_2 sbatch scripts can be found here:

[trimmomatic script - WTB1](Scripts/trimmomatic_WTB1_1)

[trimmomatic script - WTB2](Scripts/trimmomatic_WTB2_2)

FastQC was used to analyze the read quality of the forward and reverse paired-end output files: WTB1_1_trmPE.fq.gz, WTB1_2_trmPE.fq.gz, WTB2_1_trmPE.fq.gz, and WTB2_2_trmPE.fq.gz.

WTB1_1_trmPE.fq.gz and WTB1_2_trmPE.fq.gz each containted 20051122 reads, which represents a 3.24% reduction in the number of reads when compared to the uncleaned forward and reverse WTB1 files: WTB1_1.fq.gz and WTB1_2.fq.gz. 

WTB2_1_trmPE.fq.gz and WTB2_2_trmPE.fq.gz each contained 19629995 reads, which represents a 3.56% reduction in the number of reads when compared to the uncleaned forward and reverse WTB2 files: WTB2_1.fq.gz and WTB2_2.fq.gz.

Removal of the first seventeen bases resulted in consistent per-base content across reads. A signifigant number of sequences exhibited ten-fold or greater duplication. Adapter content remained elevated at the ends of reads in each of the four files. 

Below are the FastQC reports for the WTB1 and WTB2 forward and reverse paired-end files AFTER cleaning:

[WTB1_1_trmPE.fq.gz FastQC Report.pdf](https://github.com/user-attachments/files/34610818/WTB1_1_trmPE.fq.gz.FastQC.Report.pdf)

[WTB1_2_trmPE.fq.gz FastQC Report.pdf](https://github.com/user-attachments/files/34610833/WTB1_2_trmPE.fq.gz.FastQC.Report.pdf)

[WTB2_1_trmPE.fq.gz FastQC Report.pdf](https://github.com/user-attachments/files/34610852/WTB2_1_trmPE.fq.gz.FastQC.Report.pdf)

[WTB2_2_trmPE.fq.gz FastQC Report.pdf](https://github.com/user-attachments/files/34610923/WTB2_2_trmPE.fq.gz.FastQC.Report.pdf)

### Indexing reference genome and aligning reads to reference genome (Bowtie2)
The Candida albicans reference genome (GCF_000182965.3_ASM18296v3_genomic.fna.gz) was indexed using the command `bowtie2-build -f GCF_000182965.3_ASM18296v3_genomic.fna.gz calb`. Bowtie2 was used to align the trimmed paired-end reads of WTB1 and WTB2 to the index file. WTB1.SAM was generated from aligning WTB1_1_trmPE.fq.gz and WTB1_2_trmPE.fq.gz to the index file. WTB2.SAM was generated from aligning WTB2_1_trmPE.fq.gz and WTB2_2_trmPE.fq.gz to the index file. WTB1.SAM had a concordant alignment rate (one time / unique) of 88.91% while WTB2.SAM had a concordant alignment rate (one time / unique) of 89.32%. 

Below are the bowtie sbatch scripts:

[WTB1 bowtie script](Scripts/bowtie_WTB1_1)

[WTB2 bowtie script](Scripts/bowtie_WTB2)

### SAM conversion, sorting, and BAM indexing (Samtools)
Samtools was used to convert the SAM files to BAM files, a binary format that reduces file size. WTB1.SAM and WTB2.SAM were converted to WTB1.BAM and WTB2.BAM, respectively. The the commands used were `samtools view -S -b WTB1.SAM > WTB1.BAM` and `samtools view -S -b WTB2.SAM > WTB2.BAM` The resulting BAM files were sorted by genomic coordinates, generating WTB1_sort.BAM and WTB2.srt.BAM. The commands used were `samtools sort WTB1.BAM -o WTB1_sort.BAM` and `samtools sort WTB2.BAM -o WTB2.srt.BAM`. Index files were created for both sorted BAM files: WTB1_sort.BAM.bai and WTB2.srt.BAM.bai. The commands used were `samtools index WTB1_sort.BAM` and `samtools index WTB2.srt.BAM`. 

### Counting aligned sequences (HTSeq)
Htseq was used to count the number of reads aligned to genes in the reference genome. The following commands were used to establish the HTSeq conda environment:
`module load anaconda3`
`conda create --name htseq`
`conda init`
`module load anaconda3`
`conda activate htseq`
`conda install -c bioconda htseq`

The htseq scripts are htseq.SBATCH and htseq_WTB2.sbatch for read counting of WTB1_sort.BAM and WTB2.srt.BAM, respectively. Gene coordinates and annotations were referenced from the Candida albicans GTF file (GCF_000182965.3_ASM18296v3_genomic.gtf). WTB1_htseqCount and WTB2_htseqCount are the htseq output files containing read count by gene for the WTB1 and WTB2, respectivley. WTB1_htseqCount and WTB2_htseqCount had read counts evaluated for 6263 genes. The commands used to determine the number of genes were `grep -v '__' WTB1_htseqCount | wc -l` and `grep -v '__' WTB2_htseqCount | wc -l`. 

Below are the bowtie sbatch scripts:

[WTB1 htseq script](Scripts/htseq.SBATCH)

[WTB2 htseq script](Scripts/htseq_WTB2.sbatch)

### Differential expression analysis (DESeq2)
Differential expression analysis was performed for all three biological replicates across the two conditions (thi+/thi-). A folder titled htseq_counts was created to store six htseq files: one for each biological replicate in each condition. The files are TH_WTA1_htseqCount, TH_WTB1_htseqCount, TH_WTC1_htseqCount, NTH_WTA2_htseqCount, NTH_WTB2_htseqCount, and NTH_WTC2_htseqCount, with A/B/C indicating biological replicates, NTH indicating thiamine deficient, TH indicating thiamine present. Analysis was carrier out by running an R-based DESeq script in R Studio. The basic workflow consist of DESeq database creatiion, filtering out genes with less than 10 reads across all samples, establishing thi+ as the reference, quality control and PCA visualization, differential expression analysis, volcano plot creation, and signifigance testing. 

A second folder, DESeq results stores the results from the DESeq analysis, including a PCA plot (TH-vTH+_pcaplot.png), volcano plot (volcano_TH-vTH+.png), a table containing all genes that pass a 10 read count filter (calb_TH-_v_TH+_allgenes.csv), and genes exhibiting significant differences in gene expression between the thiamine and thiamine deficient conditions (signif_TH-vTH+_wnames.csv). Thirteen genes exhibited signigicant changes in gene expression between thiamine and thiamine deficient conditions. 

Below is the DESeq Script:

[DESeq Script](Scripts/calb_DESeq_script_Version%201.R)

Below are the PCA Plot and Volcano Plot:

[PCA Plot](DESeq%20Results/TH-vTH+_pcaplot.png)

[Volcano Plot](DESeq%20Results/volcano_TH-vTH+.png)

Principle Coordinate analysis was conducted on the 500 most variable genes. Each dot represents a biological replicate grown under either thiamine positive or thiamine deficient conditions, as indicated by dot color. Seperation along the PC2 axis reflection differences in gene expression between Candida albicans grown in thiamine positive and thiamine deficient conditions. Specifically, thiamine availability accounts for nine percent of variation in gene expression. However, eighty-eight percent of variation in gene expression is attributable to other factors, resulting in large differences in gene expression between biological replicates grown under the same conditions. For each condition, two of the three biological replicates cluster closely, while one exhibits signifigantly different gene expression. Because this pattern is repeated across both conditions, the biological replicates that deviate may be same and share a source of experimental error. For example, incorrect RNA extraction from that biological replicate could have occured. 

In the volcano plot, the X-axis (Log2 Fold Change) represents the fold change in gene expression in thiamine deficient conditions relative to thiamine-positive conditions. The Y-Axis (Log10 Fold Change) represents statistical signifgance of the fold change. Each dot represents a gene. Grey dots show no to little change in gene expression; Green dots demonstrate large changes in gene expression that are not statistically signifigant; Red dots exhibit larges changes in gene expression that are statsitically signifigant. There were 6070 genes that passed the initial 10 read filter. Of those genes, thirteen genes exhibited large increases in gene expression under thiamine deficient conditions relative to thiamine positive conditions. Interestingly, genes with signifigant changes in gene expression only showed elevated expression under thiamine deficient conditions. This aligns with the hypothesis that the expression of genes invovled in thiamine production increase under thiamine deficient conditions. 

Below are links to the All Genes Table & Significant Genes Table:

[All Genes Table](DESeq%20Results/calb_TH-_v_TH+_allgenes.csv)

[Significant Genes Table](DESeq%20Results/signif_TH-vTH+_wnames.csv)

### Assigning NCBI gene IDs to signifigant genes from RNAseq analysis
A file (signig_gene_annot_info) containing the locus tag IDs of the signifigant genes was created. The command `grep -wFf signig_gene_annot_info GCF_000182965.3_ASM18296v3_genomic.gtf|grep "protein_coding"|cut -f9|cut -d ";" -f1,3,5 > add_annot_info` was used to gather the gene names and NCBI IDs for the genes exhibiting signifigant differences in expression. The resulting data was stored in a file named add_annot_info. The NCBI IDs and gene names were merged with the DESeq results into a file named NCBI_DESeq_Merge. 

Below is NCBI_DESeq_Merge:

[Merged NCBI IDs & DESeq Data](DESeq%20Results/NCBI_DESeq_Merge.csv)

### Gene Ontology
The PANTHER Classification System was used to identify gene ontology (GO) terms associated with the genes experiencing elevated expression in thiamine deficient condtions.The NCBI gene IDs of the thirteen relevant genes were inputted into the PANTHER Classification System. Three non-overlapping ontologies were assessed: cellular component, biological process, and molecular function. Additionally, pathways were assessed. Results are displayed as bar charts, with the number of genes assigned to each GO category plotted on the y-axis.

Below are the bar graphs for each non-overlapping ontology and pathways:

[Biological Process](GO%20Results/geneontology_biologicalprocess.png)

[Cellular Component](GO%20Results/geneontology_cellularcomponent.png)

[Molecular Function](GO%20Results/geneontology_molecularfunction.png)

[Pathway](GO%20Results/geneontology_pathway.png)

The molecular function GO analysis reveals that genes exhibiting elevated expression under thiamin-deficient conditions primarily have catalytic (4) and transport functions (4). This supports the hypothesis that C. albicans upregulates genes involved in thiamin biosynthesis and the transport of essential materials in response to thiamin deficiency. A specific example of transport is the thiamine pathway transporter, which is upregulated in thiamine deficient conditions; it plays an essential role in moving thiamine into cells, suggesting that C. albicans responds to thiamine deficiency by attempting to maximize its utilization of the remainign thiamine. Furthermore, pathway analysis identified two genes as being involved in thiamin biosynthesis, providing further support for this hypothesis. For example, thiamine biosynthetic bifunctional enzyme experiences elevated expression under thyamine deficient condtions. 

The biological process GO analysis demonstrates that genes invovled in metabolic processes (6) and cellular processes (8) were upregulated in thiamine deficient conditions. While both are broad ontological categories, changes in metabolic processes could suggest that C. albicans is altering what compounds it synthesizes and breaksdown when a key vitamin, thimain is not present. Finally, the results of the cellular component GO analysis are largely uninformative. Cellular anatomical entity was the largest hit (10), but is a broad category that characterizes the gene product as a cellular protein. 

### Biological Interpretation
C. albicans responds to the removal of thiamine by increasing the expression of thirteen genes. While most of the genome remain unchanged, thirteen genes were differentially expressed, all of which exhibited elevated expression under thiamine deficient conditions. These genes encode proteins with catalytic and transport functions and are primarily involved in metabolic processes. Importantly, thiamine biosynthesis was the pathway with the most hits in GO anlysis. Together, these results suggest that C. albicans responds to a thiamine deficient enviornment by upregulating genes involved in thiamine biosynthesis and the import of thiamine remaining in the enviornment. Some of the genes are not involved in thiamine biosynthesis or transport, but may reflect a broader shift towards adjusted metabolism in light of the loss of an thiamine, which is essenital for turning food sources into energy. 

This study is an initial step towards understanding how C. albicans lives in a diverse array of host enviornments, possibly including thiamine deficient ones. Future investigations should assess whether the gene products we described are essential to the survival of C. albicans in thiamine deficient conditions. Furthermore, future studies should clearly define the availability of thiamine and other micronutrients across host enviornments (ie. parts of the body) to better understand which niches impose nutrient limitations on C. albicans and how the fungus responds. 















