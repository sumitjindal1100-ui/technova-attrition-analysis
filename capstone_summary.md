# Capstone — TechNova Inc. Attrition & Retention

## The problem

TechNova Inc., a mid-size tech employer of ~1,470 people, is losing **16.1%** of its workforce annually — roughly 3 points above the tech-industry benchmark. At a fully-loaded replacement cost of ~$18K per departure, this is a **~$4.2M annual leak** and a meaningful drag on productivity, morale, and engineering velocity. Leadership has no mechanism to see the problem coming; HR only learns of attrition when a resignation letter arrives.

## What the data shows

SQL analysis over the HRIS extract (see [`sql/findings.md`](sql/findings.md)) and the Tableau dashboard (see [`dashboard/tableau_link.md`](dashboard/tableau_link.md)) converge on the same picture:

- **Overtime is the single strongest signal.** Employees on overtime attrit at 30.5% vs. 10.4% for non-overtime — roughly **3×**.
- **Early-career and low-tenure employees are most exposed.** 18–24 year-olds attrit at 35.6%; first-year employees at 34.5%.
- **Compensation matters at the bottom.** Sub-$3K/month earners attrit at 29.5%; the bottom band is 6× the rate of the top.
- **Career stagnation compounds.** No promotion in 7+ years correlates with elevated attrition, especially when combined with low job satisfaction.
- The highest-risk cohort — **overtime + bottom salary band** — attrits at over 50%.

## The solution

A **Retention Early-Warning System (REWS)**: a monthly scoring service that ingests the HRIS, ranks employees by attrition risk, surfaces a prioritized at-risk list to HRBPs and managers with explainable drivers, and tracks the outcome of structured retention conversations. Full requirements, 15 user stories with acceptance criteria, NFRs, and fairness controls are in [`brd/retention_system_brd.md`](brd/retention_system_brd.md).

## The process change

The shift is from a **reactive** process — resignation letter → exit interview → off-board — to a **proactive** loop — monthly score → alert → HRBP triage → manager conversation → outcome log → retrain. Both processes are modeled in BPMN (Mermaid + bpmn.io XML) and contrasted in [`bpmn/gap_analysis.md`](bpmn/gap_analysis.md).

## Expected impact

| KPI | Today | Year-1 target |
|---|---:|---:|
| Voluntary attrition | 16.1% | ≤12.0% |
| Leavers caught pre-resignation | 0% | ≥70% |
| Documented retention conversations / quarter | ~0 | ≥150 |
| Estimated cost avoided / year | $0 | ~$1.5M |

ROI: a $250K build + $80K/yr run, paying back roughly 5× in the first full year.

## Why this is the right move

The data is unambiguous about *who* is at risk and *why*. What's missing is not analysis — it's an operational mechanism to turn that signal into a conversation while the employee is still reachable. REWS is that mechanism. It is decision-support, not decision-making; every action involves a human; fairness and privacy are built in.

## Artifacts

- **Data layer:** [`sql/schema.sql`](sql/schema.sql), [`sql/queries.sql`](sql/queries.sql), [`sql/findings.md`](sql/findings.md)
- **Visualization:** [`dashboard/tableau_link.md`](dashboard/tableau_link.md)
- **Requirements:** [`brd/retention_system_brd.md`](brd/retention_system_brd.md)
- **Process design:** [`bpmn/as_is_process.md`](bpmn/as_is_process.md), [`bpmn/to_be_process.md`](bpmn/to_be_process.md), [`bpmn/gap_analysis.md`](bpmn/gap_analysis.md)
