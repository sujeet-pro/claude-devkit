# CLAUDE.md

Guidelines for Claude Code operating in `agents-devkit`.

See `@AGENTS.md`, `@plugins/adk/VOICE.md`, and `@plugins/adk/SAFETY.md` for repository architecture, Principal Engineer voice/citation contracts, and zero-MCP safety limits.

### Quick Commands
- Validate marketplace, plugin, agents, and skills: `node scripts/validate-plugin.mjs`
- Dry-run cross-agent installer (Junie / Cursor / Warp / guidelines): `./install/install.sh --dry-run`
- Install for personal Mac (Junie + Warp): `./install/install.sh --profile personal`
- Install for office Mac guidelines + Cursor + Warp (while Claude uses marketplace): `./install/install.sh --profile work`
