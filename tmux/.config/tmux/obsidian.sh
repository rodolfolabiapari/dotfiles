#!/usr/bin/env bash
# obsidian.sh — abre o vault pessoal do Obsidian num seletor rápido.
# Aberto por: Prefixo + Ctrl+o  (bind C-o no tmux.conf, pane flutuante)
#
# Fluxo: lista os .md do vault com fzf (preview com bat/cat) e abre o
# escolhido no nvim. Esc fecha o popup sem abrir nada.
#
# O caminho do vault muda de máquina para máquina. Resolve nesta ordem,
# usando o primeiro diretório que existir:
#   1. opção do tmux @obsidian_vault (ex.: em ~/.config/tmux/local.conf)
#   2. variável de ambiente OBSIDIAN_VAULT
#   3. ~/src/vault/personal       (layout padrão: ~/src/repos + ~/src/vault)
#   4. ~/Documents/obsidian/personal (layout antigo do desktop)
#
# Requer: fzf, nvim. Opcionais: fd (senão find), bat (senão sed).

set -euo pipefail

# --- Resolve o vault -----------------------------------------------------------
vault_from_tmux=""
if [[ -n "${TMUX:-}" ]] && command -v tmux >/dev/null 2>&1; then
  vault_from_tmux="$(tmux show-option -gqv @obsidian_vault 2>/dev/null || true)"
fi

vault=""
for candidate in \
  "$vault_from_tmux" \
  "${OBSIDIAN_VAULT:-}" \
  "$HOME/src/vault/personal" \
  "$HOME/Documents/obsidian/personal"; do
  case "$candidate" in
    "~/"*) candidate="$HOME/${candidate#\~/}" ;;
  esac
  if [[ -n "$candidate" && -d "$candidate" ]]; then
    vault="$candidate"
    break
  fi
done

if [[ -z "$vault" ]]; then
  echo "Vault do Obsidian não encontrado." >&2
  echo "Defina @obsidian_vault em ~/.config/tmux/local.conf" >&2
  echo "ou exporte OBSIDIAN_VAULT apontando para o vault." >&2
  exit 1
fi

cd "$vault"

# --- Lista as notas ------------------------------------------------------------
list_notes() {
  if command -v fd >/dev/null 2>&1; then
    fd --type f --extension md --hidden \
      --exclude .git --exclude .obsidian --exclude .trash
  else
    find . -type f -name '*.md' \
      -not -path './.git/*' -not -path './.obsidian/*' -not -path './.trash/*' \
      | sed 's|^\./||'
  fi
}

# --- Preview -------------------------------------------------------------------
if command -v bat >/dev/null 2>&1; then
  preview='bat --style=plain --color=always --line-range=:80 {}'
else
  preview='sed -n 1,80p {}'
fi

selection="$(
  list_notes | fzf \
    --height=100% \
    --layout=reverse \
    --prompt='Vault > ' \
    --preview "$preview" \
    --preview-window='right:55%:wrap' \
    --query="${*:-}" || true
)"

[[ -n "$selection" ]] || exit 0

exec nvim "$selection"
