# Does Having a Child Strengthen the Connection Between Partners’ Well-Being?

*Jessie Yuen Sum Choy, Felix Cheung, and Chin Ming Hui*

This repository contains the analysis code accompanying our study examining changes in couples' life satisfaction and dyadic interdependence across the transition to first parenthood.

## Preprint

[Read the preprint on PsyArXiv](https://osf.io/preprints/psyarxiv/mhxvz_v1)

## Overview

Using longitudinal data from the German Socio-Economic Panel (SOEP; 1984–2024), we examine life satisfaction trajectories among 709 first-time parent couples and 893 non-parenting couples. We apply entropy balancing and dyadic piecewise latent growth curve modeling to investigate whether the transition to parenthood strengthens the association between partners' well-being trajectories.

## Repository Structure

- `scripts/` — Data preparation, sample construction, multiple imputation, weighting, sensitivity analyses, and preparation of outcome data for Mplus.

## Data Availability

The SOEP data are available to researchers through a data access agreement with the German Institute for Economic Research (DIW Berlin). Individual-level data are not distributed through this repository.

For information on obtaining access, visit the [SOEP website](https://www.diw.de/soep).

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

Run the corresponding Mplus input files to estimate the
dyadic piecewise latent growth curve models.

### 3. Figures and tables

After completing the Mplus analyses, return to R and run:

```r
run_post_mplus()
```
