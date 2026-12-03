-- snacks.nvim: coleção de funcionalidades modulares do LazyVim:

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      bigfile = { enabled = true },
      dashboard = { enabled = true },
      explorer = { enabled = false },
      indent = { enabled = true },
      input = { enabled = true },
      notifier = {
        enabled = true,
        timeout = 4000,
        margin = { top = 0, right = 0, bottom = 1 },
        padding = true,
      },
      picker = { enabled = true },
      quickfile = { enabled = true },
      scratch = { enabled = true },
      lazygit = { enabled = true },
      scope = { enabled = true },
      rename = { enabled = true },
      scroll = { enabled = false },
      statuscolumn = { enabled = true },
      styles = {
        notification = { wo = { wrap = true } },
      },
      terminal = { enabled = true },
      toggle = { enabled = true },
      words = { enabled = true },
      zen = { enabled = true },
    },
    keys = {
      -- Removido pois disputa com o vim-fugitive.
      { "<leader>gs", false },
      { "<leader>gd", false },
      { "<leader>gD", false },
      { "<leader>gS", false },
      {
        "<leader>fH",
        function()
          require("snacks").picker.files({ hidden = true, ignored = true })
        end,
        desc = "Find Files (hidden + ignored)",
      },
      {
        "<leader>zz",
        function()
          Snacks.zen()
        end,
        desc = "Toggle Zen Mode",
      },
      {
        "<leader>zm",
        function()
          Snacks.zen.zoom()
        end,
        desc = "Zoom/Maximize Window",
      },
      {
        "<leader>zs",
        function()
          Snacks.scratch()
        end,
        desc = "Open Scratchpad",
      },
      {
        "<leader>gg",
        function()
          Snacks.lazygit()
        end,
        desc = "Lazygit UI",
      },
      {
        "<leader>gc",
        function()
          Snacks.picker.git_log()
        end,
        desc = "Git Commits (picker)",
      },
      {
        "<leader>gt",
        function()
          Snacks.picker.git_status()
        end,
        desc = "Git Status (picker)",
      },
      {
        "<leader>cR",
        function()
          Snacks.rename.rename_file()
        end,
        desc = "Rename File (LSP)",
      },
      {
        "]]",
        function()
          Snacks.words.jump(1, true)
        end,
        desc = "Next Reference",
      },
      {
        "[[",
        function()
          Snacks.words.jump(-1, true)
        end,
        desc = "Prev Reference",
      },
    },
  },
}
