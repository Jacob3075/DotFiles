-- ============================================================
-- plugins/coding.lua — Higher-level coding tools
-- refactoring.nvim · neotest · move.nvim (statement moving)
--
-- Refactoring mirrors the <leader>r* group from IdeaVim.
-- Note: LSP-based rename (<leader>rn) is in lsp.lua.
-- Language-specific neotest adapters added in language files.
-- ============================================================

return {

  -- ── refactoring.nvim ───────────────────────────────────────
  -- Partial replacement for IntelliJ's refactoring menu.
  -- Covers: ExtractFunction, ExtractVariable, InlineVariable.
  -- More complex refactors (IntroduceField, ChangeSignature) come
  -- from LSP code actions (<CR><CR>) where the language server supports them.

  -- ── neotest ────────────────────────────────────────────────
  -- Replaces ShowRecentTests and RunClass test functionality.
  -- Adapters for specific languages added in their own files.
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/nvim-nio",
    },
    keys = {
      -- Mirrors ,t ShowRecentTests
      { ",t",  function() require("neotest").summary.toggle() end,                 desc = "Test: toggle summary" },
      -- Mirrors ,r Run (nearest test)
      { ",rt", function() require("neotest").run.run() end,                        desc = "Test: run nearest" },
      -- Mirrors ,c RunClass (run file)
      { ",c",  function() require("neotest").run.run(vim.fn.expand("%")) end,      desc = "Test: run file" },
      -- Run last test again
      { ",rl", function() require("neotest").run.run_last() end,                   desc = "Test: run last" },
      -- Debug nearest test via DAP
      { ",dc", function() require("neotest").run.run({ strategy = "dap" }) end,    desc = "Test: debug nearest" },
      -- Output panel
      { ",to", function() require("neotest").output.open({ enter = true }) end,    desc = "Test: output" },
    },
    opts = {
      -- Language adapters are registered here.
      -- Example (uncomment when adding Go support):
      --   adapters = {
      --     require("neotest-go"),
      --   },
      adapters = {},
      status   = { virtual_text = true },
      output   = { open_on_run = true },
      quickfix = { open = false },
    },
  },

  -- ── move.nvim ──────────────────────────────────────────────
  -- Replaces IdeaVim MoveStatementUp / MoveStatementDown ([s / ]s)
  {
    "fedepujol/move.nvim",
    event = "VeryLazy",
    opts  = {},
    keys  = {
      -- Normal mode: move single line (mirrors [s / ]s from IdeaVim)
      { "[s", "<cmd>MoveLine(-1)<cr>",  desc = "Move statement up" },
      { "]s", "<cmd>MoveLine(1)<cr>",   desc = "Move statement down" },
      -- Visual mode: move selected block
      { "[s", "<cmd>MoveBlock(-1)<cr>", mode = "v",                  desc = "Move block up" },
      { "]s", "<cmd>MoveBlock(1)<cr>",  mode = "v",                  desc = "Move block down" },
    },
  },

}
