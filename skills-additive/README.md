# Additive Skills (Private / Work Extensions)

`agents-devkit` is a **public, zero-MCP Principal Engineer toolkit**. Keep any company-specific skills, internal connectors, or private MCP wrappers out of this public repo and load them via an external additive directory or a separate private Claude plugin.

## Option 1: External Additive Directory (Junie, Cursor, Warp, Local Claude)

Keep your private skills in a separate private repo (e.g., `~/workspace/work-skills/<skill-name>/SKILL.md`) and pass `--additive-dir`:

```bash
./install/install.sh --profile work --additive-dir ~/workspace/work-skills
```

Each additive skill folder needs a `SKILL.md` with valid frontmatter:

```markdown
---
name: my-work-skill
description: Concise trigger description for this internal workflow.
allowed-tools: Read, Grep, Glob, Bash
argument-hint: "<args>"
---

# my-work-skill

Instructions...
```

## Option 2: Separate Private Claude Code Plugin (Recommended for Office Claude)

On your office machine, install public `adk` directly from this marketplace, and register your private work repo as a second Claude marketplace so both plugins coexist cleanly with zero overlap.
