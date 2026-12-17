# =============================================================================
# ECS200 Week 13 assessment - Survival analysis
# Name:
# Student number:
# Date:
# =============================================================================
# Instructions
# - # WRITE YOUR CODE HERE : write the code yourself. The HINT says which
#   functions to use and where to find an example in the Week 13 workshop page.
# - # CHECK THIS CODE : this chunk has one mistake. Fix it and add a # comment
#   saying what was wrong.
# - Answer the questions as # comments, using the numbers in your output.
# - Add a short # comment to every line you write or change.
# This is the last workshop: you write almost all of the code yourself, the way
# you will for your own projects. Use the workshop page as your reference.
# Save this file as week13_YOURNAME.R and submit it before the end of class.
# =============================================================================
# Are city ants more heat tolerant?
# Ants from rural and urban colonies were held at 42 C until knocked down.
# The trial stopped at 60 minutes. Columns in ant_knockdown.csv:
#   ant_id        - ant identity
#   origin        - "rural" or "urban"
#   head_width    - head width (mm), an index of body size
#   knockdown_min - minutes until knockdown, or 60 if still standing
#   status        - 1 = knocked down (event), 0 = still standing at 60 min (censored)
# =============================================================================


## Set up ## ------------------------------------------------------------------

library(tidyverse)  # data import, wrangling and plotting
library(survival)   # survival analysis
library(ggsurvfit)  # Kaplan-Meier plots

# setwd("YOUR-WORKSHOP-FOLDER")


## Q1. Import the data, events and censoring ## ------------------------------

# Import ant_knockdown.csv as ant_data, convert origin to a factor with the
# levels "rural" then "urban", and check the structure.
# HINT: readr::read_csv(), dplyr::mutate(origin = factor(origin, levels = ...)),
#       dplyr::glimpse(). See the load-data chunk under "Study context".
# WRITE YOUR CODE HERE


# Count the ants knocked down (status = 1) and censored (status = 0) per origin.
# HINT: dplyr::count() with two variables.
# WRITE YOUR CODE HERE


# Why would a t-test comparing knockdown_min between origins be misleading?
# (Hint: what does a value of 60 minutes really mean?)



## Q2. Kaplan-Meier curves and the log-rank test ## --------------------------

# Estimate and plot Kaplan-Meier curves for each origin, and print the median
# knockdown times.
# HINT: ggsurvfit::survfit2(survival::Surv(time, status) ~ group, data = ...),
#       then ggsurvfit::ggsurvfit() + ggsurvfit::add_confidence_interval() +
#       ggsurvfit::add_censor_mark(). See 2. Visualise.
# WRITE YOUR CODE HERE


# Median knockdown time, rural:
# Median knockdown time, urban:

# Compare the two curves with a log-rank test.
# HINT: survival::survdiff(). See 4. Model.
# WRITE YOUR CODE HERE

# Chi-square = ___, df = ___, p ___. Do the curves differ?


## Q3. Cox model ## -----------------------------------------------------------

# CHECK THIS CODE: a Cox model with origin and head_width (one mistake)
# (Hint: look at what goes inside Surv().)
ant_cox <- survival::coxph(survival::Surv(knockdown_min, head_width) ~ origin + status,
                           data = ant_data)
# What was wrong?


# Test the proportional hazards assumption and plot it.
# HINT: survival::cox.zph(), then plot() its result. See 3. Check assumptions.
# WRITE YOUR CODE HERE

# Is the assumption met?


## Q4. Hazard ratios ## -------------------------------------------------------

# Show the summary of your Cox model (exp(coef) is the hazard ratio).
# HINT: summary(). See 4. Model.
# WRITE YOUR CODE HERE


# Complete the sentences (here the "event" is being knocked down):
# "At any moment, urban ants were ___ times as likely to be knocked down as
#  rural ants of the same head width (HR = ___, 95% CI ___ to ___, p ___),
#  so urban ants were ___ heat tolerant."
# "Each extra 1 mm of head width multiplied the hazard of knockdown by ___
#  (95% CI ___ to ___, p ___), so larger ants were ___ heat tolerant."
