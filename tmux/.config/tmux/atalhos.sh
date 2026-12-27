#!/usr/bin/env bash
# atalhos.sh — popup de ajuda do tmux com busca interativa.
# Abre uma lista pesquisável (fuzzy) dos atalhos configurados no tmux.conf
# e comandos úteis de painel/resize/mover. Usa `gum` se houver; senão, `less`.
#
# Aberto por: Prefixo + Ctrl+g  (bind C-g no tmux.conf)

set -euo pipefail

HELP_FILE="${TMPDIR:-/tmp}/tmux-atalhos-$$.txt"
trap 'rm -f "$HELP_FILE"' EXIT

# Colunas alinhadas: categoria + atalho (largura fixa) + descrição.
# A busca filtra qualquer parte da linha.
cat > "$HELP_FILE" <<'EOF'
[geral]      Ctrl+Space / Ctrl+b     prefixos (prefix e prefix2; use o que o terminal entregar)
[geral]      Prefixo + q            recarregar o tmux.conf
[geral]      Prefixo + :            abrir prompt de comando do tmux
[geral]      Prefixo + Ctrl+g       este popup de ajuda
[geral]      Prefixo + z            zoom no painel (liga/desliga)

[janela]     Prefixo + c            nova janela no diretório atual
[janela]     Prefixo + r            renomear janela
[janela]     Alt + 1..9             pular para a janela N
[janela]     Alt + h / l            janela anterior / próxima
[janela]     Alt + ← / →            janela anterior / próxima
[janela]     Alt + Shift + ←/→      trocar a janela de posição (reordenar)
[janela]     Prefixo + !            destacar painel p/ nova janela (break-pane)
[janela]     Prefixo + ,            renomear janela (padrão tmux)

[painel]     Prefixo + "            dividir horizontal (cima/baixo)
[painel]     Prefixo + %            dividir vertical (lado a lado)
[painel]     Alt + Enter            dividir horizontal (sem prefixo)
[painel]     Alt + Shift + Enter    dividir vertical (sem prefixo)
[painel]     Prefixo + x            fechar o painel atual
[painel]     Ctrl+Alt + hjkl        focar painel (sem prefixo)
[painel]     Ctrl+Alt + setas       focar painel (sem prefixo)
[painel]     Ctrl + hjkl            navegar entre nvim e tmux (vim-tmux-navigator)
[painel]     Ctrl + \               focar painel anterior
[painel]     Prefixo + ←/→/↑/↓      focar painel (padrão tmux)
[painel]     Prefixo + o            alternar entre painéis
[painel]     Prefixo + { / }        trocar painel de lugar (esquerda/direita)
[painel]     Prefixo + Space        alterna o layout dos painéis
[painel]     Prefixo + S            Liga/desliga digitação em todos os painéis (sincronizar)

[resize]     Ctrl+Alt+Shift + ←/→   alarga/aperta 5 colunas
[resize]     Ctrl+Alt+Shift + ↑/↓   aumenta/encolhe 5 linhas
[resize]     Ctrl+Alt+Shift + hjkl  mesmo redimensionamento via vim
[resize]     Prefixo + Alt+hjkl     redimensiona 5 linhas/colunas via vim
[resize]     Prefixo + Ctrl+setas   redimensiona 1 linha/coluna (padrão tmux)
[resize]     Prefixo + Alt+setas    redimensiona 5 linhas/colunas (padrão tmux)

[mover]      Prefixo + Ctrl+j       enviar painel atual p/ outra janela (prompt)
[mover]      Prefixo + J            puxar painel de outra janela p/ cá, lado a lado (ex: 2.1)
[mover]      Prefixo + !            mover painel p/ janela própria (break-pane)
[mover]      :join-pane -h -s 2.1   puxar painel 2.1 p/ cá, lado a lado
[mover]      :join-pane -v -s 2.1   puxar painel 2.1 p/ cá, cima/baixo
[mover]      :join-pane -t 3        enviar painel atual p/ janela 3
[mover]      :swap-pane -U / -D     trocar painel com o de cima/baixo
[mover]      :break-pane            destacar painel (mesmo que Prefixo + !)
[mover]      :resize-pane -Z        zoom no painel (mesmo que Prefixo + z)

[sessao]     Prefixo + C            nova sessão no diretório atual
[sessao]     Prefixo + R            renomear sessão
[sessao]     Prefixo + P / N        sessão anterior / próxima
[sessao]     Alt + ↑ / ↓            sessão anterior / próxima (sem prefixo)
[sessao]     Prefixo + d            desconectar (detach) da sessão
[sessao]     Prefixo + s            escolher sessão (choose-tree)
[sessao]     Prefixo + $            renomear sessão (padrão tmux)
[sessao]     tmux new -s nome       criar sessão nova por nome (shell)
[sessao]     tmux ls                listar sessões (shell)

[agente]     Prefixo + O            abre o agente em pane (workspace do host)
[agente]     ai                     abre o agente no workspace (shell)
[agente]     AGENT_CMD              escolhe o agente da máquina (90-local.sh / 99-local.sh)

[persistir]  Prefixo + Ctrl+s       salvar o ambiente agora (resurrect)
[persistir]  Prefixo + Ctrl+r       restaurar o último save
[persistir]  Prefixo + I            instalar plugins (TPM)
[persistir]  Prefixo + U            atualizar plugins (TPM)
[persistir]  Prefixo + Alt+u        remover plugins não usados (TPM)
[persistir]  tmux-plugins           instalar TPM + plugins (shell)
[persistir]  tmux-plugins --update  atualizar todos os plugins (shell)
[persistir]  ~/.tmux/resurrect/     onde os saves ficam (a cada 15 min)

[popup]      Prefixo + Ctrl+b       editar ~/.bashrc (nvim) em popup (ocupa o Ctrl+b duplo)
[popup]      Prefixo + Ctrl+t       terminal bash temporário em popup
[popup]      Prefixo + Ctrl+o       buscar nota no vault Obsidian (fzf + nvim) em popup
[popup]      Prefixo + Ctrl+g       este popup de atalhos

[copia]      Prefixo + [            entrar no modo de cópia (scroll)
[copia]      v                      iniciar seleção
[copia]      y                      copiar seleção e sair
[copia]      h j k l                navegar na cópia (vim)
[copia]      g / G                  início / fim do histórico
[copia]      w / b                  palavra adiante / atrás
[copia]      Ctrl+u / Ctrl+d        meia página acima / abaixo
[copia]      q / Escape             sair do modo de cópia

[feedback]   qualquer ação acima    mostra confirmação na barra (1500ms)
[feedback]   criar/fechar janela    "Janela criada / fechada"
[feedback]   criar/fechar sessão    "Sessão criada / fechada"
[feedback]   redimensionar painel   "Painel redimensionado"
EOF

if command -v gum >/dev/null 2>&1; then
  gum filter \
    --header "Atalhos do tmux   |   Prefixos: Ctrl+Space / Ctrl+b   |   digite p/ filtrar" \
    --placeholder "ex: resize, split, sessão, salvar" \
    --prompt "> " \
    --indicator "›" \
    --fuzzy < "$HELP_FILE"
else
  less -R "$HELP_FILE"
fi
