#!/usr/bin/env bash
set -euo pipefail

# Universal zero-Node installer for experience-engine skill
# Usage:
#   ./scripts/install.sh              # Install globally to all detected mainstream agents
#   ./scripts/install.sh --all        # Install globally to all mainstream agent directories
#   ./scripts/install.sh --project    # Install into current working directory (.agents/skills/)

SKILL_NAME="experience-engine"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="${REPO_ROOT}/skills/${SKILL_NAME}"

if [[ ! -f "${SRC_DIR}/SKILL.md" ]]; then
  echo "Error: ${SRC_DIR}/SKILL.md not found." >&2
  exit 1
fi

MODE="detected"
if [[ "${1:-}" == "--all" ]]; then
  MODE="all"
elif [[ "${1:-}" == "--project" ]]; then
  MODE="project"
fi

install_to() {
  local label="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  rm -rf "$dest"
  cp -R "$SRC_DIR" "$dest"
  echo "  [OK] ${label} -> ${dest}"
}

if [[ "$MODE" == "project" ]]; then
  echo "Installing ${SKILL_NAME} into current project..."
  install_to "Project (.agents/skills)" "$(pwd)/.agents/skills/${SKILL_NAME}"
  exit 0
fi

# Agent registry: "Label|DetectDir|TargetSkillDir"
TARGETS=(
  "Claude Code|${HOME}/.claude|${HOME}/.claude/skills/${SKILL_NAME}"
  "Cursor|${HOME}/.cursor|${HOME}/.cursor/skills/${SKILL_NAME}"
  "OpenAI Codex / Universal (.agents)|${HOME}/.agents|${HOME}/.agents/skills/${SKILL_NAME}"
  "OpenAI Codex (~/.codex)|${HOME}/.codex|${HOME}/.codex/skills/${SKILL_NAME}"
  "Google Antigravity & Gemini CLI|${HOME}/.gemini|${HOME}/.gemini/config/skills/${SKILL_NAME}"
  "Windsurf|${HOME}/.codeium/windsurf|${HOME}/.codeium/windsurf/skills/${SKILL_NAME}"
  "OpenCode|${HOME}/.config/opencode|${HOME}/.config/opencode/skills/${SKILL_NAME}"
  "GitHub Copilot|${HOME}/.copilot|${HOME}/.copilot/skills/${SKILL_NAME}"
)

echo "Installing ${SKILL_NAME} (mode: ${MODE})..."
INSTALLED=0
for entry in "${TARGETS[@]}"; do
  IFS='|' read -r label detect dest <<< "$entry"
  if [[ "$MODE" == "all" || -d "$detect" ]]; then
    install_to "$label" "$dest"
    INSTALLED=$((INSTALLED + 1))
  fi
done

if [[ "$INSTALLED" -eq 0 ]]; then
  echo "No existing agent config folders detected; installing to universal ~/.agents/skills/${SKILL_NAME}..."
  install_to "Universal (.agents)" "${HOME}/.agents/skills/${SKILL_NAME}"
fi

echo "Done! Installed ${SKILL_NAME} to ${INSTALLED} target(s)."
