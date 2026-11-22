---
name: env-check
description: >-
  Read-only diagnostic of macOS developer CLI tools (git, gh, rg, fd, bat, jq, yq, mise, aws),
  GitHub CLI authentication, and multi-agent configuration health across Claude Code, Junie
  (CLI & JetBrains IDEs), Cursor, and Warp.
allowed-tools: Bash, Read
argument-hint: "[--verbose]"
---

# env-check — macOS & Multi-Agent Environment Diagnostic

Fast, strictly read-only health check for your personal (Junie + Warp) or office (Claude Code + Cursor + Warp) Mac. Never reads or prints secrets (`../../SAFETY.md`).

## Inspection Checklist

1. **Core CLI Utilities**:
   - `git --version`
   - `gh --version` and `gh auth status` *(confirm auth state only — never print tokens)*
   - `rg --version`, `fd --version`, `bat --version`, `jq --version`, `yq --version`, `mise --version`
   - Optional cloud/container tools: `aws --version`, `docker --version` / `orb version` / `colima version`
2. **Runtimes**:
   - `mise current` (Node >= 20 required for `scripts/validate-plugin.mjs`, Python, Go, etc.)
3. **Multi-Agent Configuration Health**:
   - **Shared hub**: `~/.agents/skills/` (symlink targets resolve cleanly, zero broken links)
   - **Claude Code**: `~/.claude/CLAUDE.md`, installed `adk` marketplace plugin (`claude plugin list` if installed)
   - **Junie (CLI & JetBrains IDEs)**: `~/.junie/skills/`, `~/.junie/AGENTS.md`, `~/.junie/guidelines.md`
   - **Cursor**: `~/.cursor/skills/`
   - **Warp**: `~/.warp/rules.md`, `~/.warp/workflows/`

## Output Shape

- **Overall Status**: `Healthy` | `Partial` | `Action Needed`
- **Compact Status Table**: `Component` | `Status` | `Version / Link Target` | `Action`
- **Next Steps**: Exact commands to fix any missing tool, broken symlink, or `gh auth login` gap (never auto-installs or mutates).
