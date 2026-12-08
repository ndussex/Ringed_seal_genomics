#Ancestral genome generation
############################
# We generated an ancestral genome to polarise our vcf file. We mapped reads for grey (Halichoerus grypus; SRR16086823), Baikal (Pusa sibirica; SRR22409450) and Caspian (Pusa caspica; SRR32005400) seals to the ringed seal assembly  and subsampled each of these three genomes to a depth of 10X and merged them with samtools merge.


#1. merge bams manually
#######################

#mapped to P.hispida
bams=$(ls mapping/P.hispida/*.merged.rmdup.merged.realn.mapped_q30.subs_dp10.bam)
samtools merge $bams -o Ancestral_merged.bam

# 2. Call consensus
###################

angsd -i Ancestral_merged.bam -doFasta 2 -doCounts 1 -explode 1 -uniqueOnly 1 -minMapQ 30 -minQ 30 -out Ancestral_seal_mapped_P.hispida.fasta

# 3. VCF polarisation
#####################

# After the ancestral allele has been called with ANGSD, use the command below to replace the reference allele in the vcf file

vcf='my_vcf.vcf.gz'
ANC_REF='Ancestral_seal_mapped_P.hispida.fasta'

python vcf_replace_ref_allele.py --gzvcf $vcf --outgroup $ANC_REF --output 84seals_REF_replaced
