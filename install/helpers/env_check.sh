#!/usr/bin/env bash

# Environment and prerequisites check
check_prerequisites() {
  log_header "Prerequisites Verification"

  # OS check
  if [[ "$OSTYPE" != "darwin"* ]]; then
    log_warn "This installer is optimized for macOS. Current OS: $OSTYPE"
  else
    log_success "Operating System: macOS"
  fi

  # Homebrew
  if command -v brew >/dev/null 2>&1; then
    log_success "Homebrew installed ($(brew --version | head -n 1))"
  else
    log_warn "Homebrew not found. Some tools might need manual installation."
  fi

  # Git
  if command -v git >/dev/null 2>&1; then
    log_success "Git installed ($(git --version))"
  else
    log_error "Git is required but not installed."
  fi

  # Key CLI helpers
  for tool in rg fd bat gh jq yq mise; do
    if command -v "$tool" >/dev/null 2>&1; then
      log_success "Found CLI tool: $tool"
    else
      log_info "Optional tool '$tool' not found (run mac-setup to install)"
    fi
  done
}
