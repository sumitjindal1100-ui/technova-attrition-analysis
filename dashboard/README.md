# TechNova Attrition Dashboard

> Static charts generated from the raw CSV with [`build_charts.py`](build_charts.py).
> A Tableau Public version is planned — when published, the link will be added below.

## KPI summary

| KPI | Value |
|---|---:|
| Headcount | 1,470 |
| Attrited | 237 |
| Overall attrition rate | **16.12%** |
| Average tenure | 7.01 yrs |
| Overtime attrition rate | **30.53%** |
| Non-overtime attrition rate | 10.44% |
| **Overtime vs non-overtime gap** | **~3×** |

## The headline finding

![Overtime attrition](chart_by_overtime.png)

Overtime employees attrit at nearly **3× the rate** of non-overtime peers. This is the strongest single signal in the dataset and the primary justification for the proposed Retention Early-Warning System (see [`../brd/retention_system_brd.md`](../brd/retention_system_brd.md)).

## By department

![By department](chart_by_department.png)

Sales is the worst-hit department by rate; R&D suffers the most absolute losses given its size.

## By age group

![By age group](chart_by_age_group.png)

Early-career employees (18–24) churn at ~3× the rate of mid-career employees.

## By tenure

![By tenure](chart_by_tenure.png)

First-year attrition is catastrophic — the onboarding / early-tenure experience is the highest-leverage process to fix.

## By job role

![By job role](chart_by_job_role.png)

Sales Representative is the most at-risk role by a wide margin.

## Heatmap: Age × Salary band

![Heatmap age × salary](heatmap_age_salary.png)

The intersection of **young + low-salary** is the highest-risk cohort and the right initial scope for the Early-Warning System.

---

## Reproducing the charts

```bash
pip install pandas matplotlib
python dashboard/build_charts.py
```

The script reads `data/WA_Fn-UseC_-HR-Employee-Attrition.csv` and writes all PNGs into this folder.

## Tableau Public version

_TODO: publish a Tableau Public dashboard with the same KPIs and interactive filters (Gender, OverTime, Department). When live, paste the share URL here._
