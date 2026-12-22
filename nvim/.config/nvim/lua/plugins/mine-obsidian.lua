-- obsidian.nvim: gerencia vaults do Obsidian dentro do Neovim: daily notes,
-- links [[wiki]], busca de notas, templates, workspace sync.
-- Lê a chave obsidian_work_path de lua/config/local.lua (não versionado)
-- ou usa ~/Documents/obsidian/personal/ como fallback.

-- Carrega configuração local (por máquina) se existir
local function local_config()
  local ok, cfg = pcall(require, "config.local")
  if ok then
    return cfg
  end
  return {}
end

return {
  {
    -- https://deepwiki.com/obsidian-nvim/obsidian.nvim/2.3-basic-usage
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    cmd = "Obsidian",
    event = { "VimEnter" },
    dependencies = { "nvim-lua/plenary.nvim" },
    ---@module "obsidian"
    ---@type obsidian.config
    opts = function()
      local cfg = local_config()
      local obsidian_path = cfg.obsidian_work_path or (vim.fn.expand("~") .. "/Documents/obsidian/personal/")

      return {
        workspaces = {
          {
            name = "main",
            path = obsidian_path,
          },
        },
        legacy_commands = false,
        -- render-markdown.nvim cuida da renderizacao; ui própria conflita
        ui = {
          enable = false,
        },

        -- Nomes legíveis a partir do título (sem timestamp)
        note_id_func = require("obsidian.builtin").title_id,

        -- Essas duas linhas devem andar juntas
        new_notes_location = "notes_subdir",
        notes_subdir = "References",

        daily_notes = {
          folder = "Journal/Daily",
          date_format = "YYYY/MM/YYYY-MM-DD",
          alias_format = "YYYY-MM-DD-ddd",
          workdays_only = false,
          default_tags = {},
          template = obsidian_path:gsub("/+$", "") .. "/System/Daily-Note-Template.md",
        },

        templates = {
          enabled = true,
          folder = "System/Templates",
          date_format = "YYYY-MM-DD",
          time_format = "HH:mm:ss",
        },

        -- Evita :Obsidian unique_note criar arquivos com timestamp
        unique_note = {
          enabled = false,
        }
      }
    end,
  },
}
