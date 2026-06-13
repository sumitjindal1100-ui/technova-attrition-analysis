# Data

`WA_Fn-UseC_-HR-Employee-Attrition.csv` — the IBM HR Analytics Employee Attrition dataset (1,470 rows, 35 columns).

- **Source:** <https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset>
- **License:** Open Database License (ODbL) — redistribution permitted with attribution.
- **Provenance:** Synthetic data created by IBM data scientists. Re-framed as **TechNova Inc.** for this case study.

Load into Postgres with the DDL in [`../sql/schema.sql`](../sql/schema.sql):

```bash
psql -d technova -f ../sql/schema.sql
psql -d technova -c "\copy employees FROM 'WA_Fn-UseC_-HR-Employee-Attrition.csv' WITH (FORMAT csv, HEADER true);"
```
