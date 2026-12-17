# =============================================================================
# ECS200 Week 12 assessment - Random effects (mixed-effects) models
# Name:
# Student number:
# Date:
# =============================================================================
# Instructions
# - # WRITE YOUR CODE HERE : write the code yourself. The HINT says which
#   functions to use and where to find an example in the Week 12 workshop page.
# - # CHECK THIS CODE : this chunk has one mistake. Fix it and add a # comment
#   saying what was wrong.
# - Answer the questions as # comments, using the numbers in your output.
# - Add a short # comment to every line you write or change.
# This week you write most of the code yourself, using the workshop as a guide.
# Save this file as week12_YOURNAME.R and submit it before the end of class.
# =============================================================================
# Seagrass shoot length and water depth
# 8 meadows, 12 quadrats per meadow at different depths. Columns:
#   meadow          - meadow the quadrat was in (M1 to M8)
#   quadrat         - quadrat number within the meadow
#   depth_m         - water depth of the quadrat (m)
#   shoot_length_cm - mean seagrass shoot length in the quadrat (cm)
# =============================================================================


## Set up ## ------------------------------------------------------------------

library(tidyverse)   # data import, wrangling and plotting
library(lme4)        # mixed-effects models
library(lmerTest)    # p-values for mixed-effects models
library(performance) # checking model assumptions
library(see)         # draws the plots for performance
library(ggeffects)   # predictions from models for plotting

# setwd("YOUR-WORKSHOP-FOLDER")


## Q1. Import and visualise ## ------------------------------------------------

# Import seagrass_meadows.csv as seagrass_data and check its structure.
# HINT: readr::read_csv() and dplyr::glimpse().
# WRITE YOUR CODE HERE


# Plot shoot_length_cm (y) against depth_m (x), with a different colour and a
# straight line for each meadow.
# HINT: colour = meadow inside ggplot2::aes(), then ggplot2::geom_point() and
#       ggplot2::geom_smooth(method = "lm", se = FALSE). See 2. Visualise.
# WRITE YOUR CODE HERE


# Describe the pattern WITHIN meadows (the slopes) and AMONG meadows (the heights
# of the lines).

# Why should meadow be a random effect, rather than ignored?



## Q2. Fit and check the mixed model ## ---------------------------------------

# CHECK THIS CODE: a mixed model with depth as a fixed effect and a random
# intercept for meadow (one mistake).
seagrass_lmm <- lmerTest::lmer(shoot_length_cm ~ depth_m + (1 | quadrat),
                               data = seagrass_data)
# What was wrong?


# Check the assumptions of your fixed model.
# HINT: performance::check_model(). See 3. Check assumptions.
# WRITE YOUR CODE HERE

# Are the assumptions met? (look at the residuals AND the random effects panel)


## Q3. Results ## -------------------------------------------------------------

# Show the model summary, the 95% CIs for the fixed effects and the ICC.
# HINT: summary(), confint(model, parm = "beta_", method = "Wald") and
#       performance::icc(). See 4. Model.
# WRITE YOUR CODE HERE


# Complete the sentences:
# "Shoot length decreased by ___ cm for every 1 m increase in depth
#  (95% CI ___ to ___; t = ___, df = ___, p ___)."
# "Meadows differed in average shoot length (SD among meadows = ___ cm,
#  residual SD = ___ cm). The ICC of ___ means that ___% of the unexplained
#  variation was due to differences among meadows."

# Plot the predicted shoot length against depth for an average meadow.
# HINT: ggeffects::predict_response(model, terms = "depth_m"), then plot().
#       See the predict chunk in 4. Model.
# WRITE YOUR CODE HERE



## Q4. Compare with a model that ignores meadow ## ---------------------------

# Fit lm(shoot_length_cm ~ depth_m) and compare its depth_m row with the
# mixed model's depth_m row.
# HINT: summary(model)$coefficients["depth_m", ]. See the compare-lm chunk in
#       4. Model.
# WRITE YOUR CODE HERE


# How do the estimate and its standard error differ between the two models?



## Q5. Study design ## --------------------------------------------------------
# 5 meadows x 20 quadrats, or 20 meadows x 5 quadrats? Explain in one sentence.

