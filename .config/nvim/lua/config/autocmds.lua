-- ============================================================
-- config/autocmds.lua — Autocommands
-- ============================================================

local function augroup(name)
  return vim.api.nvim_create_augroup("nvim_" .. name, { clear = true })
end

-- ── Highlight on Yank ─────────────────────────────────────────
-- Replaces the IdeaVim 'highlightedyank' plugin
vim.api.nvim_create_autocmd("TextYankPost", {
  group    = augroup("highlight_yank"),
  callback = function()
    vim.highlight.on_yank({ higroup = "Visual", timeout = 150 })
  end,
})

-- ── Restore Cursor Position ───────────────────────────────────
vim.api.nvim_create_autocmd("BufReadPost", {
  group    = augroup("restore_cursor"),
  callback = function()
    local mark  = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- ── Close Certain Filetypes With 'q' ─────────────────────────
vim.api.nvim_create_autocmd("FileType", {
  group   = augroup("close_with_q"),
  pattern = {
    "help", "lspinfo", "notify", "qf",
    "startuptime", "checkhealth", "man", "neotest-output",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- ── Auto-resize Splits on Terminal Resize ────────────────────
vim.api.nvim_create_autocmd("VimResized", {
  group    = augroup("resize_splits"),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- ── Strip Trailing Whitespace on Save ────────────────────────
vim.api.nvim_create_autocmd("BufWritePre", {
  group   = augroup("strip_whitespace"),
  pattern = { "*.lua", "*.rs", "*.go", "*.py", "*.js", "*.ts" },
  callback = function()
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- ── Set Filetype-Specific Options ────────────────────────────
vim.api.nvim_create_autocmd("FileType", {
  group   = augroup("filetype_opts"),
  pattern = { "lua", "json", "yaml", "html", "css", "javascript", "typescript" },
  callback = function()
    vim.opt_local.tabstop    = 2
    vim.opt_local.shiftwidth = 2
  end,
})
