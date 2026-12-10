# Taskwarrior — colinha

Os comandos abaixo são os aliases do `40-task.sh`; cada um espelha o
subcomando real (`tstart` = `task start`). Use `thelp` para abrir esta colinha
e `tman` para o manual completo.

## Capturar

```bash
tadd "descrição"                 # vai para a inbox
tadd "descrição" due:friday      # com prazo
tadd "descrição" +tag            # com tag
tadd "descrição" project:work    # projeto explícito
```

Regra: capture primeiro, decida depois. `tadd` sem projeto sempre cai na inbox.

## Consultar e filtrar

```bash
tlist                            # tudo que está aberto
tlist project:work               # por projeto
tlist +quick                     # por tag
tlist due.before:tomorrow        # filtrando por data
tnext                            # mais urgentes (esconde +someday)
tinfo 12                         # todos os detalhes da tarefa 12
tall                             # inclui concluídas e deletadas
```

## Ciclo de vida

```bash
tstart 12                        # marca como ativa
tstop 12
tdone 12
tmodify 12 project:work priority:H due:2026-12-18
tannotate 12 "depende do roteador"
tlog "reunião de segunda" project:work   # registra algo já feito
tundo                            # desfaz a última alteração
tdelete 12                       # pede confirmação de propósito
```

## Datas

```bash
due:tomorrow      due:today       due:eom          due:eoy
due:2026-12-18    due:friday      due:1w
scheduled:monday  wait:2027-01-01
```

`due` é prazo real. `scheduled` é "quero começar nesse dia". `wait` esconde a
tarefa até a data, sem apagá-la.

## Relatórios

```bash
ttoday      # due/scheduled para hoje ou marcadas +next
tweek       # próximos 7 dias
tinbox      # caixa de entrada (meta: zero)
tquick      # ganhos rápidos, tag +quick
tsomeday    # tag +someday
treview     # revisão semanal completa
tstats      # pendentes x concluídas nesta semana
tsummary    # progresso por projeto
tcalendar   # visão de calendário

trecurring  # templates de tarefas recorrentes
twaiting    # escondidas por wait: até a data
tblocked    # bloqueadas por depends
tready      # prontas para fazer
toverdue    # atrasadas
tcompleted  # concluídas (diferente de tdone, que conclui)
tactive     # em andamento (start)
```

## Backup

```bash
tbackup                          # export + commit local + push para tasks/taskwarrior-backup
```

O timer `task-backup.timer` roda sozinho todo dia às 12h. Falha de push não
derruba o backup local; o próximo envio recupera.

## Aprender

```bash
thelp                            # esta colinha
tman                             # man task
tconfig                          # ver/alterar configuração
tshow                            # configuração efetiva (somente leitura)
tprojects                        # projetos existentes
ttags                            # tags existentes
tcount                           # quantas tarefas batem com um filtro
thistory                         # histórico mensal
tcalc 2025-02-11T18:23:21Z       # calculadora de datas (não cria tarefa)
tdiagnostics                     # diagnóstico do banco
texport                          # dump JSON (é o que o tbackup usa)
```

## Ritual

- Manhã: `ttoday` e escolha 3 (1 `tquick`, 1 `tnext`, 1 admin).
- Durante o dia: tudo que aparecer vira `tadd "..."`.
- Sexta: `treview`, esvaziar `tinbox`, `tsomeday` no que morreu, `tstats` para ver o placar.
