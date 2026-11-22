#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$INSTALL_DIR/.." && pwd)"

# Default parameters
PROFILE="personal"
ADDITIVE_DIR=""
DRY_RUN=false
TARGET="all"
LINK_CLAUDE_SKILLS=false

# Load helpers
source "$INSTALL_DIR/helpers/utils.sh"
source "$INSTALL_DIR/helpers/env_check.sh"
source "$INSTALL_DIR/helpers/link_skills.sh"
source "$INSTALL_DIR/helpers/setup_claude.sh"
source "$INSTALL_DIR/helpers/setup_junie.sh"
source "$INSTALL_DIR/helpers/setup_cursor.sh"
source "$INSTALL_DIR/helpers/setup_warp.sh"

# Parse CLI arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    --profile)
      PROFILE="$2"
      shift 2
      ;;
    --additive-dir)
      ADDITIVE_DIR="$2"
      shift 2
      ;;
    --target)
      TARGET="$2"
      shift 2
      ;;
    --link-claude-skills)
      LINK_CLAUDE_SKILLS=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --help|-h)
      echo "Agents Devkit Installer (Zero-MCP Principal Engineer Toolkit)"
      echo ""
      echo "Usage: ./install/install.sh [options]"
      echo ""
      echo "Options:"
      echo "  --profile <base|personal|work>          Configuration profile (default: personal)"
      echo "  --additive-dir <path>                   Path to extra/private work skills"
      echo "  --target <all|junie|claude|cursor|warp> Specific agent target (default: all)"
      echo "  --link-claude-skills                    Also symlink base skills into ~/.claude/skills"
      echo "                                          (omit when installing adk via Claude Marketplace)"
      echo "  --dry-run                               Simulate installation without making changes"
      echo "  --help, -h                              Show help message"
      exit 0
      ;;
    *)
      log_error "Unknown option: $1"
      echo "Run with --help for usage information."
      exit 1
      ;;
  esac
done

case "$PROFILE" in
  base|personal|work) ;;
  *)
    log_error "Invalid --profile '$PROFILE'. Expected: base, personal, or work."
    exit 1
    ;;
esac

case "$TARGET" in
  all|junie|claude|cursor|warp) ;;
  *)
    log_error "Invalid --target '$TARGET'. Expected: all, junie, claude, cursor, or warp."
    exit 1
    ;;
esac

echo ""
echo -e "${BOLD}==========================================${NC}"
echo -e "${BOLD}       Agents Devkit Installer            ${NC}"
echo -e "${BOLD}   Profile: ${PROFILE} | Target: ${TARGET}       ${NC}"
echo -e "${BOLD}==========================================${NC}"

# 1. Environment & Prerequisites
check_prerequisites

# 2. Skill Linking (Single Source: plugins/adk/skills/)
link_skills "$REPO_ROOT" "$ADDITIVE_DIR" "$DRY_RUN" "$TARGET" "$LINK_CLAUDE_SKILLS"

# 3. Agent Guidelines & Tool Setups
if [[ "$TARGET" == "all" || "$TARGET" == "claude" ]]; then
  setup_claude "$REPO_ROOT" "$PROFILE" "$DRY_RUN"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "junie" ]]; then
  setup_junie "$REPO_ROOT" "$PROFILE" "$DRY_RUN"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "cursor" ]]; then
  setup_cursor "$REPO_ROOT" "$PROFILE" "$DRY_RUN"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "warp" ]]; then
  setup_warp "$REPO_ROOT" "$PROFILE" "$DRY_RUN"
fi

log_header "Installation Completed Successfully"
echo -e "Agents Devkit (profile: ${BOLD}${PROFILE}${NC}, zero-MCP) is ready:"
if [[ "$TARGET" == "all" || "$TARGET" == "junie" ]]; then
  echo -e "  ${GREEN}✓${NC} ${BOLD}Junie (CLI & JetBrains IDEs)${NC}: Skills linked (~/.agents/skills -> ~/.junie/skills), AGENTS.md & guidelines.md rendered"
fi
if [[ "$TARGET" == "all" || "$TARGET" == "claude" ]]; then
  echo -e "  ${GREEN}✓${NC} ${BOLD}Claude Code${NC}: ~/.claude/CLAUDE.md rendered (install skills via marketplace: adk@agents-devkit)"
fi
if [[ "$TARGET" == "all" || "$TARGET" == "cursor" ]]; then
  echo -e "  ${GREEN}✓${NC} ${BOLD}Cursor${NC}: Skills linked (~/.agents/skills -> ~/.cursor/skills)"
fi
if [[ "$TARGET" == "all" || "$TARGET" == "warp" ]]; then
  echo -e "  ${GREEN}✓${NC} ${BOLD}Warp${NC}: Rules and workflows installed (~/.warp/)"
fi
echo ""
echo -e "Verify anytime with: ${YELLOW}node scripts/validate-plugin.mjs${NC} or ${YELLOW}/adk:env-check${NC}"
echo ""
