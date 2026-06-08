-- ============================================================
-- plugins/colorscheme.lua
-- To switch themes: disable catppuccin's vim.cmd.colorscheme call
-- and set lazy = false on tokyonight, then call its colorscheme.
-- ============================================================

return {

  -- ── Catppuccin (ACTIVE) ────────────────────────────────────
  {
    "catppuccin/nvim",
    name     = "catppuccin",
    priority = 1000, -- load before all other plugins
    config   = function()
      require("catppuccin").setup({
        flavour = "mocha", -- latte | frappe | macchiato | mocha
        background = { light = "latte", dark = "mocha" },
        transparent_background = true,
        show_end_of_buffer = true,
        term_colors = true,
        dim_inactive = { enabled = false },
        integrations = {
          bufferline       = true,
          cmp              = true,
          flash            = true,
          gitsigns         = true,
          harpoon          = true,
          illuminate       = { enabled = true },
          indent_blankline = { enabled = true },
          lsp_trouble      = true,
          mason            = true,
          neogit           = true,
          noice            = true,
          notify           = true,
          nvimtree         = true,
          telescope        = { enabled = true },
          treesitter       = true,
          ufo              = true,
          which_key        = true,
          native_lsp       = {
            enabled = true,
            virtual_text = {
              errors      = { "italic" },
              hints       = { "italic" },
              warnings    = { "italic" },
              information = { "italic" },
            },
            underlines = {
              errors      = { "underline" },
              hints       = { "underline" },
              warnings    = { "underline" },
              information = { "underline" },
            },
            inlay_hints = { background = true },
          },
        },
        custom_highlights = function(colors)
          return {
            -- Uses 'sp' (special color) to tint ONLY the underline channel.
            -- This keeps lines perfectly visible even with your transparent background!
            RustowlGreen                = { underline = true, sp = colors.green },
            RustowlBlue                 = { underline = true, sp = colors.sapphire },
            RustowlPurple               = { underline = true, sp = colors.pink },
            RustowlYellow               = { underline = true, sp = colors.peach },
            RustowlRed                  = { underline = true, sp = colors.red },

            -- 2. THE FIX: Force the empty spaces behind the angles to be transparent
            -- Native Neovim tab bar container
            TabLineFill                 = { bg = "none" },

            -- If you are using 'bufferline.nvim' (highly likely for angled tabs):
            BufferLineFill              = { bg = "none" },
            BufferLineBackground        = { bg = "none" },
            BufferLineSeparator         = { fg = colors.surface0, bg = "none" },
            BufferLineSeparatorVisible  = { fg = colors.surface0, bg = "none" },
            BufferLineSeparatorSelected = { fg = colors.base, bg = "none" },
          }
        end,
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- ── Tokyo Night (INACTIVE) ─────────────────────────────────
  -- To activate: set lazy = false, comment out catppuccin's colorscheme call,
  -- and add vim.cmd.colorscheme("tokyonight") below the setup call.
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      style       = "night", -- storm | night | moon | day
      transparent = false,
      styles      = {
        sidebars = "dark",
        floats   = "dark",
      },
    },
  },

}
