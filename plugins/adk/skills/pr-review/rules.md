# pr-review — Hard Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`.

1. **GitHub only, via `gh` CLI only.** Zero MCP dependencies. Reject non-GitHub PR URLs clearly.
2. **SSH-only clones.** Always `git clone git@github.com:<owner>/<repo>.git` — never `https://`.
3. **Read-only detached worktree.** Review inside scratch space (`${TMPDIR:-/tmp}/adk-pr-review/<owner>-<repo>-<n>`); never mutate the user's current working tree or edit the worktree.
4. **Skeptic gate.** Every candidate `blocker`/`critical`/`should` finding MUST survive `skeptic` verification against the worktree before triage or posting.
5. **Confirm before posting.** Always display the planned review event (`APPROVE` | `REQUEST_CHANGES` | `COMMENT`), comment count, and thread actions, and wait for explicit confirmation before calling `gh pr review` / `gh api` / `gh pr comment`. With `--no-post`, never post.
6. **NEVER merge a PR.** Even if asked, print the PR URL and let the human merge it.
