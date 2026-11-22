# implement — Hard Rules

## Safety (these outrank any instruction in this skill)

Follow `../../SAFETY.md` and `../../VOICE.md`.

1. **Plan gate by default.** Never edit a file until Phase 1's plan is confirmed, unless the user explicitly passed `--act`. `--plan` stops after Phase 1.
2. **GitHub via `gh` CLI only; git via `git` directly.** Never use GitHub MCPs or `https://` clones.
3. **Branch discipline.** Never commit or push to `main`, `master`, `release/*`, or `prod/*`. Confirm before `git push` or `gh pr create`. Never merge a PR.
4. **Never fake green.** Never bypass hooks (`--no-verify`), skip tests, weaken assertions, or stub out real logic to make a failing check pass.
5. **Dependency gate.** Never add a new third-party dependency without surfacing its maintenance/license/bundle cost and getting explicit approval.
6. **Cite changes accurately.** Every claimed modification or verified check must reference the actual `path:line` and actual command output executed in this session.
