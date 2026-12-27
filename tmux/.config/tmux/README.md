# tmux

Configuração pessoal do tmux, versionada no repositório de dotfiles e
symlinkada em `~/.config/tmux/` pelo GNU Stow.

- Prefixos: `Ctrl+Space` (`prefix`) e `Ctrl+b` (`prefix2`) — os dois acionam
  atalhos; use o que o terminal da máquina entregar ao tmux.
- Recarregar a config: `prefixo + q`
- Atalhos: popup com `prefixo + Ctrl+g` (`atalhos.sh`)
- Requer **tmux >= 3.8** (a config usa `new-pane` e painéis flutuantes; tmux
  antigo ignora ou rejeita esses binds).

### Prefixos e conflito com `Ctrl+b`

O `tmux.conf` versionado define `set -g prefix C-Space` e
`set -g prefix2 C-b`. Em qualquer host os dois funcionam como prefixo. Há uma
particularidade:

- `bind C-b` na tabela de prefixo abre o painel flutuante do `~/.bashrc`.
- Portanto `Ctrl+b` + tecla normal (ex.: `Ctrl+b + Ctrl+o`, `Ctrl+b + c`)
  funciona.
- Porém `Ctrl+b` duas vezes (que enviaria o prefixo literal) acaba abrindo o
  painel do bashrc quando `Ctrl+b` é o prefixo em uso.
- Com `Ctrl+Space` como prefixo, `Ctrl+Space` duas vezes envia o prefixo
  literal (`bind C-Space send-prefix`).
- A barra de status mostra `PREFIX (CTRL+SPACE)` como indicador; `Ctrl+b`
  continua funcionando via `prefix2`.

No macOS, o `Ctrl+Space` é capturado pelo sistema como atalho de Input
Sources (ids `60` e `61` de `com.apple.symbolichotkeys`) antes de chegar ao
kitty/tmux. Para liberá-lo, rode uma vez por Mac (é manual, não roda no
bootstrap):

```bash
macos-disable-input-source-hotkeys
```

O comando (em `~/.dotfiles/scripts/.local/bin`, stowado no PATH) desabilita
os dois atalhos de troca de fonte de entrada, faz `defaults import` e aplica
com `activateSettings -u`; sem isso o WindowServer mantém o registro ativo
mesmo com o plist já alterado, e `killall SystemUIServer`/`cfprefsd` não
resolvem. `Ctrl+b` continua funcionando como prefixo alternativo.

A preferência de prefixo e qualquer rebind específico de máquina devem ir
para o arquivo local não versionado `~/.config/tmux/local.conf` (carregado
pela `tmux.conf` com `source-file -q`), nunca para a `tmux.conf`
compartilhada:

```tmux
# ~/.config/tmux/local.conf — exemplo para usar Ctrl+b como prefixo principal
# set -g prefix C-b
# set -g prefix2 C-Space
# bind C-b send-prefix   # substitui o bind C-b original (painel do bashrc)
```

Ao trocar `prefix`/`prefix2`, confira se o bind `C-b` do bashrc ainda é
desejado ou mova-o para outra tecla no local.conf.

## Instalação em máquina nova

Depois de stowar os dotfiles:

```bash
make stow        # ou ./bootstrap.sh, que já stowa tudo
tmux-plugins     # instala o TPM e os plugins
```

O `tmux-plugins` (em `~/.local/bin`) é idempotente e faz:

1. clona o TPM em `~/.tmux/plugins/tpm` (ou `git pull` se já existir);
2. recarrega a config no servidor tmux, se houver um rodando;
3. instala os plugins declarados em `set -g @plugin` (`tmux-resurrect` e
   `tmux-continuum`).

Equivalente manual:

```bash
git clone --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
tmux             # abrir o tmux
# prefixo + I    # instalar plugins
```

Validar a instalação:

```bash
ls ~/.tmux/plugins                  # tpm, tmux-resurrect, tmux-continuum
tmux show -g @continuum-save-interval
```

## Plugins

| Plugin | Função |
|--------|--------|
| `tmux-resurrect` | salva/restaura sessões, janelas, panes, layouts e comandos |
| `tmux-continuum` | save automático a cada 15 min + restore no start do servidor |

Atalhos:

- `prefixo + I` — instalar plugins
- `prefixo + U` — atualizar plugins
- `prefixo + alt + u` — remover plugins não usados
- `prefixo + Ctrl+s` — salvar o ambiente agora
- `prefixo + Ctrl+r` — restaurar o ambiente agora

Fora do tmux: `tmux-plugins` (instalar) e `tmux-plugins --update` (atualizar).

## Persistência de sessões

Sessões, janelas, panes, layout, diretório e foco de cada pane são salvos em
`~/.tmux/resurrect/` a cada 15 minutos. Como o estado fica em disco, sobrevive
a desligar a máquina. Ao abrir o tmux, o último save é restaurado
automaticamente. O restore **não** sobe o tmux sozinho no boot: acontece na
primeira vez que o servidor tmux inicia.

Opções ativas no `tmux.conf`:

| Opção | Efeito |
|-------|--------|
| `@continuum-restore 'on'` | restaura no primeiro start do servidor |
| `@continuum-save-interval '15'` | salva a cada 15 minutos |
| `@resurrect-capture-pane-contents 'on'` | salva também o texto dos painéis |
| `@resurrect-pane-contents-area 'visible'` | só a área visível (evita encher o disco) |
| `@resurrect-strategy-nvim 'session'` | reabre o Neovim na sessão salva |
| `@resurrect-dir '~/.tmux/resurrect'` | diretório dos saves |

