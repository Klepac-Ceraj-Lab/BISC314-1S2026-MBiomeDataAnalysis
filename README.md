# Microbial Community Analysis from Metagenomic Profiles — R Code-Along Notebooks

This mini-workshop contains three Quarto notebooks designed in a “code-along + fill-in-the-blanks” format.

## Notebooks

1. `01_age_prediction_regression.qmd`  
   Build a multi-cohort regression model to predict age from taxonomic profiles.

2. `02_site_origin_classification.qmd`  
   Classify sample site/cohort of origin from a pooled multi-cohort dataset.

3. `03_feeding_status_classification.qmd`  
   Classify feeding status: `ExclBreastFed`, `Mixed`, or `ExclFormulaFed`.

## Expected input files

Place files in `data/`:

- `metadata.csv`
- `taxa_profiles.tsv`

The notebooks assume:

### `metadata.csv`

Required columns:

- `sample_id`
- `subject_id`
- `cohort`
- `site`
- `age_months`
- `feeding_status`

Optional columns:

- `sex`
- `batch`
- `sequencing_depth`
- other cohort-specific covariates

### `taxa_profiles.tsv`

A feature-by-sample table, similar to MetaPhlAn-style output.

First column:

- `taxon`

Remaining columns:

- sample IDs matching `metadata$sample_id`

Rows should be species-level or genus-level microbial taxonomic features.

## Suggested package installation

```r
install.packages(c(
  "tidyverse", "janitor", "vegan", "tidymodels",
  "ranger", "vip", "patchwork", "broom"
))
```

## Rendering

```bash
quarto render notebooks/01_age_prediction_regression.qmd
quarto render notebooks/02_site_origin_classification.qmd
quarto render notebooks/03_feeding_status_classification.qmd
```

## Teaching pattern

Each notebook follows:

1. Conceptual setup
2. Instructor-guided code
3. Fill-in-the-blank exercises
4. One-line statistical checks
5. Exploratory ordination
6. PERMANOVA
7. Baseline model
8. Machine-learning model
9. Interpretation and reflection
