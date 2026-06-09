-- ============================================================
-- plugins/editor.lua — Core editing plugins
-- surround · Comment · vim-exchange · ReplaceWithRegister · vim-visual-multi
--
-- These are direct ports of the IdeaVim plugin equivalents.
-- ============================================================

return {

  -- ── nvim-surround ──────────────────────────────────────────
  -- Replaces IdeaVim 'surround' plugin
  -- ys{motion}{char} add · ds{char} delete · cs{old}{new} change
  {
    "kylechui/nvim-surround",
    version = "*",
    event   = "VeryLazy",
    opts    = {}, -- defaults are sensible, no changes needed
  },

  -- ── Comment.nvim ───────────────────────────────────────────
  -- Replaces IdeaVim 'commentary' plugin
  -- gcc toggle line · gbc toggle block · gc{motion} · gb{motion}
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    opts  = {
      -- Keep defaults: gcc, gbc, gc{motion}, gb{motion}
      -- Works with treesitter for correct comment strings per language
      pre_hook = function(ctx)
        -- Integration with nvim-ts-context-commentstring if present
        local ok, ts_comment = pcall(require, "ts_context_commentstring.integrations.comment_nvim")
        if ok then return ts_comment.create_pre_hook()(ctx) end
      end,
    },
  },

  -- ── vim-exchange ───────────────────────────────────────────
  -- Replaces IdeaVim 'exchange' plugin
  -- cx{motion} mark first · cx{motion} swap with second · cxx for line · X in visual
  {
    "tommcdo/vim-exchange",
    event = "VeryLazy",
  },

  -- ── vim-ReplaceWithRegister ─────────────────────────────────
  -- Replaces IdeaVim 'ReplaceWithRegister' plugin
  -- Note: default mapping is 'gr' which conflicts with LSP goto-references.
  -- Remapped to 'gR' here; grr (line) becomes gRR.
  {
    "inkarkat/vim-ReplaceWithRegister",
    event = "VeryLazy",
    init  = function()
      -- Override the default 'gr' mapping before the plugin loads
      vim.g.ReplaceWithRegister_key = "gR"
    end,
  },

  -- ── vim-visual-multi ───────────────────────────────────────
  -- Replaces IdeaVim 'multiple-cursors' plugin
  -- <A-j>/<A-k> add cursor below/above  (mirrors EditorCloneCaretBelow/Above)
  -- <C-n> select next occurrence of word
  -- <C-Up>/<C-Down> add cursors vertically
  {
    "mg979/vim-visual-multi",
    event = "VeryLazy",
    init  = function()
      -- Set before plugin loads
      vim.g.VM_maps = {
        ["Add Cursor Down"]    = "<A-j>",
        ["Add Cursor Up"]      = "<A-k>",
        ["Find Under"]         = "<C-n>",
        ["Find Subword Under"] = "<C-n>",
      }
      vim.g.VM_theme = "codedark"
    end,
  },

}
