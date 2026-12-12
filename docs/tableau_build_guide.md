# Tableau Public Dashboard: Build Guide

This guide rebuilds the fraud analysis as a Tableau Public dashboard. It takes about 2–3 hours the first time.

## 0. Get the data and the tool
1. In RStudio, run the report's data-prep chunks (Steps 1–5), then run `analysis/export_for_tableau.R`. This creates `tableau/fraud_complaints_tableau.csv`.
2. Create a free account at **public.tableau.com**. Build the dashboard either with **Tableau Public Desktop** (free download) or in the browser (**Create → Web Authoring**).
3. **Connect → Text file**, and choose the CSV. On the data tab, check the column types:
   - `month` and `date_received` should be **Date**.
   - `is_fraud`, `monetary_relief`, and `timely` should be **Boolean**.

## 1. Calculated fields (Analysis → Create Calculated Field)
| Name | Formula |
|---|---|
| Complaints | `COUNT([Complaint Id])` |
| Fraud Share | `SUM(IIF([Is Fraud], 1, 0)) / COUNT([Complaint Id])` |
| Relief Rate | `SUM(IIF([Monetary Relief], 1, 0)) / COUNT([Complaint Id])` |

Format **Fraud Share** and **Relief Rate** as percentages with 1 decimal place.

## 2. Sheets

**Sheet 1: Fraud share by company type**
- Columns: `Company Type`. Rows: `Fraud Share`. Color: `Company Type`.
- Turn on labels. Check that the numbers match the report: **~36% fintech vs. ~13% bank**.

**Sheet 2: Monthly fraud complaints (COVID trend)**
- Filter: `Is Fraud` = True.
- Columns: `Month`, set to **continuous month** (green pill). Rows: `Complaints`. Color: `Company Type`.
- Add an annotation at March 2020: right-click the chart → **Annotate → Point** → "COVID-19 begins".

**Sheet 3: Monetary relief heatmap**
- Rows: `Company Type`. Columns: `Fraud Type`.
- Marks: **Square**. Color: `Relief Rate`. Label: `Relief Rate`.
- Check: bank scams **8.2%** vs. bank unauthorized **28.4%**.

**Sheet 4: Fraud share by company**
- Rows: `Company`. Columns: `Fraud Share`. Color: `Company Type`. Sort descending.
- Check: Block (Cash App) about **55.8%** at the top, and every fintech above every bank.

## 3. Dashboard
1. **New Dashboard**, size **Automatic**.
2. Layout:
   - Title across the top: "When Scammers Strike: Fraud Complaints, Fintechs vs. Banks (CFPB, 2018–2021)".
   - Top row: Sheet 1 and Sheet 3.
   - Middle: Sheet 2.
   - Bottom: Sheet 4.
3. Add filters for `Period` and `Product`: on a sheet, click the filter's ▼ → **Apply to Worksheets → All Using This Data Source**.
4. Add a text box at the bottom with the source and one line on the key finding.

## 4. Publish
1. **File → Save to Tableau Public**. Name it "Fintech vs Bank Fraud Complaints".
2. Copy the public link.
3. Add it to the repo README, under the "Tableau dashboard" heading.
4. Add it to the fraud project line on your resume.

## Interview talking points
- **Why shares instead of counts:** banks have about 5× more complaints overall, so raw counts would make banks look worse.
- **Why per-month averages for the COVID comparison:** the "before" period (22 months) is longer than the "after" period (14 months).
- **How "fraud" was defined:** with regex on consumer-chosen issue labels. Name the limitation: some scams may be labeled as unauthorized transactions, and the reverse.
