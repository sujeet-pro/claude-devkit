#!/usr/bin/env bash

# Setup Cursor configuration (skills are linked via ~/.agents/skills -> ~/.cursor/skills).
setup_cursor() {
  local repo_root="$1"
  local profile="$2"
  local dry_run="${3:-false}"

  log_header "Configuring Cursor"

  local cursor_dir="$HOME/.cursor"
  if [ "$dry_run" != "true" ]; then
    mkdir -p "$cursor_dir/skills"
  fi

  log_success "Cursor skills linked at ~/.cursor/skills (from canonical plugins/adk/skills)"
}
