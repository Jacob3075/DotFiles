-- ============================================================
-- init.lua — Entry point
-- Load order: options → keymaps → autocmds → lazy (plugins)
-- ============================================================

-- Leader must be set before lazy loads any plugin
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable netrw in favour of nvim-tree (must be set before plugins load)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.options")
require("config.keymaps")
require("config.autocmds")

-- ── Bootstrap lazy.nvim ──────────────────────────────────────
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n",  "ErrorMsg" },
      { out,                             "WarningMsg" },
      { "\nPress any key to continue..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- Each file in lua/plugins/ returns a lazy plugin spec
    { import = "plugins" },
  },
  defaults = {
    lazy = false,
    version = false, -- always latest git commit
  },
  install = {
    colorscheme = { "catppuccin" },
  },
  checker = {
    enabled = true, -- check for plugin updates in background
    notify = false, -- don't notify on every startup, only when :Lazy is opened
  },
  performance = {
    rtp = {
      -- Disable unused built-in plugins for faster startup
      disabled_plugins = {
        "gzip", "matchit", "matchparen", "netrwPlugin",
        "tarPlugin", "tohtml", "tutor", "zipPlugin",
      },
    },
  },
})
