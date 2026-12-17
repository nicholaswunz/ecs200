# =============================================================================
# ECS200 Week 5 assessment - Statistical inference
# Name:
# Student number:
# Date:
# =============================================================================
# Instructions
# - ___ : fill in the blank so the code runs.
# - # WRITE YOUR CODE HERE : write the code yourself. The HINT says which
#   functions to use and where to find an example in the Week 5 workshop page.
# - # CHECK THIS CODE : this chunk has one mistake. Fix it and add a # comment
#   saying what was wrong.
# - Answer the questions as # comments, using the numbers in your output.
# - Add a short # comment to any line you write or change.
# This week most of the code is written for you. In later weeks you will write
# more of it yourself.
# Save this file as week05_YOURNAME.R and submit it before the end of class.
# =============================================================================


## Set up ## ------------------------------------------------------------------

library(tidyverse)   # data import, wrangling and plotting
library(performance) # checking model assumptions
library(see)         # draws the plots for performance

# setwd("YOUR-WORKSHOP-FOLDER")


## Question 1: Plant species richness and altitude (one-way ANOVA) ## ---------

# Hypothesis: plant species richness differs among altitudes.
# Variables in altitude.csv:
#   Richness = number of plant species in a plot (response, y)
#   Altitude = "Low", "Mid" or "High" altitude band (predictor, x, 3 groups)

# 1a. Fill in the answers below.
# Response variable:
# Predictor variable:
# One row of the data is one:
# H0:
# H1:


# 1b. Load the data and put Altitude in the order Low, Mid, High
#     (otherwise R uses alphabetical order: High, Low, Mid).
altitude_data <- readr::read_csv("data/altitude.csv") %>%
  dplyr::mutate(Altitude = factor(Altitude, levels = c(___, ___, ___)))

dplyr::glimpse(altitude_data) # check: Altitude should be <fct>

# Boxplot with the raw data
ggplot2::ggplot(altitude_data, ggplot2::aes(x = ___, y = ___)) +
  ggplot2::geom_boxplot(outlier.shape = NA, fill = "grey90") +
  ggplot2::geom_jitter(width = 0.1, alpha = 0.6) +
  ggplot2::labs(x = "Altitude", y = "Plant species richness") +
  ggplot2::theme_classic()

# CHECK THIS CODE: mean, SD and n of each altitude (one mistake)
altitude_data %>%
  dplyr::group_by(Altitude) %>%
  dplyr::summarise(mean = mean(richness),
                   sd   = sd(richness),
                   n    = dplyr::n())
# What was wrong?


# 1c. Fit the one-way ANOVA and check its assumptions.
altitude_aov <- aov(___ ~ ___, data = altitude_data)

performance::check_model(altitude_aov, check = c("homogeneity", "qq"))
# Is each assumption met? (independence, equal variances, normal residuals)
# Independence:
# Equal variances:
# Normal residuals:


# 1d. ANOVA table
summary(altitude_aov)

# Which altitudes differ? Run Tukey's HSD on altitude_aov.
# HINT: one line, using TukeyHSD(). See Part B > 4. Model.
# WRITE YOUR CODE HERE


# Complete the results sentence with the numbers from your output:
# "Plant species richness differed among altitudes (one-way ANOVA:
#  F(___, ___) = ___, p ___). Tukey's HSD showed that ...
#  (say which altitudes differ, by how much, and in which direction)."


## Question 2: Island size and species richness (simple regression) ## -------

# Hypothesis: species richness increases with island area.
# Variables in island.csv:
#   island_area_log      = island area on the natural log scale (predictor, x)
#   species_richness     = number of herbivore species (response, raw scale)
#   species_richness_log = number of herbivore species (response, log scale)

island_data <- readr::read_csv("data/island.csv")

# 2a. Plot raw richness, then log richness, against log island area.
ggplot2::ggplot(island_data, ggplot2::aes(x = island_area_log, y = species_richness)) +
  ggplot2::geom_point() +
  ggplot2::labs(x = "Island area (log)", y = "Species richness") +
  ggplot2::theme_classic()

ggplot2::ggplot(island_data, ggplot2::aes(x = island_area_log, y = ___)) +
  ggplot2::geom_point() +
  ggplot2::labs(x = "Island area (log)", y = "Species richness (log)") +
  ggplot2::theme_classic()
# Which plot looks more linear?


# 2b. CHECK THIS CODE: the model runs, but it answers the wrong question.
#     (Hint: which variable is the response?)
island_lm <- lm(island_area_log ~ species_richness_log, data = island_data)
# What was wrong?


# Check the assumptions of your fixed model
performance::check_model(island_lm)
# Are the assumptions met? (linearity, equal variance, normal residuals,
# influential points)


# 2c. Show the model summary and the 95% confidence intervals.
# HINT: two lines, using summary() and confint(). See Part C > 4. Model.
# WRITE YOUR CODE HERE


# Complete the results sentence:
# "Log species richness increased with log island area (slope = ___,
#  95% CI ___ to ___; R2 = ___, p ___)."


# 2d. Plot the data with the fitted line and its 95% CI
ggplot2::ggplot(island_data, ggplot2::aes(x = island_area_log, y = species_richness_log)) +
  ggplot2::geom_point() +
  ggplot2::geom_smooth(method = ___) +   # fit the same model as lm()
  ggplot2::labs(x = "Island area (log)", y = "Species richness (log)") +
  ggplot2::theme_classic()
