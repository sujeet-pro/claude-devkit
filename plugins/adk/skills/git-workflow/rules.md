# git-workflow — Hard Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`.

1. **Never commit or push to protected branches** (`main`, `master`, `release/*`, `prod/*`). Always branch off first.
2. **Never force-push** (`--force` / `--force-with-lease`) without an explicit, branch-named confirmation from the user.
3. **Never bypass git hooks** (`--no-verify`). Fix the root cause if a pre-commit or commit-msg hook fails.
4. **Never stage secrets** (`.env`, `.zshenv`, `.creds/`, keys, tokens). Always inspect `git status` and `git diff --cached` before committing.
5. **Confirm before remote writes** (`git push`, `gh pr create`).
6. **Never merge a PR.** Print the PR URL so the human clicks merge.
7. **SSH-only clones** (`git@github.com:<owner>/<repo>.git`) and **`gh` CLI only** for all GitHub interactions.
