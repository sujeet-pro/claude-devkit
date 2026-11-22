# Work Environment Guidelines

## Office System Context (Claude Code, Cursor & Warp)
- **Primary Agents**: Claude Code (with `adk` installed from the `agents-devkit` marketplace), Cursor, and Warp Terminal.
- **Private Work Extensions**: Keep all company-specific connectors, internal MCPs, internal runbooks, and credential scripts strictly in a separate private repository (loaded via a private Claude plugin or `--additive-dir <path>`). Never commit internal URLs, account IDs, or credentials to public `agents-devkit`.
- **Enterprise Cloud & Tooling**: AWS CLI (read-only by default unless explicitly executing approved workflows), Okta/SSO auth, corporate container runtime (Colima / Docker Desktop Corporate), Kubernetes (`kubectl`, `helm`) where applicable.
- **Enterprise Compliance**: Never paste customer PII, internal telemetry, or internal secrets into public repos or unapproved destinations.
