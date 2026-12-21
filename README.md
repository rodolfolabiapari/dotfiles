# dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/) — symlink farm approach. No templating, no magic. Files are where you edit them, symlinks point to the git repo.

## Requirements

- **git**
- **GNU stow** — `pacman -S stow` (Arch), `apt install stow` (Debian), `brew install stow` (macOS)
- **zoxide** — obrigatório nos hosts que usam o pacote `shellrc.d`: o
  `10-aliases.sh` define `alias cd='z'` para todos eles. Sem zoxide, `cd`
  falha no shell interativo. O `bootstrap.sh` já pede para instalar zoxide
  entre os pacotes core; se não instalar, não stowe `shellrc.d`.
- **tmux >= 3.8** — a config usa `new-pane` e painéis flutuantes (ver
  `tmux/.config/tmux/README.md`).

The `bootstrap.sh` script installs stow automatically if missing.

## Quick start (new machine)

```bash
git clone https://github.com/SEU-USER/dotfiles ~/.dotfiles
cd ~/.dotfiles
./bootstrap.sh
```

`bootstrap.sh` detects your OS (Arch, Debian-based, macOS) and:
1. Installs stow
2. Asks if you want to install core packages (git, zsh, tmux, nvim, starship, ripgrep, fd, eza, bat, fzf, zoxide)
3. Stows all packages, creating symlinks from `~` into `~/.dotfiles/`

## What's tracked

| Package | Path | Cross-platform |
|---------|------|:---:|
| `bash` | `~/.bashrc`, `~/.bash_profile`, `~/.profile`, `~/.bashrc.d/` | ✓ |
| `zsh` | `~/.zshrc` | ✓ |
| `scripts` | `~/.local/bin/` (personal scripts) | ✓ |
| `starship` | `~/.config/starship.toml` | ✓ |
| `tmux` | `~/.config/tmux/` | ✓ |
| `git` | `~/.config/git/config` | ✓ |
| `nvim` | `~/.config/nvim/` (lazy.nvim + lazy-lock.json) | ✓ |
| `alacritty` | `~/.config/alacritty/` | ✓ |
| `kitty` | `~/.config/kitty/` | ✓ |
| `foot` | `~/.config/foot/` | Linux only |
| `ghostty` | `~/.config/ghostty/` | ✓ |
| `omarchy` | `~/.config/omarchy/` | Arch only |
| `btop` | `~/.config/btop/` | Linux only |
| `systemd` | `~/.config/systemd/user/` (units de usuário) | Linux only |

## Daily workflow

```bash
# Edit configs normally — symlinks reflect changes in the repo
nvim ~/.config/tmux/tmux.conf

# Commit and push
cd ~/.dotfiles
git add -A
git commit -m "tmux: change prefix to C-a"
git push
```

## Makefile shortcuts

```bash
make stow      # Re-stow all packages (refresh symlinks)
make unstow    # Remove all symlinks
make rehome    # Unstow then stow (full refresh)
make list      # List all managed packages
```

## Adding a new package

```bash
# 1. Create the mirrored structure inside dotfiles
mkdir -p ~/.dotfiles/newpkg/.config/newpkg

# 2. Move the real config there
mv ~/.config/newpkg/config.yml ~/.dotfiles/newpkg/.config/newpkg/

# 3. Stow it
stow -d ~/.dotfiles newpkg

# 4. Commit
cd ~/.dotfiles && git add newpkg/ && git commit -m "add newpkg config"
```

## Pulling changes on another machine

```bash
cd ~/.dotfiles
git pull
make stow    # re-create or refresh symlinks
```

> O repositório deve ficar em `~/.dotfiles` para o `make stow` apontar os symlinks para `$HOME`.

## Compatibilidade entre máquinas

Este repositório é compartilhado por três máquinas ativas:

| Máquina | SO | Script de host no `shellrc.d` |
|---------|----|-------------------------------|
| desktop (`lxp`) | Linux (Arch/Omarchy) | `60-linux-desktop.sh` |
| Mac ARM | macOS arm64 | `60-macos-arm.sh` |
| `macbook-pro` | macOS x86_64 (OCLP) | `60-macos-intel.sh` |

O container `pi` não stowa estes dotfiles (ver `hosts/pi.md` no `home-repo`).

**Regra principal:** um arquivo compartilhado precisa funcionar nas três
máquinas. Compatibilidade máxima é requisito de toda alteração; não troque um
comportamento global para resolver um problema de uma máquina só.

Regras práticas:

