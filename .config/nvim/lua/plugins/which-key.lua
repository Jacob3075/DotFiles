-- ============================================================
-- plugins/which-key.lua — Key binding hints
-- Registers all <leader> group names so which-key shows clean labels
-- instead of raw mappings. Groups mirror your IdeaVim config structure.
-- ============================================================

return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts  = {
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
        { "<leader>a",  group = "AceJump/Flash" },
        { "<leader>b",  group = "Bookmarks/Marks" },
        { "<leader>c",  group = "Close" },
        { "<leader>d",  group = "Debug" },
        { "<leader>db", group = "Breakpoints" },
        { "<leader>e",  desc  = "Toggle explorer" },
        { "<leader>E",  desc  = "Reveal in explorer" },
        { "<leader>ed", desc  = "Show error description" },
        { "<leader>f",  group = "Find / GoTo" },
        { "<leader>g",  group = "Generate" },
        { "<leader>h",  desc  = "Window left" },
        { "<leader>i",  group = "Info / Inspect" },
        { "<leader>j",  desc  = "Window down" },
        { "<leader>k",  desc  = "Window up" },
        { "<leader>l",  desc  = "Window right" },
        { "<leader>n",  group = "New" },
        { "<leader>q",  group = "Quickfix" },
        { "<leader>r",  group = "Refactor" },
        { "<leader>s",  group = "Show" },
        { "<leader>t",  group = "Terminal" },
        { "<leader>u",  desc  = "Toggle undo tree" },
        { "<leader>v",  group = "VCS / Git" },
        { "<leader>w",  group = "Window / Splits" },

        -- GoTo group (g prefix)
        { "g",          group = "GoTo" },

        -- Plugin shortcut group (; prefix)
        { ";",          group = "Plugin shortcuts" },
        { ";a",         group = "AceJump (leader)" },
        { ";h",         group = "Harpoon" },
        { ";;",         group = "Harpoon slots" },

        -- Navigation brackets
        { "[",          group = "Previous" },
        { "]",          group = "Next" },

        -- z prefix (repurposed in your config)
        { "z",          group = "Fold / Misc" },

        -- Comma prefix (run/debug)
        { ",",          group = "Run / Debug" },
        { ",d",         group = "Debug actions" },
        { ",db",        group = "Breakpoints" },
      })
    end,
  },
}
