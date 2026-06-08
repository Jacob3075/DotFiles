-- ============================================================
-- plugins/tools.lua — Miscellaneous tools
-- golden-ratio (auto window sizing) · text-case.nvim (string manipulation)
--
-- Mirrors the ;gt / ;ga GoldenRatio and ;sc / ;sm StringManipulation
-- bindings from IdeaVim config.
-- ============================================================

return {

  -- ── dm1try/golden_ratio ────────────────────────────────────
  -- Auto-resizes the focused split to the golden ratio.
  -- Replaces actions.GoldenRationToggleAction / GoldenRationApplyAction

  -- ── text-case.nvim ─────────────────────────────────────────
  -- String case conversion and manipulation.
  -- Replaces StringManipulation plugin from IdeaVim.
  -- Mirrors ;sc / ;sm / ;sC bindings.
  {
    "johmsalas/text-case.nvim",
    dependencies = "nvim-telescope/telescope.nvim",
    event        = "VeryLazy",
    keys         = {
      -- Full menu via Telescope (mirrors ;sm StringManipulation.Group.Main)
      { ";sm", "<cmd>TextCaseOpenTelescope<cr>", mode = { "n", "v" }, desc = "String manipulation menu" },
      -- Quick case switch (mirrors ;sc SwitchCase)
      { ";sc", "<cmd>TextCaseOpenTelescope<cr>", mode = { "n", "v" }, desc = "Switch case" },
      -- Direct camelCase (mirrors ;sC ToCamelCase)
      {
        ";sC",
        function() require("textcase").current_word("to_camel_case") end,
        desc = "To camelCase",
      },
      -- Other common conversions (all available via ;sm menu too)
      {
        ";ss",
        function() require("textcase").current_word("to_snake_case") end,
        desc = "To snake_case",
      },
      {
        ";su",
        function() require("textcase").current_word("to_upper_case") end,
        desc = "To UPPER_CASE",
      },
    },
    config       = function()
      require("textcase").setup()
      require("telescope").load_extension("textcase")
    end,
  },

}
