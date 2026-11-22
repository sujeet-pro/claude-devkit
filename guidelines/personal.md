# Personal Environment Guidelines

## Personal Mac Context (Junie CLI, JetBrains IDEs & Warp)
- **Primary Agents**: Junie CLI, JetBrains IDEs (IntelliJ IDEA / WebStorm / PyCharm), and Warp Terminal.
- **Source Maintenance**: `agents-devkit` is maintained and edited from this machine. After modifying skills, agents, or manifests, always run `node scripts/validate-plugin.mjs` before committing.
- **Local Tooling**: OrbStack / Docker Desktop (Personal), `mise` for runtimes (Node >= 20, Python, Go), Ollama for optional local experiments, and personal SSH signing keys.
- **GitHub Hygiene**: Conventional commits, SSH-only clones (`git@github.com:...`), PRs managed via `gh` CLI.