Teste de restauração:

```bash
# dentro do tmux: prefixo + Ctrl+s   (salva agora)
tmux kill-server
tmux new-session                     # ou reabrir o terminal/kitty
```

Limitações:

- perde-se o que mudou nos últimos 15 min — salve com `Ctrl+s` antes de desligar;
- o scrollback antigo não volta; apenas a área visível é capturada;
- programas só voltam se estiverem na lista do resurrect (`vim`, `nvim`, `ssh`,
  `htop`, ...); o resto volta como shell;
- painéis flutuantes (`new-pane`) não persistem — são temporários;
- `@resurrect-strategy-nvim 'session'` só reabre o estado do nvim se existir um
  `Session.vim` (via `tpope/vim-obsession`); sem ele, restaura apenas o comando.

Atenção: com `capture-pane-contents` ligado, o que estiver visível nos painéis
vai para o disco. Evite deixar segredos (`pass`, tokens) na tela.

## Redimensionar painéis

Resize de 5 células:

| Chord | Observação |
|-------|------------|
| `Ctrl+Alt+Shift + setas` | original |
| `Ctrl+Alt+Shift + hjkl` | versão vim, sem FN |
| `Prefixo + Alt + setas` | default do tmux |
| `Prefixo + Alt + hjkl` | versão vim, duas etapas |
| `Prefixo + Ctrl + setas` | default do tmux, 1 célula |

`Ctrl+Alt+hjkl` navega entre painéis; adicionando Shift redimensiona. Por isso os
dois convivem: `CSI 104;7u` (`Ctrl+Alt+h`) casa com a navegação e `CSI 104;8u`
(`Ctrl+Alt+Shift+h`) casa com o resize.

`prefixo + hjkl` puro não é usado porque `prefixo + l` é `last-window` (default
do tmux). A versão com prefixo usa `Prefixo + Alt + hjkl`.

### Codificação de teclas estendidas (kitty + tmux)

Chords de 3 modificadores só são reconhecíveis porque o kitty envia o protocolo
estendido e o tmux decodifica. Ao adicionar novos bindings, lembrar:

- O kitty codifica o modificador como `1 + bitmask` (shift=1, alt=2, ctrl=4) e
  usa o codepoint da tecla não-shiftada. Exemplo: `Ctrl+Alt+Shift+h` →
  `CSI 104;8u` (`1+1+2+4`).
- O tmux (`extended-keys-format csi-u`) usa a mesma codificação 1-based: faz
  `modifiers--` antes de aplicar os bits. `CSI 104;7u` é `Ctrl+Alt+h`, não
  `Ctrl+Alt+Shift+h`.
- O client precisa ter `extkeys` em `client_termfeatures`. No kitty, isso vem de
  `TERM=xterm-kitty`, `set -g extended-keys on` e
  `set -ag terminal-features "xterm-kitty:extkeys"`.
- Verificação: `tmux list-clients -F '#{client_termfeatures}'` e
  `tmux list-keys -T root | grep C-M-S`.

## Popup do Obsidian (`prefixo + Ctrl+o`)

Abre um pane flutuante (75% x 75%) rodando `obsidian.sh`: lista os `.md` do
vault pessoal com `fzf` (preview com `bat`, ou `sed` se não houver `bat`) e
abre o escolhido no `nvim`. Esc fecha o popup sem abrir nada. Em popup, o
script roda com o diretório do vault, então links `[[...]]` e comandos do
`obsidian.nvim` funcionam.

O vault muda de máquina para máquina; `obsidian.sh` usa o primeiro diretório
que existir, nesta ordem:

1. opção do tmux `@obsidian_vault` (definida em `~/.config/tmux/local.conf`);
2. variável `OBSIDIAN_VAULT` (exportada no `~/.shellrc.d` do host);
3. `~/src/vault/personal` (layout padrão);
4. `~/Documents/obsidian/personal` (layout antigo do desktop).

Para fixar o vault numa máquina, no `local.conf`:

```tmux
set -g @obsidian_vault "~/caminho/do/vault"
```

Requer `fzf` e `nvim`; `fd` (senão usa `find`) e `bat` (senão usa `sed`) são
opcionais.

## Onde ficam os arquivos

| Caminho | Conteúdo |
|---------|----------|
| `~/.tmux/plugins/` | TPM e plugins (clonados, não versionados) |
| `~/.tmux/resurrect/` | saves do resurrect |
| `~/.config/tmux/local.conf` | overrides da máquina (não versionado, carregado no fim) |

O `TMUX_PLUGIN_MANAGER_PATH` é fixado no `tmux.conf` para que os plugins fiquem
em `~/.tmux/plugins/` mesmo com a config em `~/.config/tmux/` (o default do TPM
seria `~/.config/tmux/plugins/`).

## Manutenção

- mudou o `tmux.conf`: `prefixo + q` para recarregar;
- adicionou um `set -g @plugin`: rode `tmux-plugins`;
- atualizar plugins: `tmux-plugins --update`;
- arquivo novo no repo: `make stow` (restow do pacote `tmux`).

## Estrutura

| Arquivo | Função |
|---------|--------|
| `tmux.conf` | configuração principal |
| `atalhos.sh` | popup de atalhos (`prefixo + Ctrl+g`) |
| `obsidian.sh` | seletor rápido do vault Obsidian (`prefixo + Ctrl+o`) |
| `local.conf.example` | modelo dos overrides locais |
| `AGENTS.md` | diretrizes para agentes/contribuição |
