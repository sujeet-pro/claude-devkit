#!/usr/bin/env bash

# Setup Junie (CLI & JetBrains IDEs) global guidelines.
# Writes both ~/.junie/AGENTS.md (Junie CLI) and ~/.junie/guidelines.md (JetBrains IDE AI Assistant).
setup_junie() {
  local repo_root="$1"
  local profile="$2"
  local dry_run="${3:-false}"

  log_header "Configuring Junie (CLI & JetBrains IDEs)"

  local junie_dir="$HOME/.junie"
  if [ "$dry_run" != "true" ]; then
    mkdir -p "$junie_dir"
  fi

  render_guidelines "$repo_root" "$profile" "$junie_dir/AGENTS.md" "$dry_run"
  render_guidelines "$repo_root" "$profile" "$junie_dir/guidelines.md" "$dry_run"
  log_success "Junie global guidelines configured for both Junie CLI and JetBrains IDEs"
}
