#!/bin/bash
#SBATCH --job-name=htseq --output=z01.%x.%j.out
#SBATCH --mail-type=END,FAIL --mail-user=hjr47@georgetown.edu
#SBATCH --nodes=1 --ntasks=1 --cpus-per-task=4  --time=72:00:00
#SBATCH --mem=4G

#--------------------set enviornment, load modules------------_#
source activate htseq

#--------------------set variables-----------------------------#
htseq=/home/hjr47/.conda/envs/htseq/bin/htseq-count
bam=/home/hjr47/RNAseq_files/WTB1_sort.BAM
gtf=/home/hjr47/RNAseq_files/GCF_000182965.3_ASM18296v3_genomic.gtf

#-----------RUN htseq-count------------------------------------#

$htseq -f bam -r pos -s no -t exon -i gene_id $bam $gtf > WTB1_htseqCount

#------------deactivate conda----------------------------------#
conda deactivate
