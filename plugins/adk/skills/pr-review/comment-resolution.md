# pr-review — Existing Thread Resolution

For every pre-existing review thread on the PR:

1. **Inspect the anchor in the detached worktree** at the current head SHA — never rely solely on commit messages or an author's "fixed" reply.
2. **Classify each thread**:
   - `resolve`: The current code clearly addresses the original concern (cite the updated `path:line`).
   - `reopen`: Marked resolved, or claimed fixed, yet the defect still exists or regressed at `path:line`.
   - `leave-open`: Still unresolved and still valid — do not post a duplicate comment; optionally note it in the summary.
   - `no-action`: Already resolved and confirmed fixed.
3. **Never mutate thread state without confirmation** during Phase 6 (`gh api graphql` `resolveReviewThread` / `unresolveReviewThread`, falling back to a concise status reply if token permissions disallow mutation).
