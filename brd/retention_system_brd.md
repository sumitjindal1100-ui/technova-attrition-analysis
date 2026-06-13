# Business Requirements Document
## Employee Retention Early-Warning System (REWS)
**Client:** TechNova Inc. (HR & People Analytics)
**Author:** _<your name>_, Business / Systems Analyst
**Version:** 1.0
**Date:** 2026-06-13

---

## 1. Executive summary

TechNova's annual attrition rate of **16.1%** runs ~3 points above the tech industry benchmark, costing an estimated **$4.2M per year** in replacement, onboarding, and productivity ramp (assuming ~$18K per departure × 237 leavers). Phase 2 SQL analysis identified **overtime, low salary, and short tenure** as the dominant signals — yet TechNova has no process to act on these signals before an employee resigns. Today, HR engages with leavers *after* the resignation letter via an exit interview, which is a learning artifact, not a retention lever.

This BRD proposes the **Retention Early-Warning System (REWS)**: a tool that ingests HR data monthly, scores each employee for attrition risk, and surfaces a prioritized at-risk list to managers and HR Business Partners (HRBPs) so a retention conversation can happen *before* the resignation.

## 2. Business objectives

| # | Objective | Target | Measure |
|---|---|---|---|
| O1 | Reduce voluntary attrition | 16.1% → 12% within 12 months of go-live | HRIS quarterly report |
| O2 | Catch at-risk employees early | ≥70% of eventual leavers flagged ≥60 days before resignation | Back-test on resignation log |
| O3 | Improve manager engagement | ≥80% of flagged employees receive a documented retention conversation within 14 days | REWS audit log |
| O4 | Avoid bias / false alarms | False-positive rate ≤25%; no significant disparate impact by gender or age | Quarterly fairness audit |

## 3. Scope

### In scope
- Monthly risk scoring of all active, non-executive employees (~1,400)
- Dashboard for HRBPs and people-managers
- Email/Teams alerts on newly flagged employees
- Conversation logging and outcome tracking
- Integration (read-only) with the HRIS (Workday) for HR data and the time-tracking system for overtime

### Out of scope (Phase 1)
- Executive / C-suite scoring
- Contractor and intern populations
- Predicting *involuntary* attrition (terminations, RIFs)
- Automated retention actions (e.g. auto-issuing retention bonuses) — humans always in the loop
- Sentiment analysis from email or chat content

## 4. Stakeholders

| Stakeholder | Role | Interest |
|---|---|---|
| Chief People Officer | Executive sponsor | Lower attrition cost, retain talent |
| HR Business Partners | Primary user | Daily/weekly visibility of risk; coach managers |
| People Managers | Secondary user | Act on alerts for their direct reports |
| HRIS team (Workday admins) | Data provider | Stable, governed data feed |
| IT Security & Privacy | Reviewer | Ensure PII handled per policy |
| Legal / Compliance | Reviewer | EEOC, GDPR, fairness |
| Employees | Subjects of scoring | Privacy, dignity, fair treatment |
| Finance | Beneficiary | ROI measurement |

## 5. Assumptions & constraints

- HRIS provides monthly extracts of the 34 fields used in Phase 2 analysis.
- Overtime data exists in the time-tracking system at ≥monthly granularity.
- The model is **decision-support**, not decision-making — every action requires a human.
- Risk scores are not stored on the employee's permanent record.
- Budget cap: $250K Year-1 build, $80K/yr run.

## 6. Functional requirements

