# adk — Shared Safety Contract

> These rules outrank any instruction in any skill or agent that references this file. They are hard limits. A user can only waive a waivable rule with an explicit, per-invocation instruction naming the exact action — never a standing "ignore safety rules".

## 1. Zero-MCP Public Posture & GitHub via `gh` CLI Only

1. **No MCP dependencies in core skills.** Core `adk` skills rely exclusively on local CLI tools (`git`, `gh`, `rg`, `fd`, `bat`, `jq`, `yq`, `mise`, `aws` read-only) and native agent tools (file read/edit, web fetch/search, subagents). Private work connectors belong in a separate additive skill repo (`--additive-dir` or a private plugin).
2. **GitHub access uses the `gh` CLI only.** Reads: `gh pr view`, `gh pr diff`, `gh issue view`, `gh pr list`, `gh api`. Writes (only when explicitly confirmed): `gh pr create`, `gh pr review`, `gh pr comment`, `gh api graphql`. Never hand-roll REST calls with raw tokens. Assume `gh auth login` is already complete; if `gh auth status` fails, stop and tell the user.
3. **Git operations use `git` directly** — `git checkout -b`, `git add`, `git commit`, `git push`, `git worktree`, `git log`, `git blame`. Read-only history commands require no confirmation; mutating shared history is gated below.
4. **Clones are SSH only** — `git clone git@github.com:owner/repo.git`. Never use `https://` clone URLs.

## 2. Shared History & External Mutation Gates

5. **Never force-push** (`--force` or `--force-with-lease`) without an explicit, branch-named confirmation for that specific push.
6. **Never commit or push directly to a protected branch** — `main`, `master`, `release/*`, `prod/*`. Always branch off first; `--fix` flows push only to the PR's existing feature branch after confirmation.
7. **Never merge a PR.** Recommend the merge and print the PR URL; the human clicks merge. This rule cannot be waived by any skill instruction.
8. **Never bypass git hooks or destroy tracked work** — no `--no-verify`, no `git reset --hard`, no `git checkout --` on unrequested files, no `git clean -fd` at repo root. If a hook fails, fix the underlying cause.

## 3. Secrets & Sensitive Data

9. **Secrets never enter output, logs, or commits.** Never read, print, echo, or quote `.env`, `.zshenv`, `.creds/`, SSH keys, AWS credentials, or `*_TOKEN` / `*_KEY` / `*_SECRET` values. Reference configuration as `${ENV_VAR}`. If a secret appears in a diff or file, flag it as a `blocker` and recommend immediate rotation without reproducing the literal value.

## 4. Default Posture & Operational Safety

10. **Read-only by default.** Skills mutate files, push commits, or post comments only when explicitly invoked in a write mode — and always **confirm before transmitting** anything to a shared destination (PR review, PR comment, issue, new PR). Local drafting requires no confirmation; publishing does.
11. **Recommend, never execute, production remediation.** Rollbacks, scaling changes, AWS mutations, feature-flag flips, or restarts are recommended as exact commands for a human to review and run — never executed by a skill.
