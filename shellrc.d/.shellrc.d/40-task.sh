# Taskwarrior — comandos de uso diário (bash + zsh)
#
# Regra dos nomes: `t` + subcomando real. Assim o alias ensina a sintaxe do
# Taskwarrior — quando você cansar do atalho, o comando de verdade já é óbvio.
# Carregado por ~/.bashrc via ~/.shellrc.d/*.sh.

# Captura e consulta
tadd()     { task add project:inbox "$@"; }
tlist()    { task list "$@"; }
tnext()    { task next "$@"; }
ttoday()   { task today "$@"; }
tweek()    { task week "$@"; }
tinbox()   { task inbox "$@"; }
tquick()   { task quick "$@"; }
tsomeday() { task someday "$@"; }
treview()  { task review "$@"; }

# Relatórios extras
trecurring()  { task recurring "$@"; }
twaiting()    { task waiting "$@"; }
tblocked()    { task blocked "$@"; }
tready()      { task ready "$@"; }
toverdue()    { task overdue "$@"; }
tcompleted()  { task completed "$@"; }
tactive()     { task active "$@"; }

# Ciclo de vida
tstart()    { task start "$@"; }
tstop()     { task stop "$@"; }
tdone()     { task done "$@"; }
tmodify()   { task modify "$@"; }
tdelete()   { task delete "$@"; }
tundo()     { task undo "$@"; }
tlog()      { task log "$@"; }
tannotate() { task annotate "$@"; }

# Inspeção e aprendizado
tall()      { task all "$@"; }
tinfo()     { task info "$@"; }
tprojects() { task projects "$@"; }
ttags()     { task tags "$@"; }
tcount()    { task count "$@"; }
tconfig()   { task config "$@"; }
tcalendar() { task calendar "$@"; }
tsummary()  { task summary "$@"; }
thistory()  { task history.monthly "$@"; }
tshow()        { task show "$@"; }
tcalc()        { task calc "$@"; }
tdiagnostics() { task diagnostics "$@"; }
texport()      { task export "$@"; }
tman()      { man task; }

# Placar: pendentes x concluídas na semana corrente
tstats() {
  local pending done_week
  pending=$(task status:pending count 2>/dev/null)
  done_week=$(task status:completed end.after:sow count 2>/dev/null)
  printf 'Pendentes: %s | Concluídas esta semana: %s\n' "$pending" "$done_week"
}

# Colinha em pt-BR (fonte em ~/.dotfiles/docs/taskwarrior-cheatsheet.md)
thelp() {
  local doc="$HOME/.dotfiles/docs/taskwarrior-cheatsheet.md"
  if command -v bat >/dev/null 2>&1; then
    bat --paging=always "$doc"
  else
    "${PAGER:-less}" "$doc"
  fi
}

# Backup versionado (script em ~/.local/bin/task-backup)
tbackup() { task-backup; }
