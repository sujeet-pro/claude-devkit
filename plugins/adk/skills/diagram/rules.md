# diagram — Visual & Readability Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`. Strictly read-only unless explicitly asked to embed in a local markdown file.

## Design Rules

1. **One concept per diagram, ≤15 nodes max.** If a system has >15 nodes, split it cleanly into layered diagrams (e.g., *System Context* + *Write Path Sequence* + *Failure / DLQ Path*) rather than generating an unreadable spiderweb.
2. **Light & dark theme readability.** Avoid hardcoded low-contrast fills or light-only text colors in Mermaid `style`/`classDef` rules. Prefer Mermaid default theme colors or high-contrast border/stroke styles that remain crisp in both GitHub light mode and JetBrains/GitHub dark mode.
3. **Real names only.** Name actual repo modules (`path` verified via `scout`) or concrete AWS services (`ALB`, `ECS Fargate`, `SQS FIFO`, `Aurora PostgreSQL`, `DynamoDB`) — never vague boxes like "Magic Layer" or "Helper".
4. **Label every edge that carries meaning** (protocol, sync vs async, auth/IAM boundary, failure/DLQ arrow).
5. **Format selection**:
   - **Mermaid** (default): docs, ADRs, HLDs, PR bodies, JetBrains IDEs, GitHub.
   - **ASCII**: terminal output, quick Slack/PR sketches, or when `--format ascii` is requested.
6. **Zero invented components.** Mark speculative or proposed components clearly (e.g., dashed edges `-.->` or `[Proposed]`).
