# Tableau Public version (planned)

> The committed dashboard lives in [`README.md`](README.md) (static charts generated from the CSV).
> This file tracks the Tableau Public version, which is still TODO.

**Live dashboard:** _<add Tableau Public URL after publishing>_

## What's in the dashboard

### KPI cards (top row)
- Overall attrition rate (16.1%)
- Headcount (1,470)
- Average tenure (years at company)
- Overtime attrition rate vs. non-overtime (the headline gap)

### Charts
- **Bar — Attrition rate by department** (Sales / HR / R&D)
- **Bar — Attrition rate by job role** (sorted desc, highlights Sales Rep at top)
- **Heatmap — Age group × Salary band**, colored by attrition rate
- **Line — Attrition rate by tenure band** (shows year-1 cliff)
- **Stacked bar — Overtime Yes/No** within each department

### Filters
- Gender
- Overtime
- Department
- Education field

## How to rebuild

1. Download the IBM HR Analytics dataset: <https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset>
2. Open Tableau Public Desktop → Connect → Text file → select the CSV.
3. Create calculated field `Attrition Flag = IF [Attrition] = 'Yes' THEN 1 ELSE 0 END`, then `Attrition Rate = AVG([Attrition Flag])`.
4. Build the sheets above; combine into a single dashboard with the four filters in the right rail.
5. File → Save to Tableau Public → copy the share link and paste it at the top of this file.

## Screenshot

_Place `dashboard_screenshot.png` in this folder and it'll render below:_

![TechNova Attrition Dashboard](dashboard_screenshot.png)
