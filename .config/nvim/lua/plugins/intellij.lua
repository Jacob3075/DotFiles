return {
  {
    "chrisgrieser/nvim-spider",
    keys = {
      -- Overrides w, e, b to stop at camelCase and snake_case boundaries
      { "<M-w>", "<cmd>lua require('spider').motion('w')<cr>", mode = { "n", "o", "x" }, desc = "Spider w" },
      { "<M-b>", "<cmd>lua require('spider').motion('b')<cr>", mode = { "n", "o", "x" }, desc = "Spider b" },
      { "<M-e>", "<cmd>lua require('spider').motion('e')<cr>", mode = { "n", "o", "x" }, desc = "Spider e" },
    },
  },
  {
    "aznhe21/actions-preview.nvim",
    dependencies = { "muniftanjim/nui.nvim" },
    config = function()
      -- Bind this to your existing <CR><CR> shortcut inside your LSP config instead
      vim.keymap.set({ "n", "v" }, "<CR><CR>", require("actions-preview").code_actions,
        { desc = "Show intention actions", nowait = true })
    end,
  },
  {
    "MagicDuck/grug-far.nvim",
    config = function()
      require('grug-far').setup({})
      -- Opens the global search/replace wizard
      vim.keymap.set('n', '<leader>R', '<cmd>GrugFar<cr>', { desc = "Find and Replace in project" })
    end
  },
  {
    "echasnovski/mini.ai",
    version = false,
    config = function()
      require("mini.ai").setup({
        -- Automatically complements your existing treesitter configurations
        n_lines = 500, -- searches up to 500 lines away for the target object
      })
    end,
  }

}
