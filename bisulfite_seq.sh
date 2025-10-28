# Prepare the reference genome for Bismark bisulfite alignment
# This builds Bowtie2 indexes for both forward and bisulfite-converted genomes
bismark_genome_preparation data

# Perform bisulfite alignment of paired-end reads against the reference genome
# Uses Bowtie2 as the alignment engine (specified by -bowtie2 flag)
# Input: reference genome in "data" directory, paired-end FASTQ files (R1.fastq.gz and R2.fastq.gz)
bismark -bowtie2 data data/R1.fastq.gz data/R2.fastq.gz

# Extract methylation calls from the aligned BAM files and generate count statistics
# This analyzes both forward and reverse strand alignments
bismark_methylation_extractor R1_bismark_bt2.bam R2_bismark_bt2.bam --counts

# Convert BAM alignment files to SAM format for easier inspection and downstream analysis
# -h flag includes header information in the output SAM files
samtools view -h R1_bismark_bt2.bam -o R1_bismark_bt2.sam
samtools view -h R2_bismark_bt2.bam -o R2_bismark_bt2.sam

# Generate BedGraph format methylation tracks for visualization
# Creates genome browser-compatible files showing methylation levels across the genome
# --counts option includes read count information in the output
bismark_methylation_extractor R1_bismark_bt2.bam --bedGraph --counts
bismark_methylation_extractor R2_bismark_bt2.bam --bedGraph --counts

samtools view -h R1_bismark_bt2.bam -o R1_bismark_bt2.sam
samtools view -h R2_bismark_bt2.bam -o R2_bismark_bt2.sam

# view in IGV
