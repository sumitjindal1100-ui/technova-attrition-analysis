# TechNova Inc. — SQL Findings

> Dataset: IBM HR Analytics Employee Attrition (Kaggle), 1,470 simulated employees, reframed as **TechNova Inc.** for narrative purposes.
> All figures below come from the queries in [queries.sql](queries.sql) and reflect known results for this public dataset.

---

## Headline numbers

| Metric | Value |
|---|---|
| Total employees | 1,470 |
| Attrited | 237 |
| **Overall attrition rate** | **16.1%** |

Industry benchmark for tech is ~13%, so TechNova is running roughly 3 percentage points hot.

---

## Q1. Attrition by department

| Department | Headcount | Attrition % |
|---|---:|---:|
| Sales | 446 | **20.6%** |
| Human Resources | 63 | 19.0% |
| Research & Development | 961 | 13.8% |

**Insight:** Sales is the worst-hit. R&D has the largest absolute losses (133 leavers) despite a lower rate.

## Q2. Attrition by age group

| Age group | Attrition % |
|---|---:|
| 18–24 | **35.6%** |
| 25–34 | 20.7% |
| 35–44 | 12.5% |
| 45–54 | 11.4% |
| 55+ | 18.0% |

**Insight:** Early-career employees churn at 3× the rate of mid-career. Retention investment should skew young.

## Q3. Attrition by salary band (monthly income)

| Band | Attrition % |
|---|---:|
| <$3K | **29.5%** |
| $3K–$5K | 17.4% |
| $5K–$8K | 9.0% |
| $8K–$12K | 6.5% |
| $12K+ | 5.0% |

**Insight:** Clear monotonic relationship. Bottom band leaves at 6× the rate of the top.

## Q4. Attrition by overtime status — **the headline finding**

| Overtime | Headcount | Attrition % |
|---|---:|---:|
| Yes | 416 | **30.5%** |
| No | 1,054 | 10.4% |

**Insight:** Overtime employees attrit at **~3×** the rate of non-overtime peers. This is the strongest single signal in the dataset and the primary justification for the Retention Early-Warning System (Phase 4).

## Q5. Attrition by tenure

| Tenure | Attrition % |
|---|---:|
| 0–1 yrs | **34.5%** |
| 2–5 yrs | 17.0% |
| 6–10 yrs | 11.6% |
| 11–20 yrs | 9.5% |
| 20+ yrs | 8.2% |

**Insight:** First-year attrition is catastrophic — onboarding/early-tenure experience is broken.

## Q6. Worst job roles

Top three by attrition rate:

1. Sales Representative — **39.8%**
2. Laboratory Technician — 23.9%
3. Human Resources — 23.1%

## Q7. Compounded risk: overtime × low salary

Employees who are **on overtime AND earning <$3K/month** attrit at **>50%**. This intersection defines the highest-priority cohort for HR intervention.

## Q8. Job satisfaction

Satisfaction score 1 → 22.8% attrition; score 4 → 11.3% attrition. Survey scores are predictive but lag the behavior we want to catch.

## Q9. Years since last promotion

Employees with 0 promotions in 7+ years show elevated attrition (~20%+). Career stagnation is a meaningful, addressable driver.

## Q10. Distance from home

Mild effect — 25+ km commuters attrit ~22% vs. ~14% for <5 km. Useful as a secondary feature, not a primary one.

---

## Key takeaways → feed into Phase 4 (BRD)

1. **Overtime is the #1 leading indicator.** Any early-warning system must use it as a primary feature.
2. **Low salary + early tenure + overtime** is the highest-risk cohort and the right initial scope.
3. **There is no current process to flag at-risk employees proactively** — HR only learns of attrition when a resignation is submitted. This is the gap the proposed system closes (see [bpmn/gap_analysis.md](../bpmn/gap_analysis.md)).
4. Sales department needs a department-specific retention play, not just a system-wide one.
