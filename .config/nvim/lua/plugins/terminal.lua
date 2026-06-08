-- ============================================================
-- plugins/terminal.lua — Floating/split terminal
-- toggleterm.nvim
--
-- Replaces IntelliJ's built-in terminal and the ,r / ,s run bindings
-- until a proper run-configuration system (overseer) is set up.
-- ============================================================

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      -- Float terminal (main toggle)
      { "<C-\\>",      "<cmd>ToggleTerm direction=float<cr>",      mode = { "n", "t" }, desc = "Toggle float terminal" },
      -- Horizontal split terminal
      { "<leader>th",  "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Terminal: horizontal split" },
      -- Vertical split terminal
      { "<leader>tv",  "<cmd>ToggleTerm direction=vertical<cr>",   desc = "Terminal: vertical split" },
      -- Named terminal for running the project (mirrors ,r Run)
      { ",r",          "<cmd>ToggleTerm direction=float<cr>",       desc = "Run / open terminal" },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return math.floor(vim.o.columns * 0.4)
        end
      end,
      open_mapping   = false,  -- we define our own mappings above
      direction      = "float",
      close_on_exit  = true,
      shell          = vim.o.shell,
      float_opts = {
        border   = "curved",
        winblend = 0,
      },
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- Allow Esc or jk to exit terminal mode (back to normal mode)
      -- without closing the terminal
      vim.keymap.set("t", "<Esc>", "<C-\\><C-n>",  { desc = "Exit terminal mode" })
      vim.keymap.set("t", "jk",    "<C-\\><C-n>",  { desc = "Exit terminal mode" })

      -- Window navigation from terminal mode
      vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Terminal: window left" })
      vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Terminal: window right" })
      vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Terminal: window up" })
      vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Terminal: window down" })
    end,
  },
}
