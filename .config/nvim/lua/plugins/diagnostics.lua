-- ============================================================
-- plugins/diagnostics.lua — Diagnostics panel
-- trouble.nvim — replaces IntelliJ's Problems panel
--
-- [e / ]e for inline navigation are in lsp.lua (vim.diagnostic.goto_*)
-- This file handles the panel view and bulk navigation.
-- ============================================================

return {
  {
    "folke/trouble.nvim",
    version      = "v3.*",
    cmd          = "Trouble",
    dependencies = "nvim-tree/nvim-web-devicons",
    keys = {
      -- Mirrors <leader>ic InspectCode from IdeaVim
      {
        "<leader>ic",
        "<cmd>Trouble diagnostics toggle<cr>",
        desc = "Inspect code / diagnostics",
      },
      -- Document-level diagnostics only
      {
        "<leader>id",
        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
        desc = "Document diagnostics",
      },
      -- LSP references/definitions in Trouble panel
      {
        "<leader>sU",
        "<cmd>Trouble lsp_references toggle<cr>",
        desc = "Show usages (Trouble)",
      },
      -- Quickfix and loclist
      {
        "<leader>qf",
        "<cmd>Trouble qflist toggle<cr>",
        desc = "Quickfix list",
      },
    },
    opts = {
      modes = {
        diagnostics = {
          auto_close = false,
          auto_open  = false,
          auto_preview = true,
        },
      },
    },
  },
}
