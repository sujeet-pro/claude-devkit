#!/usr/bin/env bash

# Setup Warp Agent rules & Terminal workflows
setup_warp() {
  local repo_root="$1"
  local profile="$2"
  local dry_run="${3:-false}"

  log_header "Configuring Warp Agent & Workflows"

  local warp_dir="$HOME/.warp"
  local warp_workflows_dir="$warp_dir/workflows"
  if [ "$dry_run" != "true" ]; then
    mkdir -p "$warp_dir" "$warp_workflows_dir"
  fi

  # Link Warp rules
  safe_symlink "$repo_root/warp/rules.md" "$warp_dir/rules.md" "$dry_run"

  # Link Warp Workflows
  for workflow in "$repo_root/warp/workflows"/*.yaml; do
    if [ -f "$workflow" ]; then
      local workflow_name
      workflow_name="$(basename "$workflow")"
      safe_symlink "$workflow" "$warp_workflows_dir/$workflow_name" "$dry_run"
    fi
  done
  log_success "Warp workflows and agent rules installed"
}
