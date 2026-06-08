-- ============================================================
-- config/options.lua — vim.opt settings
-- ============================================================

local opt = vim.opt

-- ── Line Numbers ─────────────────────────────────────────────
opt.number         = true
opt.relativenumber = true

-- ── Tabs & Indentation ───────────────────────────────────────
opt.tabstop     = 4
opt.shiftwidth  = 4
opt.expandtab   = true
opt.autoindent  = true
opt.smartindent = true

-- ── Search ───────────────────────────────────────────────────
opt.ignorecase = true   -- case-insensitive search
opt.smartcase  = true   -- case-sensitive if uppercase in query
opt.hlsearch   = true
opt.incsearch  = true

-- ── Appearance ───────────────────────────────────────────────
opt.termguicolors = true
opt.scrolloff     = 15          -- lines of context above/below cursor
opt.signcolumn    = "yes"       -- always show, prevents layout shift
opt.cursorline    = true
opt.showmode      = false       -- lualine handles this
opt.showcmd       = true
opt.wrap          = false
opt.linebreak     = true
opt.colorcolumn   = "120"

-- ── Splits ───────────────────────────────────────────────────
opt.splitbelow = true
opt.splitright = true

-- ── Clipboard ────────────────────────────────────────────────
opt.clipboard = "unnamedplus"   -- sync with system clipboard

-- ── Files & Undo ─────────────────────────────────────────────
opt.swapfile = false
opt.backup   = false
opt.undofile = true
opt.undodir  = vim.fn.stdpath("data") .. "/undodir"

-- ── Completion ───────────────────────────────────────────────
opt.completeopt = "menu,menuone,noselect"

-- ── Misc ─────────────────────────────────────────────────────
opt.updatetime  = 300
opt.timeoutlen  = 500
opt.history     = 10000
opt.matchpairs  = "(:),{:},[:],<:>"
opt.visualbell  = true
opt.startofline = false

-- ── Folding (required by ufo.nvim) ───────────────────────────
opt.foldcolumn    = "1"
opt.foldlevel     = 99
opt.foldlevelstart= 99
opt.foldenable    = true