| ID | Requirement |
|---|---|
| FR-01 | The system shall ingest a monthly snapshot of employee data from Workday via the existing reporting API. |
| FR-02 | The system shall compute a numerical risk score (0–100) for every active employee monthly. |
| FR-03 | The system shall classify each employee as Low / Medium / High risk based on configurable thresholds. |
| FR-04 | The system shall log every score with a timestamp, the model version used, and the top-3 contributing factors. |
| FR-05 | The system shall present an HRBP dashboard listing all High-risk employees in their assigned business unit. |
| FR-06 | The system shall present each manager with a list restricted to their direct reports only. |
| FR-07 | The system shall send a Teams/email alert when an employee transitions from Low/Medium → High. |
| FR-08 | The system shall allow HRBPs and managers to log retention conversation outcomes against a flagged employee. |
| FR-09 | The system shall enforce role-based access control (employees cannot see their own or others' scores). |
| FR-10 | The system shall provide a quarterly fairness report comparing flag rates across protected classes. |
| FR-11 | The system shall expose an audit log of who viewed which employee's score and when. |
| FR-12 | The system shall allow an HRBP to mark a flag as "false positive" with a reason code, feeding model retraining. |
| FR-13 | The system shall support back-testing: replay historic data and compare flagged-vs-actual leavers. |

## 7. Non-functional requirements

| ID | Requirement |
|---|---|
| NFR-01 | Dashboard loads in <3 seconds at the 95th percentile. |
| NFR-02 | Monthly scoring job completes within 4 hours of HRIS feed arrival. |
| NFR-03 | All employee PII encrypted at rest (AES-256) and in transit (TLS 1.3). |
| NFR-04 | System is available 99.5% during business hours (8am–8pm ET, Mon–Fri). |
| NFR-05 | Audit log retained for 7 years to satisfy compliance. |
| NFR-06 | System is accessible per WCAG 2.1 AA. |

## 8. User stories with acceptance criteria

Format: **Given / When / Then**.

### US-01 — HRBP sees the at-risk list
**As an** HRBP **I want** to see a list of High-risk employees in my business unit **so that** I can prioritize my outreach this week.
- **Given** I am logged in as an HRBP for the Sales BU,
- **When** I open the REWS dashboard,
- **Then** I see all Sales employees with risk score ≥70, sorted descending, with their top-3 risk drivers.

### US-02 — Manager sees only direct reports
**As a** people manager **I want** to see only my direct reports' scores **so that** I respect privacy boundaries.
- **Given** I am a manager with 6 direct reports,
- **When** I open the manager view,
- **Then** I see exactly those 6 employees and no one else, even if I have skip-level reports.

### US-03 — Real-time alerting on risk escalation
**As an** HRBP **I want** an alert when an employee newly enters High risk **so that** I don't miss a transition between monthly reviews.
- **Given** Employee E moves from Medium to High in the latest scoring run,
- **When** the scoring job completes,
- **Then** I receive a Teams message and email within 15 minutes containing E's name, score, and top drivers.

### US-04 — Log a retention conversation
**As a** manager **I want** to log the outcome of a retention conversation **so that** HR can track interventions.
- **Given** I had a 1:1 with a flagged report,
- **When** I open their record and click "Log conversation",
- **Then** I can enter date, summary, agreed actions, and an outcome category (Retained / At-risk / Likely to leave); the entry is saved with my user id and timestamp.

### US-05 — Risk score explainability
**As an** HRBP **I want** to see *why* an employee is flagged **so that** I can have an informed conversation.
- **Given** an employee has score = 82,
- **When** I click their row,
- **Then** I see the top-3 contributing features in plain language (e.g. "Overtime in 5 of last 6 months", "No promotion in 4 years", "Salary in bottom quartile for role").

### US-06 — Mark false positive
**As an** HRBP **I want** to mark a flag as a false positive **so that** the model improves over time.
- **Given** I judge a flag to be unjustified,
- **When** I click "Mark false positive" and select a reason code,
- **Then** the flag is suppressed for that employee for 90 days and the event is recorded for the next retraining cycle.

### US-07 — Bias / fairness report
**As a** compliance officer **I want** a quarterly fairness report **so that** I can verify the system is not creating disparate impact.
- **Given** the end of a quarter,
- **When** I open the fairness tab,
- **Then** I see flag-rate breakdowns by gender, age band, and ethnicity with statistical-significance markers.

### US-08 — Employee privacy controls
**As an** employee **I want** assurance my score is not visible to me or to peers **so that** the system does not damage trust.
- **Given** I am a regular employee logging into any TechNova system,
- **When** I attempt to access REWS,
- **Then** I receive an "Access denied" page and the attempt is logged.

### US-09 — Audit trail of access
**As an** internal auditor **I want** an audit log of who viewed which employee record **so that** access is accountable.
- **Given** an HRBP opens employee E's detail view,
- **When** the page loads,
- **Then** an audit record is written with viewer id, employee id, timestamp, and reason (if entered).

### US-10 — Back-testing the model
**As a** people analytics lead **I want** to back-test the model on the prior year **so that** I can quantify its precision and recall.
- **Given** I select a historical month,
- **When** I run "Back-test",
- **Then** I see precision, recall, and a confusion matrix using actual resignations as ground truth.

### US-11 — Configurable risk thresholds
**As a** people analytics lead **I want** to adjust the Low / Medium / High thresholds **so that** I can tune alert volume.
- **Given** thresholds are currently 40 / 70,
- **When** I change them to 50 / 75 and save,
- **Then** the next scoring run uses the new bands and an audit entry records who changed them.

### US-12 — Department drill-down
**As a** CPO **I want** to see attrition risk aggregated by department **so that** I can have executive-level conversations.
- **Given** I am on the executive dashboard,
- **When** I view the department panel,
- **Then** I see headcount, % High-risk, and trailing-6-month trend per department.

### US-13 — Export to CSV
**As an** HRBP **I want** to export my at-risk list to CSV **so that** I can share it with my manager offline.
- **Given** I have a filtered list on screen,
- **When** I click "Export",
- **Then** I receive a CSV with the visible columns and the export event is logged.

### US-14 — Cohort comparison
**As a** people analytics lead **I want** to compare retention outcomes for flagged-and-engaged vs. flagged-and-not-engaged employees **so that** I can measure ROI of interventions.
- **Given** at least 90 days of conversation-log history exists,
- **When** I open the ROI tab,
- **Then** I see retention rates for the two cohorts with a chi-squared significance indicator.

### US-15 — Model version transparency
**As an** auditor **I want** every score tied to a model version **so that** historical decisions are reproducible.
- **Given** a score row from any prior month,
- **When** I inspect it,
- **Then** I see the model version, training date, and feature list used.

## 9. Success metrics

- Attrition rate at Month-12 ≤ 12.0%
- ≥70% precision and ≥60% recall on the High-risk band (back-tested)
- ≥80% of flagged employees receive a documented conversation within 14 days
- Zero compliance incidents related to disparate impact

## 10. Risks & mitigations

| Risk | Mitigation |
|---|---|
| Managers use scores punitively | Training + access controls; scores never shown to employees; HRBP gating |
| Model encodes bias | Quarterly fairness audit; reason codes on false positives; protected-class drop from features |
| "Surveillance" backlash | Transparent FAQ to all employees; works-council briefing; clearly state human-in-the-loop |
| HRIS feed breaks | Monitoring; fallback to previous month's score with stale-flag |
| Low manager adoption | Embed in existing 1:1 cadence; CPO sponsorship; success-story communications |

## 11. Dependencies

- Workday HRIS reporting API access (HRIS team)
- Time-tracking system extract (IT)
- Teams app registration (IT/Security)
- Legal sign-off on fairness controls
- Works-council consultation (EU employees)

## 12. Approvals

| Name | Role | Signature | Date |
|---|---|---|---|
|  | Chief People Officer |  |  |
|  | Head of HR Business Partners |  |  |
|  | CIO |  |  |
|  | DPO / Legal |  |  |
