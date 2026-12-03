-- Eventos automáticos (autocmds) carregados no evento VeryLazy
-- Remove o grupo padrão do LazyVim que liga spell+wrap pra markdown/gitcommit
-- (substituímos abaixo só com spell, sem o wrap).

vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Separador de splits (:vs / :sp) - tom terroso que combina com o tema
local function set_win_separator_hl()
  vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#a36a4b" })
  vim.api.nvim_set_hl(0, "VertSplit", { link = "WinSeparator" })
end

vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
  group = vim.api.nvim_create_augroup("mine_ui_winsep", { clear = true }),
  callback = set_win_separator_hl,
})
set_win_separator_hl()

-- Liga corretor ortográfico pt+en só em markdown e gitcommit
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("mine_spell", { clear = true }),
  pattern = { "markdown", "gitcommit" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = { "pt", "en" }
  end,
})

-- Fecha a dashboard do snacks quando um arquivo real é aberto.
-- O fugitive (e outros fluxos que abrem splits) cria janelas novas sem
-- reposicionar a dashboard, deixando-a órfã na janela original.
-- bwipeout (nvim_buf_delete) em vez de só fechar a janela: dispara o
-- BufWipeout do snacks, que remove o augroup do WinResized — evita
-- "Invalid window id" se a janela da dashboard for redimensionada depois.
vim.api.nvim_create_autocmd("BufEnter", {
  group = vim.api.nvim_create_augroup("mine_close_dashboard", { clear = true }),
  callback = function(ev)
    local buf = ev.buf
    -- Só fecha ao entrar em arquivo real, não na própria dashboard
    if vim.bo[buf].ft == "snacks_dashboard" or vim.bo[buf].buftype ~= "" then
      return
    end
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      local wbuf = vim.api.nvim_win_get_buf(win)
      if vim.bo[wbuf].ft == "snacks_dashboard" then
        -- Remove primeiro os resize-hooks do snacks: ao fechar a janela, o
        -- WinResized interno tenta ler `self.win` (invalid window id).
        pcall(vim.api.nvim_clear_autocmds, {
          group = "snacks_dashboard",
          event = { "WinResized", "VimResized" },
        })
        -- bwipeout (não só fechar a janela): dispara o BufWipeout do snacks,
        -- que limpa o augroup restante e evita janelas órfãs.
        vim.api.nvim_win_close(win, true)
        pcall(vim.api.nvim_buf_delete, wbuf, { force = true })
      end
    end
  end,
})
