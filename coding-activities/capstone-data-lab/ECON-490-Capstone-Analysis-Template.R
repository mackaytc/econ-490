################################################################################
# ECON 490 Capstone Data Lab: Analysis Script Template
################################################################################

# Use this script to analyze your capstone working data set. This script should
# load the working data set that your cleaning script saves. It should then
# produce the figure and the regression output for your Word document.

# RULE: Do not load raw data in this script. Do not clean data in this script.
# Put all of that code in your cleaning script. Your cleaning script must end
# with saveRDS(), which saves your working data set as an .Rds file.

# I will run this script with your .Rds file. Make sure it runs from top to
# bottom without errors.

# SUBMISSION: Submit four files to Canvas before the end of class:

#   1) Your data cleaning script (.R)
#   2) This analysis script (.R)
#   3) Your working data set (.Rds)
#   4) A Word document with your interpretation, tables, and figure

# NOTE: You do NOT need to submit your raw data.

# GOAL: Fill in the information below.

#   Name:
#   Research question:
#   Outcome variable (Y):
#   Main explanatory variable (X):
#   Unit of observation (what is one row of your working data set?):



################################################################################
# Setup
################################################################################

# If you have not installed the estimatr package, uncomment the line below and
# run it once:

# install.packages("estimatr")

library(tidyverse)
library(estimatr)

# FOLDER STRUCTURE: Keep your code and your data in one folder. Put the path to
# that folder in setwd() below. Then R can find your .Rds file with only its
# file name.

# You can use subfolders if you want (for example, a "data" folder). If you do,
# write the path from your main folder: readRDS("data/my-data.Rds").

# NOTE: On Windows, use forward slashes in the path: "C:/Users/..."

setwd("WRITE YOUR FOLDER PATH HERE")

# GOAL: Load the working data set that your cleaning script saved.

working.data <- readRDS("WRITE YOUR FILE NAME HERE.Rds")

# If your project has more than one working data set, load each .Rds file here.
# Give each one a different name.

# Check that the data loaded correctly. Look at the number of rows and the
# variable names. Make sure the number of rows matches your cleaning script.

nrow(working.data)
glimpse(working.data)



################################################################################
# Part 1: Summary Statistics
################################################################################

# GOAL: Calculate summary statistics for your key analysis variables. Include
# your outcome variable and your main explanatory variable. You do not need to
# include all of your control variables.

# Use summarize() to calculate the mean and the standard deviation of each key
# variable. Use n() to count the rows. See the Week 8 Data Lab script for
# example code.



# NEXT STEPS: Copy the numbers into a table in Word. Put the variables in rows.
# Use plain-English variable names. Round to 3 decimals or fewer. You do not
# need to make the table in R (i.e., you can create it by hand in Word). I just
# need to see the R output below that you copied the numbers from.



################################################################################
# Part 2: Figure
################################################################################

# GOAL: Make one figure that shows the distribution of one or more of your key
# analysis variables. A histogram or a density plot works for one variable. A
# scatter plot works for two variables.

# Use ggplot() and labs() to add plain-English axis labels and a source note.
# Do not use R variable names in the labels. Use ggsave() to save the figure as
# a .png file in your working directory.



# NEXT STEPS: Copy the figure into Word. Add a title and notes below the figure.
# The notes must name the data source and say what one row of the data is.



################################################################################
# Part 3: Regressions
################################################################################

# GOAL: Estimate your main regression(s) with lm_robust(). Choose one of the two
# options below.

# OPTION 1: One table that adds controls. Start with Y on X only. Then add
# control variables in one or more steps. Save each regression with its own
# name (model.1, model.2, ...). Each regression is one column in your table.

# OPTION 2: Two regressions. Use two different outcome variables, or add an
# interaction term, or compare two samples. Save each regression with its own
# name. You can put both in one table with clear column labels.

# NOTE: If one row of your data is a place and a year, use fixed effects. See
# the Week 8 Inference Basics slides for the lm_robust() syntax.



# Use summary() to see the results of each regression. Use model.1$nobs to get
# the number of observations in a regression.



# NEXT STEPS: Make the regression table in Word. Follow the Capstone Sample
# Tables handout. Put the standard error in parentheses below each coefficient.
# Add rows for the controls, the number of observations, and the mean of the
# outcome. Add a title and notes. Do not paste screenshots of R output.



################################################################################
# Part 4: Interpretation
################################################################################

# Page 1 of your Word document must have the following:

#   1) The regression equation for each table of regression output.
#   2) An explanation of each regression in your own words.
#   3) An interpretation of the p-value for your main coefficient. Is the
#      estimate statistically significant? Is it large in practical or economic
#      terms? Use the Week 8 Inference Basics slides as a guide.
#   4) OPTION 1 ONLY: Did the main coefficient change when you added controls?
#      What does this tell you about omitted variable bias?

# Write all text in your own words.



################################################################################
# Before You Submit
################################################################################

# Run this script from top to bottom. Make sure there are no errors.

# Check your Word document for each of the following:
#   - Plain-English variable names everywhere (no R variable names).
#   - A title and notes for each table and figure.
#   - Standard errors in parentheses below each coefficient.
#   - Numbers rounded to 3 decimals or fewer.

# Then submit your two R scripts, your .Rds file, and your Word document to
# Canvas.
