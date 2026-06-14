# TechNova Inc. — Employee Attrition & Retention Analysis

> A Business / Systems Analyst capstone case study.
> Data shows the problem → dashboard visualizes it → BRD defines the solution → BPMN shows the process redesign → executive summary ties it together.

**🔴 Live interactive dashboard:** <https://sumitjindal1100-ui.github.io/technova-attrition-analysis/>

> One of seven projects in my portfolio: <https://sumitjindal1100-ui.github.io/>

**Note:** TechNova Inc. is a fictional company. Data is the public [IBM HR Analytics Employee Attrition dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) (1,470 simulated employees), reframed as TechNova for narrative purposes.

---

## The story in one paragraph

TechNova has a **16.1% annual attrition rate** — about 3 points hot for tech — costing an estimated **$4.2M/year**. SQL analysis identifies overtime, low salary, short tenure, and career stagnation as the dominant drivers, with overtime employees attriting at **3× the rate** of non-overtime peers. Yet TechNova has no proactive process to catch these signals; HR only engages after a resignation letter arrives. This project proposes a **Retention Early-Warning System (REWS)** — a monthly risk-scoring tool that surfaces at-risk employees to HRBPs and managers with explainable drivers, enabling a retention conversation *before* the decision to leave. Expected impact: attrition to ≤12% within 12 months, ~$1.5M cost avoided in year one.

## Repo map

```
technova-attrition-analysis/
├── README.md                           ← you are here
├── capstone_summary.md                 ← executive summary
├── sql/
│   ├── schema.sql                      ← PostgreSQL DDL for the HR dataset
│   ├── queries.sql                     ← 12 analytical queries
│   └── findings.md                     ← results + insights
├── data/
│   └── WA_Fn-UseC_-HR-Employee-Attrition.csv   ← raw Kaggle dataset
├── dashboard/
│   ├── README.md                       ← rendered dashboard with all charts
│   ├── build_charts.py                 ← regenerates PNGs from the CSV
│   ├── chart_*.png / heatmap_*.png     ← chart outputs
│   └── tableau_link.md                 ← Tableau Public placeholder (TODO)
├── brd/
│   └── retention_system_brd.md         ← full BRD + 15 user stories
└── bpmn/
    ├── as_is_process.md / .bpmn        ← reactive process (today)
    ├── to_be_process.md / .bpmn        ← proactive process (with REWS)
    └── gap_analysis.md                 ← side-by-side gap analysis
```

## Phase walkthrough

| Phase | Artifact | What it does |
|---|---|---|
| 2 — SQL analysis | [`sql/`](sql) | Quantifies the problem by dept, age, salary, overtime, tenure |
| 3 — Dashboard | [`dashboard/`](dashboard) | Static charts (matplotlib) of the key findings; Tableau Public version is TODO |
| 4 — BRD + user stories | [`brd/`](brd) | Translates findings into a buildable system spec |
| 5 — BPMN process mapping | [`bpmn/`](bpmn) | Shows the operational change required for the system to land |
| 6 — Capstone | [`capstone_summary.md`](capstone_summary.md) | One-page narrative for execs / interviewers |

## Headline findings

- **Overtime employees attrit at 30.5% vs. 10.4%** for non-overtime — the single strongest signal.
- **First-year attrition is 34.5%** — onboarding/early-tenure is broken.
- **Bottom salary band attrits at 29.5%**, top band at 5.0%.
- **Overtime × low salary** is the highest-priority cohort at >50% attrition.
- **There is no current process** to flag at-risk employees before they resign.

## Producing the deliverables

- **PDF of BRD:** open [`brd/retention_system_brd.md`](brd/retention_system_brd.md) in VS Code with the "Markdown PDF" extension and export, or run:
  `pandoc brd/retention_system_brd.md -o brd/retention_system_brd.pdf`
- **BPMN PNGs:** import `.bpmn` files into <https://demo.bpmn.io>, then File → Export as PNG into `bpmn/as_is_process.png` and `bpmn/to_be_process.png`.
- **Tableau dashboard:** follow the rebuild instructions in [`dashboard/tableau_link.md`](dashboard/tableau_link.md), then paste the share URL there.

## Skills demonstrated

- SQL data analysis (aggregation, segmentation, cohort definitions)
- Dashboard design and KPI selection (Tableau)
- BRD authoring (objectives, scope, FR/NFR, success metrics, risks)
- Agile requirements (user stories with Given/When/Then acceptance criteria)
- BPMN process modeling (As-Is, To-Be, gap analysis)
- Executive communication (1-page capstone summary)
