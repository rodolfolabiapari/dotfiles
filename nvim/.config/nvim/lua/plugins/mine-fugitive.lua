-- vim-fugitive: interface git completa dentro do vim (status, diff, blame,
-- log, commit, rebase) usando comandos G*.

local function git(args)
  local out = vim.fn.systemlist(vim.list_extend({ "git" }, args))
  return vim.v.shell_error, out
end

local function notify_result(code, out)
  vim.notify(table.concat(out, "\n"), code == 0 and vim.log.levels.INFO or vim.log.levels.WARN)
end

local function pull_current_branch()
  local code, out = git({ "pull", "--ff-only" })
  notify_result(code, out)
end

local function merge_origin_default()
  local code, out = git({ "fetch", "origin", "--prune" })
  if code ~= 0 then
    return notify_result(code, out)
  end

  local code, out = git({ "symbolic-ref", "--quiet", "--short", "refs/remotes/origin/HEAD" })
  if code ~= 0 then
    return vim.notify("origin/HEAD indefinido (rode: git remote set-head origin -a)", vim.log.levels.ERROR)
  end

  code, out = git({ "merge", "--no-edit", out[1] })
  notify_result(code, out)
end

return {
  "tpope/vim-fugitive",
  cmd = { "G", "Git", "Gvdiffsplit", "Gdiffsplit", "Gwrite", "Gread", "Gedit" },
  keys = {
    { "<leader>gA", "<cmd>Git add -A<cr>", desc = "Git add all (fugitive)" },
    { "<leader>ga", "<cmd>Gwrite<cr>", desc = "Git add (Gwrite: :w + g add)" },
    { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git Blame" },
    { "<leader>gC", "<cmd>Git commit<cr>", desc = "Git commit (só staged) (fugitive)" },
    { "<leader>gca", "<cmd>Git commit --all<cr>", desc = "Git Commit All" },
    { "<leader>gD", "<cmd>Gvdiffsplit!<cr>", desc = "Git Diff 3-way (conflito)" },
    { "<leader>gd", "<cmd>Gvdiffsplit<cr>", desc = "Git Diff (Vertical)" },
    { "<leader>gl", "<cmd>Git log<cr>", desc = "Git Log" },
    { "<leader>gM", merge_origin_default, desc = "Git Merge origin/master (merge)" },
    { "<leader>gp", "<cmd>Git push<cr>", desc = "Git push (fugitive)" },
    { "<leader>gP", "<cmd>Git pull<cr>", desc = "Git Pull (rebase) (fugitive)" },
    { "<leader>grb", "<cmd>Git rebase -i<cr>", desc = "Git Rebase -i" },
    { "<leader>grc", "<cmd>Git rebase --continue<cr>", desc = "Rebase Continue" },
    { "<leader>gs", "<cmd>Git<cr>", desc = "Git (fugitive)" },
    { "<leader>gu", "<cmd>Git push -u origin HEAD<cr>", desc = "Git Push (nova branch, -u) (fugitive)" },
    { "<leader>gU", pull_current_branch, desc = "Git Pull branch atual (ff-only)" },

    -- Criar um atalho para o :GBrowse
    -- que nao funciona com o ssh, pelo jeito

    -- Atalho para MR: scripts/.local/bin/git-mr (push options do GitLab)
  },
}
