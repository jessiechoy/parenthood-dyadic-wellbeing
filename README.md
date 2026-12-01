# Does Having a Child Strengthen the Connection Between Partners’ Well-Being?

*Jessie Yuen Sum Choy, Felix Cheung, and Chin Ming Hui*

This repository contains the analysis code accompanying our study examining changes in couples' life satisfaction and dyadic interdependence across the transition to first parenthood.

## Preprint

[Read the preprint on PsyArXiv](https://osf.io/preprints/psyarxiv/mhxvz_v1)

## Overview

Using longitudinal data from the German Socio-Economic Panel (SOEP; 1984–2024), we examine life satisfaction trajectories among 709 first-time parent couples and 893 non-parenting couples. We apply entropy balancing and dyadic piecewise latent growth curve modeling to investigate whether the transition to parenthood strengthens the association between partners' well-being trajectories.

## Repository Structure

- `scripts/` — Data cleaning, sample construction, covariate
  preparation, multiple imputation, weighting, sensitivity
  analyses, and generation of manuscript figures and tables.
- `mplus/` — Model specifications for the parent-only,
  primary multi-group, sensitivity, and robustness analyses.
- `scripts/00_run_all.R` — Master script for executing the
  analysis pipeline before and after Mplus estimation.

## Data Availability

The SOEP data are available to researchers through a data access agreement with the German Institute for Economic Research (DIW Berlin). Individual-level data are not distributed through this repository.

For information on obtaining access, visit the [SOEP website](https://www.diw.de/soep).

### Required Input Files

After obtaining access to SOEP-Core v41r (1984–2024), prepare the following datasets in RDS format and place them in the `data/` directory:

- `pgen.rds`
- `biobirth.rds`
- `biocouplm.rds`
- `bioedu.rds`
- `ppathl.rds`
- `hgen.rds`
- `hbrutto.rds`

To reduce memory requirements, extract the required variables from the individual questionnaire dataset (`pl`) and save them separately as `wellbeing.rds`:

```r
library(haven)

wellbeing <- read_dta(
  "data/pl.dta",
  col_select = c(syear, pid, cid, hid, plh0182)
)

saveRDS(wellbeing, "data/wellbeing.rds")
```

The analysis scripts generate the derived datasets and Mplus input data. Raw and derived SOEP data are excluded from this repository due to data access restrictions.

## Software

Analyses were conducted using R and Mplus. Key R packages include `tidyverse`, `haven`, `here`, `mice`, `WeightIt`, and `cobalt`.

## Contact

For questions regarding the analyses, please contact the corresponding author.

## Reproducing the Analyses

After obtaining access to the SOEP data, clone this repository
and open R from the repository root directory.

### 1. Data preparation and weighting

```r
source("scripts/00_run_all.R")
run_pre_mplus()
```

### 2. Statistical modeling

The Mplus model specifications are provided in the `mplus/`
directory. After completing the data preparation pipeline,
copy the relevant Mplus input files into their corresponding
generated data directories:

| Analysis | Data directory |
|---|---|
| Primary entropy-balancing ATT | `data/mplus/primary_entropy_att/` |
| Restricted-support ATT | `data/mplus/sensitivity_rel5_age2_att/` |
| Overlap weighting (ATO) | `data/mplus/sensitivity_ato/` |
| Unweighted robustness | `data/mplus/primary_entropy_att/` |

For the parent-only analysis, place `11_parent_only_model.inp`
in the directory containing the generated `parent_only.dat` file.

Run each model from its corresponding data directory in Mplus.
The generated data files are not distributed with this repository
due to SOEP data access restrictions.

### 3. Figures and tables

After completing the Mplus analyses, return to R and run:

```r
run_post_mplus()
```
