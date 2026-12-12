# When Scammers Strike: Fraud Complaints Against Fintechs vs. Banks

Risk analysis of **1M+ CFPB consumer complaints** (May 2018 – Apr 2021) comparing fraud exposure and victim reimbursement at fintech payment apps (PayPal, Cash App, Coinbase, Chime) and large traditional banks. Built in **R** (tidyverse, ggplot2), with a deployed **R Shiny** dashboard and a **Tableau Public** dashboard.

**Tools:** R · tidyverse · ggplot2 · Shiny · Plotly · Tableau Public

## Key findings
| Question | Finding |
|---|---|
| Do fintechs get more fraud complaints? | **36%** of fintech complaints involve fraud vs. **13%** at banks, about **3× as likely** |
| Do fraud victims get money back? | At banks, **scam victims got monetary relief 8.2%** of the time vs. **28.4%** for unauthorized transactions |
| Did COVID-19 change fraud trends? | Avg. monthly fintech fraud complaints rose **180%** after March 2020 vs. **48%** at banks |
| Is it driven by one company? | No. **Every fintech had a higher fraud share than every bank** (Cash App highest at 55.8%) |

## Policy recommendation
The largest consumer-protection gap is **authorized-payment scams**: victims who were tricked into sending money themselves are the least likely to be reimbursed, especially at banks (8.2%). Possible responses:
- **Risk-based friction:** add warnings or delays for first-time, high-value transfers to new recipients, where scams typically happen.
- **Scam reimbursement policies:** treat authorized push-payment fraud closer to unauthorized fraud, as some regulators have started to require.
- **Monitoring:** track fraud share and relief rate by company and month as standing risk metrics, so spikes like the 2020 surge show up early.

## Data flow

```mermaid
flowchart TD
    A["CFPB Consumer Complaint Database<br/>Export 2: 1,041,632 rows, 16 columns"] --> B["Filter to 2 products<br/>Checking/savings + money transfer<br/>91,343 rows"]
    B --> C["Select & rename 13 columns<br/>Convert types"]
    C --> D["Handle missing values<br/>Keep rows, add has_narrative flag"]
    D --> E["Feature engineering<br/>fraud_type via regex: Scam / Unauthorized / Not fraud<br/>month, COVID period, response_delay"]
    L["Company lookup table<br/>638 companies → Fintech / Bank / Other"] --> F
    E --> F["left_join company type"]
    F --> G{"Data quality checks<br/>Duplicate IDs: 0<br/>Negative delays: 0<br/>Extreme delays: flagged"}
    G --> H["Summary tables<br/>monthly, company_summary"]
    H --> R["R Markdown report<br/>4 research questions, 4 chart types"]
    G --> S["prep_data.R → fraud_data.rds"]
    S --> APP["R Shiny dashboard<br/>95% CIs + two-proportion tests<br/>shinyapps.io"]
    G --> T["export_for_tableau.R → CSV"]
    T --> TAB["Tableau Public dashboard"]
```

## Dashboards
- **Tableau dashboard:** *link coming soon*
- **R Shiny app:** [nhdungxno1.shinyapps.io/fraud-complaints-explorer](https://nhdungxno1.shinyapps.io/fraud-complaints-explorer/)

## Repository
| Path | Contents |
|---|---|
| `analysis/fraud_report.Rmd` | Full analysis: cleaning, 4 research questions, charts, conclusions |
| `analysis/prep_data.R` | Builds the compact dataset for the Shiny app |
| `analysis/export_for_tableau.R` | Exports a Tableau-ready CSV (fintech + bank complaints) |
| `docs/tableau_build_guide.md` | Step-by-step guide to the Tableau dashboard |

## Method notes
- **Fraud definition:** the dataset has no fraud field. Complaints were classified with regex on issue and sub-issue labels: "fraud/scam" → **Scam** (consumer authorized the payment), "unauthorized / not authorized" → **Unauthorized**.
- **Shares, not counts:** banks have about 5× more complaints, so groups are compared on the share of complaints that are fraud.
- **Per-month averages** are used for the before/after COVID comparison, because the periods differ in length (22 vs. 14 months).
- Companies with fewer than 100 complaints are excluded from company-level comparisons.

## Limitations
- Complaints are voluntary and self-categorized, so they don't represent all customers, and some scams may be labeled as unauthorized transactions.
- The fintech group has only 4 companies and is dominated by PayPal and Cash App.
- Counts aren't adjusted for customer base size. The data ends in April 2021.

## Reproduce
1. Download the CFPB export (see Data source) into `analysis/`.
2. Knit `analysis/fraud_report.Rmd` in RStudio.
3. Optional: run `prep_data.R` (Shiny data) or `export_for_tableau.R` (Tableau CSV) afterward.

## Data source
Consumer Financial Protection Bureau, [Consumer Complaint Database archive](https://www.consumerfinance.gov/foia-requests/foia-electronic-reading-room/cfpb-consumer-complaint-database-narratives-archive/). The raw export isn't included in this repo because of its size. Download `CCDB_Export_2_May_2018_through_April_2021.zip` from that page to reproduce the analysis.
