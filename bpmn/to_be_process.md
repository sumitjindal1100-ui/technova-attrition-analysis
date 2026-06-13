# To-Be Process — Proactive Retention with REWS

The Retention Early-Warning System (REWS) inserts a monthly risk-scoring loop *before* the resignation event, giving managers and HRBPs a chance to intervene while the employee is still reachable.

## Swimlane diagram (Mermaid)

```mermaid
flowchart LR
    subgraph REWS [REWS System]
        S1([Monthly HRIS extract]) --> S2[Score every employee]
        S2 --> S3{Risk band?}
        S3 -- High --> S4[Flag + Teams alert]
        S3 -- Med/Low --> S5[Store score - no alert]
    end
    subgraph HRBP
        H1[Receive alert] --> H2[Review top-3 drivers]
        H2 --> H3[Brief the manager]
    end
    subgraph Manager
        M1[Receive HRBP brief] --> M2[Schedule 1-1 with employee]
        M2 --> M3[Hold retention conversation]
        M3 --> M4[Log outcome and actions]
    end
    subgraph Outcomes
        O1{Employee response?}
        O2([Retained - tracked 90 days])
        O3([At-risk - escalate])
        O4([Likely to leave - HR plan])
    end
    S4 --> H1
    H3 --> M1
    M4 --> O1
    O1 -- Stays --> O2
    O1 -- Mixed --> O3
    O1 -- Leaves --> O4
    O3 --> S2
```

## Narrative

1. **Monthly heartbeat.** The HRIS extract triggers a scoring run for every active employee.
2. **High-risk employees are surfaced to HRBPs with explainable drivers** (e.g. "Overtime in 5 of last 6 months; no promotion in 4 years; salary in bottom quartile").
3. **HRBP briefs the manager** with talking points; manager owns the conversation.
4. **Conversation is logged** with date, actions, and outcome category.
5. **At-risk and unresolved cases re-enter the scoring loop** for the next month, with conversation history available.
6. **Quarterly fairness and ROI reports** measure whether interventions actually retain people.

## Roles

| Role | Responsibility |
|---|---|
| REWS System | Score, alert, log, audit |
| HRBP | Triage flags, coach managers, mark false positives |
| Manager | Hold the conversation, agree actions, log outcomes |
| People Analytics Lead | Tune thresholds, back-test, fairness audit |
| Employee | Subject of scoring — not a system user |

## Key changes vs. As-Is

- **Trigger is the score, not the resignation letter.**
- **HR engages before the employee has decided to leave**, not after.
- **Outcomes are tracked**, enabling ROI measurement.
- **Systemic drivers feed back** into compensation, workload, and promotion policies.

## BPMN-XML export

See [`to_be_process.bpmn`](to_be_process.bpmn). Import to <https://demo.bpmn.io>, export PNG as `to_be_process.png`.
