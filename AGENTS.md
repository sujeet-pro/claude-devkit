# AGENTS.md — Maintaining `agents-devkit`

Guidance for agents and maintainers working inside `agents-devkit`.

`agents-devkit` is a **public, zero-MCP Principal Engineer toolkit** organized as a **Claude Code Plugin Marketplace** (`plugins/adk/`) that also drives **Junie (CLI & JetBrains IDEs)**, **Cursor**, and **Warp** from a single canonical source of truth.

## Repository Layout

```
.claude-plugin/marketplace.json      # Claude Code & Junie CLI marketplace manifest
plugins/adk/                         # Single Source of Truth (plugin: adk)
├── .claude-plugin/plugin.json       # Plugin manifest (zero MCPs)
├── SAFETY.md                        # Shared hard safety contract (gh CLI only, SSH clones, no force/merge, no secrets)
├── VOICE.md                         # Shared Principal Engineer voice, accuracy/citation & visual-first contract
├── agents/                          # Subagents (Haiku scouts/researcher + deep specialists)
└── skills/                          # Canonical skills
    ├── unslop/                      # Humanize writing into Principal Engineer voice
    ├── explain/                     # Deep Why/What/How + 4-perspective stakeholder lens
    ├── sys-design/                  # Real-world AWS HLD/LLD + interactive Socratic/stakeholder sparring
    ├── implement/                   # Haiku-scouted Principal implementation & TDD
    ├── review/                      # Parallel multi-dimension code review + adversarial skeptic
    ├── pr-review/                   # Deep GitHub PR review via gh CLI + detached SSH worktree
    ├── investigate/                 # Read-only blind fan-out RCA + >=2 signals + skeptic
    ├── document/                    # Visual-first Principal docs & ADRs (anti-slop audited)
    ├── diagram/                     # Light/dark readable Mermaid & ASCII diagrams (<=15 nodes)
    ├── git-workflow/                # Safe git + gh CLI workflow
    └── env-check/                   # Read-only macOS & multi-agent health check
guidelines/                          # Composed global guidelines (base.md + personal.md / work.md)
warp/                                # Warp Agent rules & terminal workflows
skills-additive/                     # Optional overlay guide for private/work skills
install/                             # Thin cross-agent installer for Junie, Cursor, Warp & guidelines
scripts/validate-plugin.mjs          # Read-only structural validator (Node >= 20)
```

## Single Source of Truth Architecture

- **Claude Code (Office)**: Installs natively from `.claude-plugin/marketplace.json` -> `plugins/adk` (`/adk:<skill>`). No manual skill symlinks required.
- **Junie CLI & JetBrains IDEs (Personal)**: `./install/install.sh --profile personal` symlinks `plugins/adk/skills/*` -> `~/.agents/skills/` -> `~/.junie/skills/` and renders `~/.junie/AGENTS.md` + `~/.junie/guidelines.md`. Junie CLI can also consume `.claude-plugin/marketplace.json` directly.
- **Cursor & Warp (Both Machines)**: `./install/install.sh` symlinks `~/.agents/skills/` -> `~/.cursor/skills/` and `~/.warp/skills/`, plus installs `~/.warp/rules.md` and `~/.warp/workflows/*.yaml`.
- **Zero MCPs in Public Repo**: Never add `.mcp.json`, internal company URLs, or credential scripts here. GitHub uses `gh` CLI only. Private work connectors belong in an external repo loaded via a private plugin or `--additive-dir`.

## Adding or Updating Skills & Agents

1. Edit or create `plugins/adk/skills/<skill-name>/SKILL.md` (and optional `persona.md`, `workflow.md`, `rules.md`).
2. Ensure YAML frontmatter includes `name: <skill-name>`, non-empty `description`, and `allowed-tools`.
3. Reference `../../SAFETY.md` and `../../VOICE.md` rather than duplicating shared contracts.
4. Use `scout` / `researcher` (`model: haiku`) for parallel read-only scouting and official reference verification.
5. Validate before committing:
   ```bash
   node scripts/validate-plugin.mjs
   ./install/install.sh --dry-run
   ```
