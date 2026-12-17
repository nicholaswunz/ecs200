# =============================================================================
# ECS200 Week 11 assessment - Generalised linear models
# Name:
# Student number:
# Date:
# =============================================================================
# Instructions
# - ___ : fill in the blank so the code runs.
# - # WRITE YOUR CODE HERE : write the code yourself. The HINT says which
#   functions to use and where to find an example in the Week 11 workshop page.
# - # CHECK THIS CODE : this chunk has one mistake. Fix it and add a # comment
#   saying what was wrong.
# - Answer the questions as # comments, using the numbers in your output.
# - Add a short # comment to any line you write or change.
# Save this file as week11_YOURNAME.R and submit it before the end of class.
# =============================================================================


## Set up ## ------------------------------------------------------------------

library(tidyverse)   # data import, wrangling and plotting
library(performance) # checking model assumptions
library(see)         # draws the plots for performance
library(ggeffects)   # predictions from models for plotting
library(glmmTMB)     # beta regression

# setwd("YOUR-WORKSHOP-FOLDER")


## Question 1: Coral bleaching (logistic regression) ## ----------------------

# Variables in coral_bleaching.csv (each row is one coral colony):
#   dhw      = degree heating weeks at the colony (heat stress)
#   depth_m  = depth of the colony (m)
#   bleached = 1 = bleached, 0 = not bleached (response)

coral_data <- readr::read_csv("data/coral_bleaching.csv")

# 1a. Count how many colonies bleached (1) and did not bleach (0).
# HINT: dplyr::count(). See Part A, the load-data chunk under "Study context".
# WRITE YOUR CODE HERE


# Raw 0/1 data with a logistic curve
ggplot2::ggplot(coral_data, ggplot2::aes(x = dhw, y = bleached)) +
  ggplot2::geom_jitter(height = 0.03, width = 0, alpha = 0.5) +
  ggplot2::geom_smooth(method = "glm", method.args = list(family = binomial), se = FALSE) +
  ggplot2::labs(x = "Degree heating weeks", y = "Bleached (1) or not (0)") +
  ggplot2::theme_classic()
# Describe the pattern.


# 1b. CHECK THIS CODE: logistic regression with dhw and depth_m (one mistake)
# (Hint: which family is used for 0/1 data?)
coral_glm <- glm(bleached ~ dhw + depth_m, data = coral_data)
# What was wrong?


# Check the model with binned residuals and collinearity.
# HINT: plot(performance::binned_residuals(model)) and
#       performance::check_collinearity(model). See Part A > 3. Check assumptions.
# WRITE YOUR CODE HERE

# Is the model appropriate?


# 1c. Show the model summary, then the odds ratios and their 95% CIs.
# HINT: summary(), exp(coef()) and exp(confint()). See Part A > 4. Model.
# WRITE YOUR CODE HERE


# Complete the sentences:
# "Each extra degree heating week multiplied the odds of bleaching by ___
#  (95% CI ___ to ___)."
# "Each extra metre of depth multiplied the odds of bleaching by ___
#  (95% CI ___ to ___), so deeper colonies were ___ likely to bleach."


# 1d. Predicted probability of bleaching at 4 and 8 DHW for a colony at 5 m
ggeffects::predict_response(coral_glm, terms = c("dhw [4, 8]", "depth_m [___]"))
# Predicted probability at 4 DHW:
# Predicted probability at 8 DHW:


# 1e. Each colony was recorded once, a few weeks after the heatwave. Give one
#     reason why a colony recorded as "not bleached" might be misclassified.



## Question 2: Insect damage and leaf toughness (beta regression) ## ---------

# Variables in leaf_damage.csv (each row is one leaf):
#   toughness  = force needed to punch through the leaf (N)
#   prop_eaten = proportion of leaf area eaten by insects (0 to 1) (response)

leaf_data <- readr::read_csv("data/leaf_damage.csv")
range(leaf_data$prop_eaten) # must be strictly between 0 and 1

# 2a. Scatterplot of prop_eaten (y) against toughness (x).
# HINT: ggplot2::ggplot() + ggplot2::geom_point(). See Part B > 2. Visualise.
# WRITE YOUR CODE HERE

# Describe the pattern.


# 2b. Fit a beta regression called leaf_beta with toughness as the predictor.
# HINT: glmmTMB::glmmTMB(response ~ x, family = glmmTMB::beta_family(),
#       data = ...). See Part B > 3. Check assumptions.
# WRITE YOUR CODE HERE


# Pearson residuals against fitted values: look for a flat cloud around 0
leaf_check <- data.frame(fitted   = fitted(leaf_beta),
                         residual = residuals(leaf_beta, type = "pearson"))
ggplot2::ggplot(leaf_check, ggplot2::aes(x = fitted, y = residual)) +
  ggplot2::geom_hline(yintercept = 0, linetype = "dashed") +
  ggplot2::geom_point() +
  ggplot2::theme_classic()

summary(leaf_beta)
exp(glmmTMB::fixef(leaf_beta)$cond) # odds ratios

# Predicted proportion eaten on a soft (1 N) and a tough (3.5 N) leaf
ggeffects::predict_response(leaf_beta, terms = "toughness [___, ___]")

# Complete the results sentence:
# "The proportion of leaf area eaten decreased with leaf toughness
#  (odds ratio = ___ per newton, p ___). Predicted damage fell from ___% on
#  soft leaves (1 N) to ___% on tough leaves (3.5 N)."
