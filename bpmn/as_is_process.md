# As-Is Process — Reactive Attrition Handling

Today TechNova has **no proactive retention process**. HR engages only after the employee has decided to leave.

## Swimlane diagram (Mermaid)

```mermaid
flowchart LR
    subgraph Employee
        E1([Employee disengages]) --> E2[Decides to leave]
        E2 --> E3[Submits resignation letter]
    end
    subgraph Manager
        M1[Receives resignation] --> M2{Attempt to retain?}
        M2 -- Yes --> M3[Ad-hoc counter-offer]
        M2 -- No --> M4[Accept resignation]
        M3 --> M5{Successful?}
        M5 -- No --> M4
    end
    subgraph HR
        H1[Notified of resignation] --> H2[Schedule exit interview]
        H2 --> H3[Conduct exit interview]
        H3 --> H4[File feedback in HRIS]
        H4 --> H5[Off-board employee]
    end
    E3 --> M1
    M4 --> H1
    M5 -- Yes --> END1([Employee stays - rare])
    H5 --> END2([Employee leaves])
```

## Narrative

1. **Disengagement is invisible.** No system tracks the leading indicators (overtime, low satisfaction, salary, stagnation) until the employee has already mentally checked out.
2. **Resignation triggers everything.** Manager and HR only become aware once a resignation letter is submitted.
3. **Counter-offers are ad-hoc** and often too late — research shows >50% of counter-offered employees leave within 12 months anyway.
4. **Exit interview is the only learning artifact**, and its feedback rarely closes the loop into systemic change.

## Pain points

| # | Pain | Impact |
|---|---|---|
| P1 | No early-warning signal | 100% of attrition is detected post-decision |
| P2 | Manager training varies | Inconsistent retention attempts |
| P3 | HR is reactive, not preventive | Exit interview ≠ retention lever |
| P4 | Feedback does not loop back to operations | Same drivers recur year after year |
| P5 | No measurement of retention ROI | Can't justify retention investments |

## BPMN-XML export

A bpmn.io–compatible XML version is provided as [`as_is_process.bpmn`](as_is_process.bpmn) (import via <https://demo.bpmn.io>, then export PNG and save as `as_is_process.png`).
