# =============================================================================
# ECS200 Week 8 assessment - Two-way ANOVA and multiple regression
# Name:
# Student number:
# Date:
# =============================================================================
# Instructions
# - ___ : fill in the blank so the code runs.
# - # WRITE YOUR CODE HERE : write the code yourself. The HINT says which
#   functions to use and where to find an example in the Week 8 workshop page.
# - # CHECK THIS CODE : this chunk has one mistake. Fix it and add a # comment
#   saying what was wrong.
# - Answer the questions as # comments, using the numbers in your output.
# - Add a short # comment to any line you write or change.
# Save this file as week08_YOURNAME.R and submit it before the end of class.
# =============================================================================


## Set up ## ------------------------------------------------------------------

library(tidyverse)   # data import, wrangling and plotting
library(performance) # checking model assumptions
library(see)         # draws the plots for performance
library(ggeffects)   # predictions from models for plotting

# setwd("YOUR-WORKSHOP-FOLDER")


## Question 1: Foraging height, sex and location (two-way ANOVA) ## ----------

# Variables in foraging.csv:
#   foraging_height = foraging height (m) (response, y)
#   sex             = "Female" or "Male" (predictor 1)
#   location        = "KI" or "MLR" (predictor 2)

foraging_data <- readr::read_csv("data/foraging.csv") %>%
  dplyr::mutate(sex      = factor(sex),
                location = factor(location))

# 1a. Mean and standard error for each sex x location combination
foraging_summary <- foraging_data %>%
  dplyr::group_by(___, ___) %>%
  dplyr::summarise(mean = mean(foraging_height),
                   se   = sd(foraging_height) / sqrt(dplyr::n()),
                   .groups = "drop")
foraging_summary

# Interaction plot of foraging_summary: location on the x-axis, mean on the
# y-axis, one coloured line per sex, with error bars of mean +/- se.
# HINT: ggplot2::ggplot(foraging_summary, ggplot2::aes(x = ..., y = ...,
#       colour = ..., group = ...)) + ggplot2::geom_pointrange() +
#       ggplot2::geom_line(). See Part A > 2. Visualise (you only need the
#       summary, not the raw data layer).
# WRITE YOUR CODE HERE

# Are the lines parallel? What does that suggest?


# 1b. CHECK THIS CODE: this model is meant to include the interaction between
#     sex and location, but it does not (one mistake).
foraging_aov <- aov(foraging_height ~ sex + location, data = foraging_data)
# What was wrong?


# Check the assumptions of your fixed model.
# HINT: performance::check_model() with check = c("homogeneity", "qq").
#       See Part A > 3. Check assumptions.
# WRITE YOUR CODE HERE

# Are the assumptions met?


# 1c. ANOVA table
summary(foraging_aov)

# Complete the results sentence (read the interaction row first):
# "The difference in foraging height between males and females depended on
#  location (two-way ANOVA, sex x location: F(___, ___) = ___, p ___).
#  Males foraged higher than females at ___, and the difference was
#  smaller at ___."


## Question 2: What determines foraging height? (multiple regression) ## -----

# Variables in foraging_shrub.csv:
#   foraging_height_m = foraging height (m) (response, y)
#   mean_shrub_size   = size of the surrounding shrubs (larger = bigger shrubs)
#   sex_mf            = "Female" or "Male"
#   substrate         = "Air", "Bark", "Foliage" or "Ground"

shrub_data <- readr::read_csv("data/foraging_shrub.csv") %>%
  dplyr::mutate(sex_mf    = factor(sex_mf),
                substrate = factor(substrate))

# 2a. Foraging height against shrub size, coloured by sex
ggplot2::ggplot(shrub_data, ggplot2::aes(x = ___, y = foraging_height_m, colour = ___)) +
  ggplot2::geom_point(alpha = 0.6) +
  ggplot2::labs(x = "Mean shrub size", y = "Foraging height (m)", colour = "Sex") +
  ggplot2::theme_classic()
# Describe the pattern.


# 2b. Fit a multiple regression called shrub_lm, with mean_shrub_size, sex_mf
#     and substrate as predictors (no interactions). Then check its assumptions
#     and the collinearity of the predictors.
# HINT: lm(response ~ x1 + x2 + x3, data = ...), then performance::check_model()
#       and performance::check_collinearity(). See Part B > 3. Check assumptions.
# WRITE YOUR CODE HERE

# Are the assumptions met? Is there a collinearity problem (VIF > 5)?


# 2c. Model summary and 95% CIs
summary(shrub_lm)
confint(shrub_lm)

# Complete the sentences:
# "For every 1-unit increase in shrub size, foraging height increased by
#  ___ m (95% CI ___ to ___), holding sex and substrate constant."
# "Males foraged ___ m higher than females (95% CI ___ to ___), for the
#  same shrub size and substrate."


# 2d. CHECK THIS CODE: predicted foraging height across shrub sizes (one mistake)
shrub_pred <- ggeffects::predict_response(shrub_lm, terms = "shrub_size")
plot(shrub_pred, show_data = TRUE) +
  ggplot2::labs(title = NULL, x = "Mean shrub size", y = "Foraging height (m)")
# What was wrong?
