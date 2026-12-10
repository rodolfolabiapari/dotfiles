# Shared functions (bash + zsh)

reloadrc() {
  if [[ -n "${ZSH_VERSION:-}" ]]; then
    source "${HOME}/.zshrc"
  else
    source "${HOME}/.bashrc"
  fi
  echo "shell rc reloaded."
}

# Abre o agente de código desta máquina em ~/src/home-repo.
# AGENT_CMD e AGENT_DIR podem ser trocados em 90-local.sh / 99-local.sh.
ai() {
  local dir="${AGENT_DIR:-$HOME/src/home-repo}"
  if [ ! -d "$dir" ]; then
    printf 'ai: %s não existe\n' "$dir" >&2
    return 1
  fi
  ( cd "$dir" && "${AGENT_CMD:-opencode}" "$@" )
}
