# =============================================================================
# ECS200 Week 7 assessment - Chi-square and non-parametric tests
# Name:
# Student number:
# Date:
# =============================================================================
# Instructions
# - ___ : fill in the blank so the code runs.
# - # WRITE YOUR CODE HERE : write the code yourself. The HINT says which
#   functions to use and where to find an example in the Week 7 workshop page.
# - # CHECK THIS CODE : this chunk has one mistake. Fix it and add a # comment
#   saying what was wrong.
# - Answer the questions as # comments, using the numbers in your output.
# - Add a short # comment to any line you write or change.
# Save this file as week07_YOURNAME.R and submit it before the end of class.
# =============================================================================


## Set up ## ------------------------------------------------------------------

library(tidyverse) # data import, wrangling and plotting

# setwd("YOUR-WORKSHOP-FOLDER")


## Question 1: Green tree frog sex and habitat (chi-square test) ## ----------

# Hypothesis: the sex ratio of captured frogs differs among habitats.
# Variables in frog_habitat_sex.csv (each row is one frog):
#   habitat = "urban", "forest" or "rocky"
#   sex     = "female" or "male"

frog_data <- readr::read_csv("data/frog_habitat_sex.csv")

# 1a. Write the hypotheses.
# H0:
# H1:


# 1b. Contingency table: rows = habitat, columns = sex
frog_table <- table(frog_data$___, frog_data$___)
frog_table

# Proportion of females and males in each habitat (each row adds up to 1)
prop.table(frog_table, margin = 1)

# Stacked bar plot of the proportion of each sex in each habitat.
# HINT: copy the plot in Part B > B1 > 2. Visualise, and change the data
#       (frog_data), x (habitat), fill (sex) and the labels.
#       position = "fill" stacks the bars to a height of 1.
# WRITE YOUR CODE HERE

# In which habitat were males most common?


# 1c. Show the expected counts if H0 were true. Are they all 5 or more?
# HINT: chisq.test(your_table)$expected. See Part B > B1 > 3. Check assumptions.
# WRITE YOUR CODE HERE


# CHECK THIS CODE: chi-square test of independence (one mistake)
# (Hint: what should chisq.test() be given, the raw data or the counts?)
frog_chisq <- chisq.test(frog_data)
frog_chisq
# What was wrong?


# 1d. Complete the results sentence:
# "The sex ratio of captured frogs differed among habitats
#  (chi-square = ___, df = ___, p ___). Males made up ___% of frogs in
#  urban trees, ___% in rocky areas and ___% in forest."


## Question 2: Native plants in invaded grassland (Wilcoxon test) ## ---------

# Variables in invaded.csv (each row is one 1 m2 quadrat):
#   Native_count = number of native plant species (response, y)
#   Group        = "Invaded" or "Uninvaded" (predictor, x)

invaded_data <- readr::read_csv("data/invaded.csv") %>%
  dplyr::mutate(Group = factor(Group))

# 2a. Median and interquartile range of each group
invaded_data %>%
  dplyr::group_by(Group) %>%
  dplyr::summarise(median = ___(Native_count),
                   q1     = quantile(Native_count, ___),   # lower quartile
                   q3     = quantile(Native_count, ___),   # upper quartile
                   n      = dplyr::n())

# Boxplot of Native_count for each Group, with the raw points on top.
# HINT: ggplot2::geom_boxplot() + ggplot2::geom_jitter(). The boxplot in the
#       Week 5 workshop (Part A > 2. Visualise) has the same layout.
# WRITE YOUR CODE HERE


# 2b. CHECK THIS CODE: Wilcoxon rank-sum test (one mistake)
# (Hint: which variable goes on the left of the ~ ?)
invaded_wilcox <- wilcox.test(Group ~ Native_count, data = invaded_data, exact = FALSE)
invaded_wilcox
# What was wrong?


# 2c. Complete the results sentence:
# "Uninvaded quadrats had more native plant species (median = ___) than
#  invaded quadrats (median = ___; Wilcoxon rank-sum test, W = ___, p ___)."
