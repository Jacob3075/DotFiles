-- ============================================================
-- plugins/explorer.lua — nvim-tree
-- ============================================================

return {
  {
    "nvim-tree/nvim-tree.lua",
    version      = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<cr>",   desc = "Toggle explorer" },
      { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal file in explorer" },
    },
    config = function()
      require("nvim-tree").setup({
        sort    = { sorter = "case_sensitive" },
        view    = {
          width  = 35,
          side   = "left",
        },
        renderer = {
          group_empty = true,
          highlight_git = true,
          icons = {
            show = { file = true, folder = true, folder_arrow = true, git = true },
          },
        },
        filters = {
          dotfiles    = false, -- show dotfiles
          git_ignored = false, -- show git-ignored files
        },
        git = {
          enable = true,
          ignore = false,
        },
        diagnostics = {
          enable = true,
          show_on_dirs = true,
        },
        actions = {
          open_file = {
            quit_on_open   = false,
            window_picker  = { enable = false }, -- simpler split behaviour
          },
        },
        -- Custom on_attach to add intuitive h/l navigation
        on_attach = function(bufnr)
          local api = require("nvim-tree.api")

          -- Start with all default mappings
          api.config.mappings.default_on_attach(bufnr)

          local function opts(desc)
            return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
          end

          -- Intuitive navigation: l to open/expand, h to close/go up
          vim.keymap.set("n", "l", api.node.open.edit,            opts("Open"))
          vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close directory"))
          vim.keymap.set("n", "v", api.node.open.vertical,        opts("Open in vertical split"))
          vim.keymap.set("n", "s", api.node.open.horizontal,      opts("Open in horizontal split"))
        end,
      })
    end,
  },
}
