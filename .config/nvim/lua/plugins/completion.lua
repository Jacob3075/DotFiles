-- ============================================================
-- plugins/completion.lua — Completion stack
-- blink.cmp (engine) · LuaSnip (snippets) · friendly-snippets (snippet library)
--
-- Note: blink.cmp's auto_brackets is disabled because nvim-autopairs
-- handles bracket/quote closing. If you remove autopairs, set
-- completion.accept.auto_brackets.enabled = true here instead.
-- ============================================================

return {

  -- ── LuaSnip ────────────────────────────────────────────────
  {
    "L3MON4D3/LuaSnip",
    version      = "v2.*",
    build        = "make install_jsregexp",
    dependencies = {
      -- Large collection of pre-made snippets for most languages
      "rafamadriz/friendly-snippets",
    },
    config       = function()
      -- Load VSCode-style snippets from friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()

      local ls = require("luasnip")
      ls.config.set_config({
        history             = true, -- allow jumping back into previous snippets
        updateevents        = "TextChanged,TextChangedI",
        delete_check_events = "TextChanged",
        enable_autosnippets = false,
      })
    end,
  },

  -- ── blink.cmp ──────────────────────────────────────────────
  {
    "saghen/blink.cmp",
    version      = "*",
    event        = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
      "L3MON4D3/LuaSnip",
      "saghen/blink.lib",
    },
    opts         = {
      -- ── Keymaps ────────────────────────────────────────────
      -- <C-j>/<C-k> for selection matches your insert-mode movement muscle memory.
      -- They fall back to normal movement when the menu is not open.
      keymap = {
        preset        = "none", -- define all keymaps explicitly
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"]     = { "hide", "fallback" },
        ["<CR>"]      = { "accept", "fallback" },
        ["<C-j>"]     = { "select_next", "fallback" },
        ["<C-k>"]     = { "select_prev", "fallback" },
        ["<C-b>"]     = { "scroll_documentation_up", "fallback" },
        ["<C-f>"]     = { "scroll_documentation_down", "fallback" },
        -- Snippet jumping
        ["<Tab>"]     = { "snippet_forward", "fallback" },
        ["<S-Tab>"]   = { "snippet_backward", "fallback" },
      },

      appearance = {
        nerd_font_variant = "mono",
      },

      -- ── Sources ────────────────────────────────────────────
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },

      -- ── Snippets ───────────────────────────────────────────
      snippets = {
        preset = "luasnip",
      },

      -- ── Completion Behaviour ───────────────────────────────
      completion = {
        accept = {
          -- Disabled: nvim-autopairs handles bracket closing instead
          auto_brackets = { enabled = false },
        },
        menu = {
          draw = {
            -- Show treesitter-powered type info in the menu
            treesitter = { "lsp" },
            columns    = {
              { "label",     "label_description", gap = 1 },
              { "kind_icon", "kind" },
            },
          },
        },
        documentation = {
          auto_show          = true,
          auto_show_delay_ms = 200,
        },
        ghost_text = { enabled = true }, -- inline preview of selected item
      },

      -- ── Signature Help ─────────────────────────────────────
      -- Shows function signature as you type arguments
      signature = { enabled = true },
    },
  },

}
