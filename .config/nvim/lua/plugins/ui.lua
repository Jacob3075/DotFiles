-- ============================================================
-- plugins/ui.lua — UI chrome
-- lualine · noice · nvim-notify · dressing · indent-blankline
-- ============================================================

local function macro_recording()
  local reg = vim.fn.reg_recording()
  return reg ~= "" and ("🔴 @" .. reg) or ""
end

return {

  -- ── Icons (dependency for most UI plugins) ─────────────────
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- ── Lualine ────────────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    event        = "VeryLazy",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts         = {
      options = {
        theme              = "auto",
        globalstatus       = true,
        disabled_filetypes = { statusline = { "dashboard", "alpha" } },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } }, -- relative path
        lualine_x = { macro_recording, "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ── nvim-notify ────────────────────────────────────────────
  -- Better notification popups; also used by noice
  {
    "rcarriga/nvim-notify",
    opts = {
      timeout           = 3000,
      stages            = "fade_in_slide_out",
      render            = "wrapped-compact",
      max_height        = function() return math.floor(vim.o.lines * 0.75) end,
      max_width         = function() return math.floor(vim.o.columns * 0.75) end,
      on_open           = function(win)
        vim.api.nvim_win_set_config(win, { zindex = 100 })
      end,
      -- Match catppuccin mocha base colour
      background_colour = "#1e1e2e",
    },
    init = function()
      vim.notify = require("notify")
    end,
  },

  -- ── Noice ──────────────────────────────────────────────────
  -- Replaces the default cmdline, messages, and popup-menu UI
  {
    "folke/noice.nvim",
    event        = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts         = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"]                = true,
          ["cmp.entry.get_documentation"]                  = true,
        },
      },
      routes = {
        -- Send short write messages to the mini view instead of a popup
        {
          filter = {
            event = "msg_show",
            any   = {
              { find = "%d+L, %d+B" },
              { find = "; after #%d+" },
              { find = "; before #%d+" },
            },
          },
          view = "mini",
        },
      },
      presets = {
        bottom_search         = true, -- classic bottom search bar
        command_palette       = true, -- position cmdline + popupmenu together
        long_message_to_split = true,
      },
    },
  },

  -- ── Dressing ───────────────────────────────────────────────
  -- Improves vim.ui.select / vim.ui.input (rename dialogs, code actions, etc.)
  {
    "stevearc/dressing.nvim",
    lazy = true,
    init = function()
      ---@diagnostic disable-next-line: duplicate-set-field
      vim.ui.select = function(...)
        require("lazy").load({ plugins = { "dressing.nvim" } })
        return vim.ui.select(...)
      end
      ---@diagnostic disable-next-line: duplicate-set-field
      vim.ui.input = function(...)
        require("lazy").load({ plugins = { "dressing.nvim" } })
        return vim.ui.input(...)
      end
    end,
  },

  -- ── Indent Guides ──────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    main  = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts  = {
      indent = { char = "│" },
      scope  = { enabled = true },
    },
  },

}
