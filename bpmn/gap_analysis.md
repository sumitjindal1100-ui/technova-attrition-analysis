# Gap Analysis — As-Is vs. To-Be

| Dimension | As-Is (today) | To-Be (with REWS) | Gap closed by |
|---|---|---|---|
| **Trigger** | Resignation letter | Monthly risk score | New scoring system (FR-01, FR-02) |
| **Timing** | After decision to leave | Before decision to leave | Monthly cadence; alert on band change (FR-07) |
| **Owner of detection** | Manager, by accident | REWS system | Automated scoring run |
| **Data used** | None — anecdotal | 34 HRIS features + overtime feed | HRIS + time-tracking integration (FR-01) |
| **Action** | Counter-offer or accept | Structured retention conversation | Manager workflow (US-04) |
| **Documentation** | Exit interview only | Conversation log + outcome | Logging UI (FR-08, US-04) |
| **Feedback loop** | None | Outcomes feed retraining | False-positive marking (FR-12, US-06) |
| **Measurement** | None | Precision/recall, ROI cohorts | Back-testing (FR-13, US-10, US-14) |
| **Fairness** | Not assessed | Quarterly bias audit | Fairness report (FR-10, US-07) |
| **Privacy** | N/A | Role-based access, audit log | RBAC (FR-09, US-08, US-09) |

## Process metrics — expected change

| Metric | As-Is | To-Be Target |
|---|---:|---:|
| % attrition detected pre-resignation | 0% | ≥70% |
| Median days from signal → conversation | n/a | ≤14 |
| Annual voluntary attrition | 16.1% | ≤12.0% |
| Documented retention conversations / quarter | ~0 | ≥150 |
| Estimated cost avoided / year | $0 | ~$1.5M (50 retentions × $30K) |

## Implementation gaps (what TechNova must add)

1. **Tooling** — REWS application (FR-01..FR-13).
2. **Data plumbing** — Workday API + time-tracking extract.
3. **Process** — HRBP triage SLA; manager 1:1 retention playbook.
4. **Skills** — Manager training on having retention conversations without making them feel transactional.
5. **Governance** — Fairness committee; quarterly review of false-positive reason codes.
6. **Change management** — Internal comms; works-council consultation in EU.

## Risks introduced by the change

| Risk | Owner | Mitigation |
|---|---|---|
| Employees feel surveilled | CPO / Comms | Transparent FAQ; scores never shown to subject; works-council briefing |
| Managers use scores as performance proxy | HR Ops | Training + access controls; HRBP gating |
| Algorithmic bias | People Analytics | Quarterly fairness audit; drop protected features |
| Alert fatigue | People Analytics | Configurable thresholds (US-11) |
