# Helper functions for microbiome teaching notebooks

library(tidyverse)
library(janitor)

read_metadata <- function(path = "data/metadata.csv") {
  readr::read_csv(path, show_col_types = FALSE) |>
    janitor::clean_names()
}

read_taxa_table <- function(path = "data/taxa_profiles.tsv") {
  readr::read_tsv(path, show_col_types = FALSE) |>
    janitor::clean_names()
}

taxa_wide_to_samples <- function(taxa_wide, taxon_col = "taxon") {
  taxa_wide |>
    tidyr::pivot_longer(
      cols = -all_of(taxon_col),
      names_to = "sample_id",
      values_to = "abundance"
    ) |>
    tidyr::pivot_wider(
      names_from = all_of(taxon_col),
      values_from = abundance,
      values_fill = 0
    )
}

make_model_table <- function(metadata, taxa_wide, taxon_col = "taxon") {
  taxa_wide |>
    taxa_wide_to_samples(taxon_col = taxon_col) |>
    dplyr::left_join(metadata, by = "sample_id")
}

prevalence_filter <- function(df, feature_cols, min_prevalence = 0.10) {
  keep <- df |>
    dplyr::summarise(dplyr::across(
      dplyr::all_of(feature_cols),
      ~ mean(.x > 0, na.rm = TRUE)
    )) |>
    tidyr::pivot_longer(everything(), names_to = "feature", values_to = "prevalence") |>
    dplyr::filter(prevalence >= min_prevalence) |>
    dplyr::pull(feature)

  df |> dplyr::select(dplyr::any_of(c(setdiff(names(df), feature_cols), keep)))
}

clr_transform <- function(x, pseudocount = 1e-6) {
  lx <- log(x + pseudocount)
  lx - mean(lx, na.rm = TRUE)
}

safe_feature_names <- function(x) {
  make.names(x, unique = TRUE)
}
