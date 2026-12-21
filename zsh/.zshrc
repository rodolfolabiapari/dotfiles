# If not running interactively, don't do anything (leave this at the top)
[[ $- != *i* ]] && return

. "$HOME/.local/share/../bin/env"

# Source shared shellrc (cross-shell, cross-platform config)
for i in "${HOME}/.shellrc.d"/[0-9][0-9]-*.sh; do
  [[ -r "$i" ]] || continue
  case "${i:t}" in
    *linux*)
      [[ "$(uname -s)" == Darwin ]] && continue
      ;;
  esac
  source "$i"
done
unset i

# Source zsh-specific configs (N: glob vazio não é erro)
for i in "${HOME}/.zshrc.d"/[0-9][0-9]-*.zsh(N); do
  source "$i"
done
unset i

# Source local overrides if exist
[[ -f "${HOME}/.zshrc.d/99-local.zsh" ]] && source "${HOME}/.zshrc.d/99-local.zsh"

# Init tools (non-Omarchy fallback or double-check)
cmd="zoxide"
if command -v ${cmd} >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

cmd="starship"
if command -v ${cmd} >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

cmd="mise"
if command -v ${cmd} >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# Sobrescreve o /etc/zshrc
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY

# busca no histórico pelo prefixo digitado
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey "^[[A" up-line-or-beginning-search   # seta pra cima
bindkey "^[[B" down-line-or-beginning-search # seta pra cima

# Autosuggestions (instalado em ~/.zsh/zsh-autosuggestions)
[[ -r ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (instalado em ~/.zsh/zsh-syntax-highlighting), por ultimo
[[ -r ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
