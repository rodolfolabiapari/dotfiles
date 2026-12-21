# AGENTS.md — dotfiles multi-host

Este repositório é compartilhado por três máquinas ativas:

| Máquina | SO | Script de host |
|---------|----|----------------|
| desktop (`lxp`) | Linux (Arch/Omarchy) | `shellrc.d/.shellrc.d/60-linux-desktop.sh` |
| Mac ARM | macOS arm64 | `shellrc.d/.shellrc.d/60-macos-arm.sh` |
| `macbook-pro` | macOS x86_64 (OCLP) | `shellrc.d/.shellrc.d/60-macos-intel.sh` |

O container `pi` não stowa estes dotfiles.

## Contrato de compatibilidade

Toda alteração precisa manter compatibilidade com as três máquinas. Não
resolva um problema local mudando o comportamento global; use o script
`60-*.sh` do host/arquitetura ou um arquivo local não versionado.

- **Compartilhado** (`shellrc.d/.shellrc.d/10-*.sh`, `zsh/.zshrc`,
  `bash/.bashrc`, `tmux/.config/tmux/tmux.conf`, `starship`, `git`, `nvim`,
  `kitty`, ...): sem caminho absoluto de usuário/máquina, sem prefixo de
  Homebrew fixo (`/usr/local` no Intel vs `/opt/homebrew` no ARM), sem comando
  Linux-only sem guard, sem preferência pessoal de uma máquina.
- **Portabilidade de shell**: o mesmo arquivo roda em zsh e bash; no macOS o
  bash de sistema é 3.2 e o userland é BSD, não GNU. Evite features de bash 4+
  e flags GNU em `sed`/`date`/`stat`; valide com `zsh -n` e `bash -n`.
- **Específico de host**: somente em `60-*.sh`, com guard `uname` e `return`
  cedo no topo, ou em local file ignorado pelo git.
- **Preferência por máquina**: arquivo local não versionado
  (`~/.config/tmux/local.conf`, `99-local.sh`, `99-local.zsh`,
  `99-local.bashrc`), começando pelo `*.example` correspondente.
- **`cd` = zoxide é global**: `alias cd='z'` em
  `shellrc.d/.shellrc.d/10-aliases.sh` é intencional nas três máquinas; `z` e
  `zi` também funcionam. Funções que precisam de `cd` literal usam
  `builtin cd`. zoxide é dependência obrigatória de quem stowa `shellrc.d`.
- **tmux**: config compartilhada com `prefix C-Space` e `prefix2 C-b`, exige
  tmux 3.8+ (`new-pane`). O bind `C-b` na tabela de prefixo é o painel do
  bashrc; por isso `Ctrl+b` duas vezes (prefixo literal) abre o painel quando
  `Ctrl+b` é usado como prefixo. Ajustes de prefixo/binds por máquina vão em
  `~/.config/tmux/local.conf`, nunca em `tmux.conf`.

## Antes de commitar

1. Pergunte se a mudança funciona no Linux desktop, no macOS ARM e no macOS
   Intel (ou se está isolada por guard/local).
2. Rode `git status --short` e não stage arquivos locais/ignorados nem
   `btop/.config/btop/btop.conf` reescrito pelo btop da máquina.
3. Atualize a documentação do pacote (`README.md`, `tmux/.../README.md`,
   `AGENTS.md`) quando o comportamento documentado mudar.
4. Siga o fluxo de branch + PR descrito no `home-repo/docs/git-workflow.md`.
