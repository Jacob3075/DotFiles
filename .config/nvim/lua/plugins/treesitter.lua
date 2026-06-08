-- ============================================================
-- plugins/treesitter.lua — Syntax, text objects, movement
-- Foundation for highlighting, folding, and smart text objects
-- ============================================================

return {
  {
    "nvim-treesitter/nvim-treesitter",
    version      = false,
    build        = ":TSUpdate",
    event        = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    opts         = {

      -- Parsers to always keep installed
      ensure_installed      = {
        "lua", "vim", "vimdoc", "query", -- neovim config
        "rust", "go", "gomod", "gosum",  -- primary languages
        "python", "javascript", "typescript",
        "html", "css", "json", "jsonc",
        "yaml", "toml", "markdown", "markdown_inline",
        "bash", "dockerfile",
      },
      auto_install          = true,

      highlight             = { enable = true },
      indent                = { enable = true },

      -- ── Incremental Selection ────────────────────────────
      -- Replaces IdeaVim's <C-S-w> EditorSelectWord
      incremental_selection = {
        enable  = true,
        keymaps = {
          init_selection    = "<C-S-w>",
          node_incremental  = "<C-S-w>",
          scope_incremental = false,
          node_decremental  = "<C-S-b>",
        },
      },

      -- ── Text Objects ─────────────────────────────────────
      -- Replaces argtextobj + textobj-entire from IdeaVim
      textobjects           = {
        select = {
          enable    = true,
          lookahead = true, -- jump forward to next object automatically
          keymaps   = {
            ["aa"] = { query = "@parameter.outer", desc = "Around argument" },
            ["ia"] = { query = "@parameter.inner", desc = "Inner argument" },
            ["af"] = { query = "@function.outer", desc = "Around function" },
            ["if"] = { query = "@function.inner", desc = "Inner function" },
            ["ac"] = { query = "@class.outer", desc = "Around class" },
            ["ic"] = { query = "@class.inner", desc = "Inner class" },
            ["al"] = { query = "@loop.outer", desc = "Around loop" },
            ["il"] = { query = "@loop.inner", desc = "Inner loop" },
            ["ab"] = { query = "@block.outer", desc = "Around block" },
            ["ib"] = { query = "@block.inner", desc = "Inner block" },
          },
        },
        -- ── Navigation ───────────────────────────────────
        -- Note: [m/]m kept to match IdeaVim MethodUp/MethodDown
        -- Note: [[/]] are reserved for jump list (see config/keymaps.lua)
        move = {
          enable              = true,
          set_jumps           = true,
          goto_next_start     = {
            ["]m"] = { query = "@function.outer", desc = "Next method start" },
            ["]K"] = { query = "@class.outer", desc = "Next class start" },
          },
          goto_next_end       = {
            ["]M"] = { query = "@function.outer", desc = "Next method end" },
          },
          goto_previous_start = {
            ["[m"] = { query = "@function.outer", desc = "Prev method start" },
            ["[K"] = { query = "@class.outer", desc = "Prev class start" },
          },
          goto_previous_end   = {
            ["[M"] = { query = "@function.outer", desc = "Prev method end" },
          },
        },
        -- ── Swap Arguments ───────────────────────────────
        swap = {
          enable        = true,
          swap_next     = { ["<leader>sa"] = "@parameter.inner" },
          swap_previous = { ["<leader>sA"] = "@parameter.inner" },
        },
      },
    }
  },
}
