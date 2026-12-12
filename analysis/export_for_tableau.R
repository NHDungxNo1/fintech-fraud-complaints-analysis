# ------------------------------------------------------------
# Export a Tableau-ready CSV of fintech vs. bank complaints
# Run this AFTER the report's data-prep chunks (Steps 1-5),
# so the `complaints` data frame (with company_type) exists.
# ------------------------------------------------------------

library(tidyverse)

dir.create("tableau", showWarnings = FALSE)

tableau_data <- complaints %>%
  filter(company_type != "Other") %>%                          # fintechs + banks only
  mutate(
    company         = if_else(str_detect(company, "Chime"),     # merge the two Chime names
                              "Chime Financial Inc", company),
    product         = as.character(product),
    response        = as.character(response),
    is_fraud        = fraud_type != "Not fraud",                 # TRUE for scams + unauthorized
    monetary_relief = response == "Closed with monetary relief"
  ) %>%
  select(complaint_id = id, date_received, month, period,
         company, company_type, product, fraud_type, is_fraud,
         response, monetary_relief, timely, state)

write_csv(tableau_data, "tableau/fraud_complaints_tableau.csv")

# Quick checks: row count and the headline numbers the dashboard should reproduce
nrow(tableau_data)
tableau_data %>%
  group_by(company_type) %>%
  summarise(complaints  = n(),
            fraud_share = mean(is_fraud))           # expect ~36% fintech, ~13% bank
