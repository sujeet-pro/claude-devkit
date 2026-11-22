# Agents Devkit (`agents-devkit`)

A **public, zero-MCP Principal Engineer toolkit** packaged as a **Claude Code Plugin Marketplace** (`plugins/adk/`) and shared from one Single Source of Truth across **Claude Code**, **Junie (CLI & JetBrains IDEs)**, **Cursor**, and **Warp**.

```mermaid
flowchart LR
    Repo["agents-devkit<br/>(plugins/adk + guidelines + warp)"]
    Repo -->|"Claude Marketplace<br/>(.claude-plugin/marketplace.json)"| Claude["Claude Code (Office)<br/>/adk:* skills + subagents"]
    Repo -->|"./install/install.sh<br/>~/.agents/skills hub"| Junie["Junie CLI & JetBrains IDEs<br/>(Personal)"]
    Repo -->|"~/.agents/skills hub"| Cursor["Cursor (Office)"]
    Repo -->|"~/.warp/ rules + workflows"| Warp["Warp Terminal (Both)"]
    Private["Private Work Skills<br/>(--additive-dir or 2nd plugin)"] -.->|"Overlay"| Claude
    Private -.->|"Overlay"| Cursor
```

## Core Philosophy

- **Principal Engineer Voice (`VOICE.md`)**: Formal yet warm and conversational, light healthy wit where natural, assumes competence (VPs, Directors, Senior+ Engineers), zero AI slop, visual-first (diagrams and tables over walls of text).
- **Accuracy & Official References**: Major claims cite real `path:line`, `gh` URLs, or verified official documentation URLs (AWS docs, RFCs) — zero invented links or quotas.
- **Real-World AWS Grounding**: System design and technical discussions anchor on concrete AWS services, quotas, failure modes, and FinOps cost drivers — never abstract textbook theory.
- **Fast Haiku Scouting + Adversarial Verification**: Read-only `scout` and `researcher` subagents (`model: haiku`) fan out in parallel before deep work; an independent `skeptic` subagent tries to refute candidate review findings, RCA hypotheses, and design assumptions before they reach you.
- **Zero MCPs in Public Repo**: GitHub runs exclusively through the `gh` CLI with SSH-only clones (`SAFETY.md`). Private work connectors live cleanly in your own separate repo (`--additive-dir` or a second Claude marketplace).

---

## Included Skills (`adk`)

| Skill | Command | Purpose |
|---|---|---|
| `unslop` | `/adk:unslop` | Humanize any writing into Principal Engineer voice; strip AI slop, compress prose into visuals/tables, preserve facts & links. |
| `explain` | `/adk:explain` | Deep **Why / What / How** explainer covering all 4 stakeholder lenses (Business/Exec, Product, Eng Leadership, Devs), real AWS examples, visuals & official links. |
| `sys-design` | `/adk:sys-design` | Unified real-world **AWS HLD/LLD** (Senior+, zero code) + interactive interviewer/stakeholder/reviewer sparring with **Resist & Validate** anti-sycophancy. |
| `implement` | `/adk:implement` | Haiku-scouted feature implementation & TDD: challenge -> 2–4 approaches -> confirm -> minimal change + tests -> adversarial self-review. |
| `review` | `/adk:review` | Fast local/PR diff review: parallel single-dimension reviewers + `skeptic` verification -> severity-tiered `path:line` report. |
| `pr-review` | `/adk:pr-review` | Deep GitHub PR review via `gh` CLI + detached read-only SSH worktree, parallel dimensions, thread re-validation, confirmed posting (never merges). |
| `investigate` | `/adk:investigate` | Strictly read-only RCA: pinned time window, blind parallel Haiku scouts, ≥2 independent signals, `skeptic` check, blast-radius-ordered next actions. |
| `document` | `/adk:document` | Concise, visual-first ADRs, exec memos, runbooks, RCAs, migration guides & READMEs — anti-slop audited, cited, never auto-published. |
| `diagram` | `/adk:diagram` | Light/dark-readable Mermaid & ASCII architecture, AWS topology, sequence, state, and ERD diagrams (≤15 nodes per view). |
| `git-workflow` | `/adk:git-workflow` | Conventional commits, branching, safe rebase, and `gh pr create` with hard branch-protection & SSH-only guardrails. |
| `env-check` | `/adk:env-check` | Read-only diagnostic of macOS CLI tools (`git`, `gh`, `rg`, `fd`, `bat`, `jq`, `yq`, `mise`, `aws`) and agent links. |

---

## Setup by Machine

### 1. Office Mac (Claude Code + Cursor + Warp)

**Step A — Install the `adk` plugin directly from the Claude Code Marketplace** (gives you all `/adk:*` skills and custom Haiku/specialist subagents with zero manual symlinking):

```bash
claude plugin marketplace add sujeet-pro/agents-devkit
claude plugin install adk@agents-devkit
```

**Step B — Optional: Render global guidelines, Cursor skills, and Warp configs** (and overlay any private work skills):

```bash
git clone git@github.com:sujeet-pro/agents-devkit.git ~/workspace/agents-devkit
cd ~/workspace/agents-devkit

# Links ~/.agents/skills -> ~/.cursor/skills & ~/.warp/skills, renders ~/.claude/CLAUDE.md, installs Warp rules/workflows
./install/install.sh --profile work

# With private work-specific skills:
./install/install.sh --profile work --additive-dir ~/workspace/work-skills
```

*(By default, `install.sh` does NOT duplicate base skills into `~/.claude/skills` so they don't collide with your Marketplace `/adk:*` commands. Pass `--link-claude-skills` only if you want symlinked Claude skills instead of the Marketplace.)*

### 2. Personal Mac (Junie CLI, JetBrains IDEs & Warp — Repo Maintenance)

```bash
git clone git@github.com:sujeet-pro/agents-devkit.git ~/workspace/agents-devkit
cd ~/workspace/agents-devkit

# Links canonical plugins/adk/skills -> ~/.agents/skills -> ~/.junie/skills & ~/.warp/skills
# Renders ~/.junie/AGENTS.md (Junie CLI) + ~/.junie/guidelines.md (JetBrains IDEs) + Warp rules/workflows
./install/install.sh --profile personal
```

*(Junie CLI also supports connecting `.claude-plugin/marketplace.json` directly.)*

### Installer Options

```
Usage: ./install/install.sh [options]

Options:
  --profile <base|personal|work>          Configuration profile (default: personal)
  --additive-dir <path>                   Path to extra/private work skills
  --target <all|junie|claude|cursor|warp> Specific agent target (default: all)
  --link-claude-skills                    Also symlink base skills into ~/.claude/skills
  --dry-run                               Simulate installation without making changes
  --help, -h                              Show help message
```

---

## Validation & Maintenance

Run from your personal Mac before committing changes:

```bash
node scripts/validate-plugin.mjs
./install/install.sh --dry-run
```
