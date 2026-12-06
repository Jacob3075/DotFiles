return {
  "Bekaboo/dropbar.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",              -- For gorgeous file/symbol icons
    "nvim-telescope/telescope-fzf-native.nvim", -- Enables ultra-fast fuzzy filtering in menus
  },
  event = { "BufReadPost", "BufNewFile" },      -- Lazy load when opening a file
  config = function()
    local dropbar = require("dropbar")
    local api = require("dropbar.api")

    dropbar.setup({
      bar = {
        -- Performance tuning: stops lag if you hold down 'j' or 'k' to scroll rapidly
        update_debounce = 40,

        -- Controls what windows/buffers get breadcrumbs
        enable = function(buf, win, _)
          if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_win_is_valid(win) then
            return false
          end
          -- Skip special windows like terminals, quickfix lists, or oil.nvim
          if vim.fn.win_gettype(win) ~= "" or vim.bo[buf].ft == "help" then
            return false
          end
          -- Only enable if Treesitter, LSP, or Markdown is active
          return vim.bo[buf].ft == "markdown"
              or pcall(vim.treesitter.get_parser, buf)
              or not vim.tbl_isempty(vim.lsp.get_clients({ bufnr = buf }))
        end,
      },
      menu = {
        -- Dropdown appearance configurations
        preview = true, -- Previews the symbol location in the background as you hover
        keymaps = {
          -- Navigate the dropdown menu with standard movements
          ["<CR>"] = api.confirm,
          ["i"] = api.finish,
          ["<Esc>"] = api.close,
          ["q"] = api.close,
        },
      },
    })

    -- ── KEYMAPS (The real magic) ───────────────────────────────────────────
    -- Trigger "Keyboard Click Mode" to jump through breadcrumbs without a mouse
    vim.keymap.set("n", "<leader>;", api.pick, { desc = "Pick winbar symbols" })

    -- Context hopping: instantly jump your cursor to the start of the current function/class scope
    vim.keymap.set("n", "[;", api.goto_context_start, { desc = "Go to start of current context" })
    vim.keymap.set("n", "];", api.select_next_context, { desc = "Select next context" })

    -- OPTIONAL: Replace Neovim's native selection menu with Dropbar's gorgeous dropdown
    vim.ui.select = require("dropbar.utils.menu").select
  end,
}
