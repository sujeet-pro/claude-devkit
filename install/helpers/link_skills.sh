#!/usr/bin/env bash

# Link canonical skills from plugins/adk/skills/ (Single Source of Truth) into ~/.agents/skills
# and symlink to Junie, Cursor, Warp (and optionally Claude Code when --link-claude-skills is set).
link_skills() {
  local repo_root="$1"
  local additive_dir="$2"
  local dry_run="${3:-false}"
  local target="${4:-all}"
  local link_claude_skills="${5:-false}"

  log_header "Linking Agent Skills (Single Source: plugins/adk/skills)"

  local base_skills_dir="$repo_root/plugins/adk/skills"
  local target_agents_dir="$HOME/.agents/skills"
  local target_junie_dir="$HOME/.junie/skills"
  local target_cursor_dir="$HOME/.cursor/skills"
  local target_warp_dir="$HOME/.warp/skills"
  local target_claude_dir="$HOME/.claude/skills"

  if [ ! -d "$base_skills_dir" ]; then
    log_error "Canonical skills directory not found: $base_skills_dir"
    exit 1
  fi

  if [ "$dry_run" != "true" ]; then
    mkdir -p "$target_agents_dir"
  fi

  # 1. Canonical public skills from plugins/adk/skills/
  for skill_path in "$base_skills_dir"/*; do
    if [ -d "$skill_path" ] && [ -f "$skill_path/SKILL.md" ]; then
      local skill_name
      skill_name="$(basename "$skill_path")"
      log_info "Registering skill: $skill_name"

      # Universal .agents hub (natively read by Junie CLI & cross-agent tools)
      safe_symlink "$skill_path" "$target_agents_dir/$skill_name" "$dry_run"

      # Junie CLI & JetBrains IDEs
      if [[ "$target" == "all" || "$target" == "junie" ]]; then
        safe_symlink "$target_agents_dir/$skill_name" "$target_junie_dir/$skill_name" "$dry_run"
      fi

      # Cursor
      if [[ "$target" == "all" || "$target" == "cursor" ]]; then
        safe_symlink "$target_agents_dir/$skill_name" "$target_cursor_dir/$skill_name" "$dry_run"
      fi

      # Warp Agent
      if [[ "$target" == "all" || "$target" == "warp" ]]; then
        safe_symlink "$target_agents_dir/$skill_name" "$target_warp_dir/$skill_name" "$dry_run"
      fi

      # Claude Code: by default uses the marketplace plugin (zero duplicates).
      # Only symlink base skills into ~/.claude/skills when explicitly requested.
      if [[ "$link_claude_skills" == "true" && ( "$target" == "all" || "$target" == "claude" ) ]]; then
        safe_symlink "$target_agents_dir/$skill_name" "$target_claude_dir/$skill_name" "$dry_run"
      fi
    fi
  done

  # 2. Additive / private work skills (--additive-dir or repo skills-additive/)
  local effective_additive_dir=""
  if [ -n "$additive_dir" ] && [ -d "$additive_dir" ]; then
    effective_additive_dir="$additive_dir"
  elif [ -d "$repo_root/skills-additive" ]; then
    effective_additive_dir="$repo_root/skills-additive"
  fi

  if [ -n "$effective_additive_dir" ]; then
    for skill_path in "$effective_additive_dir"/*; do
      if [ -d "$skill_path" ] && [ -f "$skill_path/SKILL.md" ]; then
        local skill_name
        skill_name="$(basename "$skill_path")"
        log_info "Registering additive skill: $skill_name"

        safe_symlink "$skill_path" "$target_agents_dir/$skill_name" "$dry_run"

        if [[ "$target" == "all" || "$target" == "junie" ]]; then
          safe_symlink "$target_agents_dir/$skill_name" "$target_junie_dir/$skill_name" "$dry_run"
        fi
        if [[ "$target" == "all" || "$target" == "cursor" ]]; then
          safe_symlink "$target_agents_dir/$skill_name" "$target_cursor_dir/$skill_name" "$dry_run"
        fi
        if [[ "$target" == "all" || "$target" == "warp" ]]; then
          safe_symlink "$target_agents_dir/$skill_name" "$target_warp_dir/$skill_name" "$dry_run"
        fi
        if [[ "$target" == "all" || "$target" == "claude" ]]; then
          safe_symlink "$target_agents_dir/$skill_name" "$target_claude_dir/$skill_name" "$dry_run"
        fi
      fi
    done
  fi
}
