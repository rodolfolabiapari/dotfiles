#!/usr/bin/env bash
# Link the private home-repo skills and install the external agent skills.
# The private repo URL is intentionally not stored here (public repo).
set -euo pipefail

if [ -z "${HOME_REPO_DIR:-}" ]; then
  for candidate in "$HOME/src/repos/home-repo" "$HOME/src/home-repo"; do
    if [ -x "$candidate/install.sh" ]; then
      HOME_REPO_DIR="$candidate"
      break
    fi
  done
  HOME_REPO_DIR="${HOME_REPO_DIR:-$HOME/src/repos/home-repo}"
fi
SKILLS_REPO="mattpocock/skills"
# codex's global skills dir is ~/.agents/skills, the canonical external set.
SKILLS_AGENT="${SKILLS_AGENT:-codex}"

if [ -x "$HOME_REPO_DIR/install.sh" ]; then
  echo "→ Linking private home-repo skills..."
  "$HOME_REPO_DIR/install.sh"
else
  echo "→ Private home-repo not found at $HOME_REPO_DIR"
  echo "  Clone it from your private forge and run this again."
fi

if [ "${AGENTS_SKIP_EXTERNAL:-0}" = "1" ]; then
  echo "→ Skipping external skills (AGENTS_SKIP_EXTERNAL=1)"
  exit 0
fi

if ! command -v npx >/dev/null 2>&1; then
  echo "→ npx not found; install Node.js and run:"
  echo "  npx skills@latest add $SKILLS_REPO -g -a $SKILLS_AGENT -s '*' -y"
  exit 0
fi

echo "→ Installing external skills ($SKILLS_REPO)..."
(cd "$HOME" && npx -y skills@latest add "$SKILLS_REPO" -g -a "$SKILLS_AGENT" -s '*' -y)
