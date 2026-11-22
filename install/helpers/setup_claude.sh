#!/usr/bin/env bash

# Setup Claude Code global guidelines.
# Note: Skills and subagents are installed natively via the Claude Code marketplace
# (`claude plugin marketplace add sujeet-pro/agents-devkit && claude plugin install adk@agents-devkit`).
setup_claude() {
  local repo_root="$1"
  local profile="$2"
  local dry_run="${3:-false}"

  log_header "Configuring Claude Code"

  local claude_dir="$HOME/.claude"
  if [ "$dry_run" != "true" ]; then
    mkdir -p "$claude_dir"
  fi

  render_guidelines "$repo_root" "$profile" "$claude_dir/CLAUDE.md" "$dry_run"
  log_info "Install plugin via Claude marketplace: claude plugin marketplace add sujeet-pro/agents-devkit && claude plugin install adk@agents-devkit"
}
