-- ============================================================
-- config/keymaps.lua — Core keymaps (no plugin dependencies)
-- Plugin-specific keymaps live alongside their plugin config
-- ============================================================

local map = vim.keymap.set

-- ── Insert Mode Movement ─────────────────────────────────────
-- Note: <C-h> in some terminals = Backspace, may need terminal config
map("i", "<C-h>", "<Left>")
map("i", "<C-j>", "<Down>")
map("i", "<C-k>", "<Up>")
map("i", "<C-l>", "<Right>")
map("i", "<C-a>", "<Home>")
map("i", "<C-e>", "<End>")
map("i", "<C-d>", "<Delete>")

-- ── Escape Insert Mode ───────────────────────────────────────
map("i", "jk", "<Esc>")
map("i", "jj", "<Esc>")

-- ── Line Navigation ──────────────────────────────────────────
map({ "n", "v" }, "H", "^", { desc = "Start of line" })
map({ "n", "v" }, "L", "$", { desc = "End of line" })

-- ── Window Navigation ────────────────────────────────────────
map("n", "<leader>h", "<C-w>h", { desc = "Window left" })
map("n", "<leader>l", "<C-w>l", { desc = "Window right" })
map("n", "<leader>k", "<C-w>k", { desc = "Window up" })
map("n", "<leader>j", "<C-w>j", { desc = "Window down" })

-- Also available via Ctrl (works when not conflicting with insert-mode maps)
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })

-- ── Split Management (built-in) ───────────────────────────────
map("n", "<leader>wv", "<C-w>v", { desc = "Split vertically" })
map("n", "<leader>wh", "<C-w>s", { desc = "Split horizontally" })
map("n", "<leader>wc", "<C-w>q", { desc = "Close split" })
map("n", "<leader>wC", "<C-w>o", { desc = "Close all other splits" })
map("n", "<leader>ww", "<C-w>p", { desc = "Jump to last window" })
map("n", "<leader>wn", "<C-w>w", { desc = "Next splitter" })
map("n", "<leader>wp", "<C-w>W", { desc = "Prev splitter" })

-- Resize splits with Ctrl+Shift+H/L
map("n", "<C-S-h>", "<cmd>vertical resize -5<cr>", { desc = "Shrink split left" })
map("n", "<C-S-l>", "<cmd>vertical resize +5<cr>", { desc = "Grow split right" })
map("n", "<C-S-k>", "<cmd>resize -5<cr>", { desc = "Shrink split up" })
map("n", "<C-S-j>", "<cmd>resize +5<cr>", { desc = "Grow split down" })

-- ── Jump List (replaces IdeaVim [[ and ]]) ────────────────────
map("n", "[[", "<C-o>", { desc = "Jump back" })
map("n", "]]", "<C-i>", { desc = "Jump forward" })
map("n", "]q", "<cmd>cnext<CR>", { desc = "Next quickfix item" })
map("n", "[q", "<cmd>cprev<CR>", { desc = "Previous quickfix item" })

-- ── Buffer Management ────────────────────────────────────────
-- <Tab>/<S-Tab> for next/prev buffer is set in plugins/ui.lua (bufferline)
map("n", "<leader>cb", "<cmd>bd<cr>", { desc = "Close buffer" })
map("n", "<leader>ca", "<cmd>bufdo bd<cr>", { desc = "Close all buffers" })
map("n", "<leader>co", "<cmd>%bd|e#|bd#<cr>", { desc = "Close all but current" })
map("n", "<leader>C", "<cmd>e #<cr>", { desc = "Reopen last closed buffer" })
map("n", "<leader>.", "<C-^>", { desc = "Alternate buffer" })

-- ── Blank Line Insertion ─────────────────────────────────────
map("n", "zj", "o<Esc>k", { desc = "Insert line below" })
map("n", "zk", "O<Esc>j", { desc = "Insert line above" })

-- ── Search ───────────────────────────────────────────────────
-- Note: native '/' search is kept (unlike IdeaVim which remapped it)
-- Use <leader>/ or \\ for project-wide search (mapped in telescope.lua)
map("n", "<leader><Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- ── Registers ────────────────────────────────────────────────
-- Paste without yanking the replaced text
map("v", "p", '"_dP', { desc = "Paste without yanking" })
map("v", "P", '"_dP', { desc = "Paste without yanking" })

-- ── Toggle ───────────────────────────────────────────────────
map("n", "<leader>-=", "<cmd>set rnu!<cr>", { desc = "Toggle relative numbers" })
map("n", "<leader>0", "<cmd>only<cr>", { desc = "Hide all windows (keep current)" })
