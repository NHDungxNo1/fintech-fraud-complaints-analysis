# ------------------------------------------------------------
# Step 1: Prepare a small data file for the Shiny app
# Run this AFTER running your Project 1 Rmd chunks (Steps 1-5),
# so the `complaints` data frame (with company_type) exists.
# ------------------------------------------------------------

library(tidyverse)

# Folder that will hold the app (app.R + data file go here)
dir.create("fraud_app", showWarnings = FALSE)

complaints %>%
  filter(company_type != "Other") %>%                       # fintechs + banks only
  mutate(company = if_else(str_detect(company, "Chime"),    # merge the two Chime names
                           "Chime Financial Inc", company),
         response = as.character(response)) %>%
  select(month, company, company_type, fraud_type, response) %>%  # only what the app needs
  write_rds("fraud_app/fraud_data.rds", compress = "gz")

# Check the result
fraud <- read_rds("fraud_app/fraud_data.rds")
glimpse(fraud)
