# pr-review — Review Dimensions

Each applicable dimension runs as an independent parallel pass. Skip a dimension only when clearly inapplicable (and state why).

| Dimension | Subagent | Focus |
|---|---|---|
| `correctness` | `code-reviewer` | Logic bugs, invariants, null/boundary handling, error swallowing, partial-failure states |
| `security` | `security-auditor` | Trust boundaries, authn/authz, IDOR, injection, SSRF, secrets in diff/logs, AWS IAM `*` / SG / S3 / KMS posture |
| `tests` | `test-engineer` (review mode) | Behavior-named coverage: happy + ≥1 boundary + ≥1 error path; avoids brittle/flaky tests |
| `performance` | `code-reviewer` | N+1 queries, hot-path allocations, unbounded loops/payloads, missing indexes, AWS cross-AZ / DynamoDB scan traps |
| `api` | `code-reviewer` | Backward compatibility, schema evolution, versioning, breaking changes disclosed in PR body |
| `concurrency` | `code-reviewer` | Transactions, idempotency keys, race conditions, lock ordering, retry/DLQ safety |
| `observability` | `code-reviewer` | Structured logs (no PII/secrets), metrics, traces, actionable alerts for new critical paths |
| `consistency` | `code-reviewer` | Confirmed deviations from existing local repo patterns (must verify via `Grep` in the worktree) |
| `pre-merge-sanity` | parent / `scout` | Linked GitHub issue satisfaction, generated/lockfile sanity, light/dark diagram readability if diagrams changed |

Minimum mandatory bar for any code-touching PR: **`correctness`**, **`security`**, and **`tests`**.
