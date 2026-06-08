-- ============================================================
-- plugins/telescope.lua — Fuzzy finder
-- Replaces: GotoFile, FindInPath, FileStructurePopup, RecentFiles,
--           GotoSymbol, GotoClass, and various IDE search actions
-- ============================================================

return {
  {
    "nvim-telescope/telescope.nvim",
    branch       = "master",
    cmd          = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond  = function()
          return vim.fn.executable("make") == 1
        end,
      },
      "nvim-telescope/telescope-ui-select.nvim", -- uses telescope for vim.ui.select
      "nvim-tree/nvim-web-devicons",
    },
    keys         = {
      -- ── Files (mirrors <leader>f* from IdeaVim) ─────────────
      { "<leader>ff",       "<cmd>Telescope find_files<cr>",            desc = "Find files" },
      { "<leader>fr",       "<cmd>Telescope oldfiles<cr>",              desc = "Recent files" },
      { "<leader><leader>", "<cmd>Telescope oldfiles<cr>",              desc = "Recent files" },
      { "<leader>fs",       "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "Workspace symbols" },
      { "<leader>fc",       "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "Goto class / symbol" },
      { "<leader>fa",       "<cmd>Telescope commands<cr>",              desc = "Commands (actions)" },
      { "<leader>fu",       "<cmd>Telescope lsp_references<cr>",        desc = "Find usages" },
      { "<leader>fU",       "<cmd>Telescope lsp_references<cr>",        desc = "Find usages in file" },

      -- ── Search ───────────────────────────────────────────────
      -- Note: native '/' search kept; use these for project search
      { "\\\\",             "<cmd>Telescope live_grep<cr>",             desc = "Find in path" },
      { "<leader>/",        "<cmd>Telescope live_grep<cr>",             desc = "Find in path" },
      { "<leader>\\",       "<cmd>Telescope lsp_document_symbols<cr>",  desc = "File structure" },

      -- ── Show (mirrors <leader>s* from IdeaVim) ──────────────
      { "<leader>su",       "<cmd>Telescope lsp_references<cr>",        desc = "Show usages" },
      { "<leader>sb",       "<cmd>Telescope marks<cr>",                 desc = "Show bookmarks/marks" },
      { "<leader>si",       "<cmd>Telescope lsp_implementations<cr>",   desc = "Show implementations" },

      -- ── Misc ─────────────────────────────────────────────────
      { "''",               "<cmd>Telescope commands<cr>",              desc = "Commands" },
      { "||",               "<cmd>Telescope oldfiles<cr>",              desc = "Recent locations" },
    },
    config       = function()
      local telescope = require("telescope")
      local actions   = require("telescope.actions")

      telescope.setup({
        defaults = {
          sorting_strategy     = "ascending",
          layout_config        = {
            horizontal = { prompt_position = "top", preview_width = 0.55 },
          },
          mappings             = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
              ["<Esc>"] = actions.close,
              ["<C-u>"] = false, -- allow clearing the prompt with C-u
            },
          },
          file_ignore_patterns = {
            "node_modules", ".git/", "target/", "dist/", ".cache/",
          },
        },
        pickers = {
          find_files = { hidden = true },
          live_grep  = { additional_args = { "--hidden" } },
        },
        extensions = {
          fzf = {
            fuzzy                   = true,
            override_generic_sorter = true,
            override_file_sorter    = true,
            case_mode               = "smart_case",
          },
          ["ui-select"] = {
            require("telescope.themes").get_dropdown(),
          },
        },
      })

      telescope.load_extension("fzf")
      telescope.load_extension("ui-select")
    end,
  },
}
