# document — Artifact Contracts

| Type (`--type`) | Lead With | Ceiling | Must Include | Suggested Local Path |
|---|---|---|---|---|
| `adr` | The decision | 1 page | Status, context, decision drivers, 2–4 options (with why-rejected), consequences, references | `docs/adr/<NNNN>-<slug>.md` |
| `exec-memo` | The decision / ask | 1 screen | TL;DR, options/trade-off table, cost/timeline/risk, recommendation, next step | `docs/memos/<date>-<slug>.md` |
| `design` | Problem + chosen approach | 3 pages | Exec TL;DR, visual topology/sequence, data/API contracts, AWS trade-offs & FinOps, risks, rollout, references | `docs/design/<slug>.md` |
| `runbook` | The symptom | 2 pages | Detection/alarm, fast triage commands, rollback/mitigation steps, escalation path | `docs/runbooks/<service>.md` |
| `rca` | Customer impact | 2 pages | Blameless timeline, detection, mitigation, root cause, contributing factors, 5W action items | `docs/rca/<date>-<slug>.md` |
| `migration` | Who must act + deadline | 2 pages | Before/after visual, step-by-step cutover, verification, rollback, owner | `docs/migrations/<slug>.md` |
| `pr-body` | Risk + blast radius | ½ page | Summary, architectural impact, test plan, breaking changes, rollout/rollback | *(draft output for `gh pr create`)* |
| `readme` | What it does + quickstart | Concise | Prerequisites, install/run/test commands verified against repo, architecture diagram, config table | `README.md` |