- **Compartilhado** (`shellrc.d/.shellrc.d/10-*.sh`, `zsh/.zshrc`,
  `bash/.bashrc`, `tmux/.config/tmux/tmux.conf`, `starship`, `git`, `nvim`,
  `kitty`, etc.): sem caminho absoluto de máquina (`/Users/...`, `/home/...`),
  sem prefixo de Homebrew fixo (`/usr/local` vs `/opt/homebrew`), sem depender
  de comando que só existe em um SO sem `command -v`/`[[ -x ... ]]`, e sem
  preferência que só faz sentido em um host. Use `$HOME`, `uname -s`/`-m` e
  guardas no topo.
- **Shell compartilhado**: o mesmo arquivo roda em zsh e bash; no macOS o bash
  de sistema é antigo (3.2) e o userland é BSD (`sed`, `date`, `stat`, `cp`,
  etc. diferentes do GNU). Prefira sintaxe/opções portáveis e teste o
  arquivo com `zsh -n` e `bash -n`.
- **Específico de host**: só em `60-*.sh` (cada um tem guard `uname` e
  `return` cedo no topo), ou em arquivo local não versionado (tabela abaixo).
  Um `60-*.sh` nunca pode executar efeito colateral fora do seu host/SO.
- **Preferência de máquina**: vai para o arquivo local correspondente
  (`tmux/.config/tmux/local.conf`, `shellrc.d/.shellrc.d/99-local.sh`,
  `zsh/.zshrc.d/99-local.zsh`, `bash/.bashrc.d/99-local.bashrc`), nunca para o
  arquivo versionado compartilhado. Comece pelo `*.example` da pasta.
- **`cd` = zoxide é contrato global**: `alias cd='z'` em `10-aliases.sh` é
  intencional nas três máquinas; `z` e `zi` também existem. Funções que
  precisam de `cd` literal usam `builtin cd` (ver `10-functions.sh`). Não
  remova o alias para resolver um caso local, e garanta que zoxide esteja
  instalado.
- **tmux**: a config compartilhada aceita dois prefixos (`Ctrl+Space` e
  `Ctrl+b`) e exige tmux 3.8+. Prefixo e binds específicos de máquina ficam em
  `tmux/.config/tmux/local.conf`; o detalhe do conflito `Prefixo + Ctrl+b`
  está no `tmux/.config/tmux/README.md`. No macOS o `Ctrl+Space` é
  interceptado pelos atalhos de Input Sources antes de chegar ao terminal;
  rode `macos-disable-input-source-hotkeys` uma vez por Mac (script em
  `scripts/.local/bin`, stowado no PATH) para desabilitar os ids 60/61 e
  aplicar com `activateSettings -u`.
- **Arquivos locais não são commitados** (estão no `.gitignore`). Antes de
  commitar, confira `git status` e não inclua `local.*`, `99-local.*`,
  `btop.conf` reescrito pelo btop etc.

Checklist mental para alteração compartilhada:

1. Funciona no Linux desktop, no macOS ARM e no macOS Intel?
2. Alguma máquina tem versão diferente de tmux/bash/zsh ou caminho de brew
   diferente?
3. Se o comportamento precisa variar, ele está isolado por guard/local file em
   vez de mudar o default global?
4. A documentação (este README e os READMEs do pacote) foi atualizada?

## Arquivos locais por máquina (não versionados)

Configurações que variam de máquina para máquina vivem em arquivos lado a lado com os
versionados, mas **não são commitados** (estão no `.gitignore`). Eles são carregados
automaticamente pelos configs correspondentes:

| Arquivo local | Onde é carregado | Conteúdo típico |
|---------------|------------------|-----------------|
| `git/.config/git/local` | incluído por `git config` (`[include] path = local`) | `user.name`, `user.email`, `user.signingkey` |
| `tmux/.config/tmux/local.conf` | `source-file -q` no `tmux.conf` | atalhos/binds da máquina |
| `nvim/.config/nvim/lua/config/local.lua` | `require("config.local")` nos plugins | caminhos/vaults do obsidian, etc. |
| `shellrc.d/.shellrc.d/99-local.sh` | bash + shellrc | secrets, `export` de ambiente |
| `bash/.bashrc.d/99-local.bashrc` | `.bashrc` | overrides do bash |
| `zsh/.zshrc.d/99-local.zsh` | `.zshrc` | overrides do zsh |

Para criar um arquivo local novo:

1. Acrescente a entrada correspondente no `.gitignore`.
2. Faça o config "donos" carregá-lo tolerando ausência (ex.: `source-file -q`, `[[ -f ... ]]`, `pcall`).
3. Crie o arquivo local na sua máquina e rode `make stow` se ele estiver em um pacote stowed.

Cada arquivo local tem um modelo versionado `*.example` ao lado
(por exemplo `git/.config/git/local.example`, `tmux/.config/tmux/local.conf.example`).
Copie o modelo e personalize na sua máquina:

```bash
cp git/.config/git/local.example git/.config/git/local
cp tmux/.config/tmux/local.conf.example tmux/.config/tmux/local.conf
```
