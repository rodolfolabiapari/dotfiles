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
# `builtin cd` evita o alias cd='z' (10-aliases.sh), que o bash aplica no
# corpo da função ao lê-la: o z devolve erro quando o diretório não muda,
# impedindo o agente de subir quando o pane já está em $dir.
ai() {
  local dir="${AGENT_DIR:-$HOME/src/home-repo}"
  if [ ! -d "$dir" ]; then
    printf 'ai: %s não existe\n' "$dir" >&2
    return 1
  fi
  ( builtin cd "$dir" && exec "${AGENT_CMD:-opencode}" "$@" )
}

# Abre no nvim, um por aba, os arquivos escolhidos no fzf.
# Função (não alias) porque `nvim $(fzf ...)` faz word splitting: nomes com
# espaço viram vários argumentos e abrem várias abas.
fvim() {
  local files=()
  mapfile -d '' files < <(fzf -m --print0 --preview="bat --color=always {}")
  (( ${#files[@]} )) || return 0
  nvim -p "${files[@]}"
}

# Arquivos em conflito do merge, um por aba. Mesmo motivo do fvim.
nvim_unmerged() {
  local files=()
  mapfile -d '' files < <(git diff --name-only --diff-filter=U -z)
  (( ${#files[@]} )) || { printf 'nvim_unmerged: nada em conflito\n' >&2; return 1; }
  nvim -p "${files[@]}"
}
