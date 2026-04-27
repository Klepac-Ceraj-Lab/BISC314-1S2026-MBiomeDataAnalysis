# Generate a tiny synthetic dataset for testing the notebooks.
# This is not biologically realistic. It only exists so the notebooks render.

library(tidyverse)

set.seed(2026)

n <- 120
sample_id <- sprintf("S%03d", seq_len(n))

metadata <- tibble(
  sample_id = sample_id,
  subject_id = sprintf("P%03d", sample(seq_len(80), n, replace = TRUE)),
  cohort = sample(c("CohortA", "CohortB", "CohortC"), n, replace = TRUE),
  site = sample(c("USA", "BRA", "ZAF"), n, replace = TRUE),
  age_months = round(runif(n, 1, 24), 1),
  feeding_status = sample(c("ExclBreastFed", "Mixed", "ExclFormulaFed"), n, replace = TRUE),
  sex = sample(c("F", "M"), n, replace = TRUE),
  sequencing_depth = round(rlnorm(n, log(8e6), 0.4))
)

taxa <- c(
  "s__Bifidobacterium_longum",
  "s__Bifidobacterium_breve",
  "s__Bacteroides_fragilis",
  "s__Escherichia_coli",
  "s__Faecalibacterium_prausnitzii",
  "s__Blautia_wexlerae",
  "s__Veillonella_parvula",
  "s__Streptococcus_salivarius",
  paste0("s__Synthetic_taxon_", seq_len(35))
)

taxa_mat <- matrix(rexp(length(taxa) * n, rate = 15), nrow = length(taxa), ncol = n)
rownames(taxa_mat) <- taxa
colnames(taxa_mat) <- sample_id

# Inject simple teaching signals.
taxa_mat["s__Bifidobacterium_longum", metadata$feeding_status == "ExclBreastFed"] <- 
  taxa_mat["s__Bifidobacterium_longum", metadata$feeding_status == "ExclBreastFed"] + 0.15

taxa_mat["s__Bacteroides_fragilis", metadata$age_months > 12] <- 
  taxa_mat["s__Bacteroides_fragilis", metadata$age_months > 12] + 0.08

taxa_mat["s__Synthetic_taxon_1", metadata$site == "BRA"] <- 
  taxa_mat["s__Synthetic_taxon_1", metadata$site == "BRA"] + 0.12

taxa_mat <- apply(taxa_mat, 2, function(x) x / sum(x))

taxa_df <- as_tibble(taxa_mat, rownames = "taxon")

readr::write_csv(metadata, "data/metadata.csv")
readr::write_tsv(taxa_df, "data/taxa_profiles.tsv")
