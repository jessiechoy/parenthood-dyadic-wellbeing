
# =========================================================================
# 00_run_all.R
# Analysis pipeline for the transition-to-parenthood study.
#
# Usage:
#   1. source("scripts/00_run_all.R")
#   2. run_pre_mplus()
#   3. Run the Mplus models manually.
#   4. run_post_mplus()
#
# Run from the repository root directory.
# =========================================================================

library(here)
library(rmarkdown)

here::i_am("scripts/00_run_all.R")

# Helper function for rendering analysis scripts
render_step <- function(f) {

  path <- here("scripts", f)

  if (!file.exists(path)) {
    stop("Script not found: ", path)
  }

  message("\n========================================")
  message("  ", f)
  message("========================================\n")

  render(
    input = path,
    quiet = TRUE,
    knit_root_dir = here(),
    envir = new.env()
  )

  message("  -> done\n")
}

# -------------------------------------------------------------------------
# PART 1: Data preparation, imputation, weighting, and Mplus data export
# -------------------------------------------------------------------------

run_pre_mplus <- function() {

  # Data cleaning and sample construction
  render_step("01_datacleaning_primary_cleaned.Rmd")
  render_step("02_sample_construction_updated.Rmd")
  render_step("03_covariates_ipw_sample.Rmd")
  render_step("04_reshape_couple_wide.Rmd")

  # Multiple imputation and diagnostics
  render_step("05_mice_imputation_clean.Rmd")
  render_step("06_mice_diagnostics_final.Rmd")

  # Primary entropy balancing and sensitivity analyses
  render_step("07b_entropy_ATT_primary.Rmd")
  render_step("07c_covariate_balance_loveplot.Rmd")
  render_step("08_weighting_sensitivity_final.Rmd")

  # Mplus data preparation
  render_step("09_prepare_mplus_weighted_outcomes.Rmd")
  render_step("09b_prepare_mplus_parent_only.Rmd")

  message("\n========================================")
  message("  PRE-MPLUS PIPELINE COMPLETE")
  message("  Run the Mplus models manually.")
  message("========================================\n")
}

# -------------------------------------------------------------------------
# PART 2: Manual Mplus analyses
#
# Primary analysis:
#   10a_primary_preliminary_free_variances.inp
#   10b_primary_jump_variances_zero.inp
#   10c_primary_control_male_preslope_zero.inp
#   10e_primary_final_complete_hypothesis_tests.inp
#
# Sensitivity analyses:
#   10e_sensitivity_ato_final_hypothesis_tests.inp
#   10a_sensitivity_rel5_age2_att_free_variances.inp
#   10e_sensitivity_rel5_age2_att_final.inp
#   10f_unweighted_robustness_final.inp
#
# After completing the Mplus analyses, run run_post_mplus().
# -------------------------------------------------------------------------

# -------------------------------------------------------------------------
# PART 3: Figures and tables
# -------------------------------------------------------------------------

run_post_mplus <- function() {

  render_step("10_figure1_trajectories.Rmd")

  # Additional figure and table scripts can be added here.

  message("\n========================================")
  message("  POST-MPLUS PIPELINE COMPLETE")
  message("========================================\n")
}
