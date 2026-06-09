-- ============================================================
-- plugins/which-key.lua — Key binding hints
-- Registers all <leader> group names so which-key shows clean labels
-- instead of raw mappings. Groups mirror your IdeaVim config structure.
-- ============================================================

return {
  {
    "folke/which-key.nvim",
    event  = "VeryLazy",
    opts   = {
      preset = "modern",
      delay  = 300, -- ms before popup appears
      icons  = { mappings = true },
      win    = { border = "rounded" },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)

      -- ── Leader groups ──────────────────────────────────────
      wk.add({
        -- Top-level leader groups
        { "<leader>c",  group = "Close" },
        { "<leader>d",  group = "Debug" },
        { "<leader>db", group = "Breakpoints" },
        { "<leader>f",  group = "Find / GoTo" },
        { "<leader>g",  group = "Generate" },
        { "<leader>i",  group = "Info / Inspect" },
        { "<leader>n",  group = "New" },
        { "<leader>q",  group = "Quickfix" },
        { "<leader>r",  group = "Refactor" },
        { "<leader>s",  group = "Show" },
        { "<leader>t",  group = "Terminal" },
        { "<leader>v",  group = "VCS / Git" },
        { "<leader>w",  group = "Window / Splits" },

        { "g",          group = "GoTo" },

        -- Plugin shortcut group (; prefix)
        { ";",          group = "Plugin shortcuts" },

        -- Navigation brackets
        { "[",          group = "Previous" },
        { "]",          group = "Next" },

        -- z prefix (repurposed in your config)
        { "z",          group = "Fold / Misc" },

        -- Comma prefix (run/debug)
        { ",",          group = "Run / Debug" },
        { ",d",         group = "Debug actions" },
        { ",db",        group = "Breakpoints" },

        { "<leader>e",  desc = "Toggle explorer" },
        { "<leader>E",  desc = "Reveal in explorer" },
        { "<leader>ed", desc = "Show error description" },
        { "<leader>u",  desc = "Toggle undo tree" },
      })
    end,
  },
}
