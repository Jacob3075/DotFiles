# Neovim Configuration Summary

## Settings & Options (`config/options.lua`)

| Category | Setting | Value |
|----------|---------|-------|
| **Line Numbers** | `number` | true (absolute) |
| | `relativenumber` | true (relative) |
| **Tabs & Indent** | `tabstop`/`shiftwidth` | 4 |
| | `expandtab` | true |
| | `autoindent`/`smartindent` | true |
| **Search** | `ignorecase`/`smartcase` | true |
| | `hlsearch`/`incsearch` | true |
| **Appearance** | `termguicolors` | true |
| | `scrolloff` | 15 |
| | `signcolumn` | always |
| | `cursorline` | true |
| | `showmode` | false |
| | `colorcolumn` | 120 |
| **Splits** | `splitbelow`/`splitright` | true |
| **Clipboard** | `clipboard` | unnamedplus |
| **Files & Undo** | `swapfile`/`backup` | false |
| | `undofile` | true |
| **Completion** | `completeopt` | menu,menuone,noselect |
| **Misc** | `updatetime` | 300 |
| | `timeoutlen` | 500 |
| | `history` | 10000 |
| **Folding** | `foldcolumn` | 1 |
| | `foldlevel` | 99 |

---

## Plugins

### Core & UI

| Plugin | Purpose | Config |
|--------|---------|--------|
| **lazy.nvim** | Plugin manager | Auto-updates, disabled builtins |
| **catppuccin** | Colorscheme | Mocha, transparent BG |
| **tokyonight** | Colorscheme | Inactive backup |
| **bufferline.nvim** | Tab bar | Tabs with diagnostics, **5 color-coded groups** |
| **lualine.nvim** | Statusline | Mode, git, diagnostics, filename, 🔴 macro recording |
| **noice.nvim** | UI messages | Bottom search, command palette |
| **nvim-notify** | Notifications | Fade animations, 3s timeout |
| **dressing.nvim** | UI popups | Better vim.ui.input |
| **dropbar.nvim** | Breadcrumbs | Winbar symbol path, `<leader>;` pick; also replaces vim.ui.select |
| **snacks.nvim (dashboard)** | Start screen | LoTM pathway art; `s` restore session, `L` Lazy (`f/g/r/n/c/q` hidden but active) |
| **indent-blankline** | Indent guides | Scope highlighting |
| **which-key.nvim** | Key hints | Leader key popup hints |
| **nvim-web-devicons** | File icons | Dependency for UI plugins |

### Navigation & Search

| Plugin | Purpose | Config |
|--------|---------|--------|
| **flash.nvim** | AceJump replacement | `f` jumps to labels, line starts |
| **harpoon** | File bookmarks | 5 quick-access slots (`;;g/f/d/s/a`) |
| **telescope.nvim** | Fuzzy finder | fzf backend, live grep |
| **telescope-fzf** | Fuzzy engine | Faster search |
| **nvim-tree.lua** | File explorer | Git signs, diagnostics |
| **oil.nvim** | File browser | `-` open parent directory |
| **nvim-spider** | Word motion | `<M-w/e/b>` camelCase/snake_case |

### LSP & Completion

| Plugin | Purpose | Config |
|--------|---------|--------|
| **nvim-lspconfig** | LSP client | Auto-attach, diagnostics |
| **mason.nvim** | LSP installer | UI for servers |
| **mason-lspconfig** | Bridge | Auto-install lua_ls, gopls |
| **fidget.nvim** | LSP progress | Corner notifications |
| **blink.cmp** | Completion | Treesitter info, ghost text |
| **LuaSnip** | Snippets | VSCode format support |
| **friendly-snippets** | Snippet library | Pre-made snippets |
| **actions-preview.nvim** | Code actions | Installed, but the per-buffer LSP `<CR><CR>` takes precedence |

### Treesitter

| Plugin | Purpose | Config |
|--------|---------|--------|
| **nvim-treesitter** | Syntax highlighting | 25+ languages |
| **textobjects** | Smart selections | `aa/ia` args, `af/if` functions |
| **incremental selection** | Expand selection | `<C-S-w>` to expand |
| **mini.ai** | Text objects | Extended range (500 lines) |

### Git & VCS

| Plugin | Purpose | Config |
|--------|---------|--------|
| **gitsigns.nvim** | Git signs | Hunk navigation, blame |
| **neogit** | Git UI | Magit-style interface |
| **diffview.nvim** | Diff viewer | File/repo history |

### Coding & Refactoring

| Plugin | Purpose | Config |
|--------|---------|--------|
| **nvim-surround** | Surround objects | `ys`, `ds`, `cs` |
| **Comment.nvim** | Comments | `gcc`, `gc{motion}` |
| **vim-exchange** | Swap text | `cx{motion}` |
| **vim-ReplaceWithRegister** | Replace + register | `gR` |
| **vim-visual-multi** | Multi-cursor | `<A-j/k>` add cursors |
| **neotest** | Test runner | Summary, run, debug (no adapters configured yet) |
| **move.nvim** | Move lines | `[s/]s` move up/down |
| **grug-far.nvim** | Find/replace | `<leader>R` project-wide |

### Tasks & Running

| Plugin | Purpose | Config |
|--------|---------|--------|
| **overseer.nvim** | Task runner | Builtin cargo/make/npm templates; output docked at the bottom on start; errors → quickfix + diagnostics; rerunning a task kills the old one |

### Debugging

| Plugin | Purpose | Config |
|--------|---------|--------|
| **nvim-dap** | Debug adapter | Continue, step controls |
| **nvim-dap-ui** | DAP interface | Auto open/close panels |

### Formatting & Linting

| Plugin | Purpose | Config |
|--------|---------|--------|
| **conform.nvim** | Formatting | Format on save, 10+ formatters |
| **nvim-lint** | Linting | Async linting (golangcilint, shellcheck) |

### Diagnostics

| Plugin | Purpose | Config |
|--------|---------|--------|
| **trouble.nvim** | Problems panel | Workspace/document diagnostics |

### Terminal & Sessions

| Plugin | Purpose | Config |
|--------|---------|--------|
| **toggleterm.nvim** | Terminal | Float/horizontal/vertical |
| **persistence.nvim** | Sessions | Save/restore per project |

### Extras

| Plugin | Purpose | Config |
|--------|---------|--------|
| **nvim-autopairs** | Auto-close brackets | Treesitter-aware |
| **todo-comments.nvim** | TODO highlighting | `<leader>ft` search |
| **vim-illuminate** | Word highlight | Highlights word under cursor |
| **undotree** | Undo history | `<leader>u` toggle |
| **nvim-ufo** | Code folding | Treesitter-based, shows line count |
| **marks.nvim** | Visual marks | Track and navigate marks |
| **render-markdown.nvim** | Markdown rendering | Heading signs, table borders |

### Language-Specific

| Plugin | Purpose | Config |
|--------|---------|--------|
| **rustaceanvim** | Rust LSP | rust-analyzer + clippy, inlay hints; runnables/tests run through overseer |
| **rustowl** | Rust ownership | Visualizes borrows/lifetimes; binary at `~/tools/rustowl/rustowl` (see below) |

---

## Keybindings

### Leader Key (`<Space>`)

| Keys | Action |
|------|--------|
| `<leader>e` | Toggle file explorer |
| `<leader>E` | Reveal file in explorer |
| `<leader>-` | Open parent directory (oil.nvim) |
| `<leader>ff` | Find files |
| `<leader><leader>` | Recent files (cwd only) |
| `<leader>fs` | Workspace symbols |
| `<leader>fc` | Goto class/symbol |
| `<leader>fa` | Commands (actions) |
| `<leader>fu` / `<leader>fU` | Find usages |
| `<leader>ft` | **Find TODOs** |
| `<leader>/` or `\\` | Live grep (search in path) |
| `<leader>\` | File structure |
| `<leader>R` | **Find and replace** |
| `<leader>h/j/k/l` | Window navigation |
| `<leader>wv/wh` | Split vertical/horizontal |
| `<leader>wc/wC` | Close split / close all others |
| `<leader>cb` | Close buffer |
| `<leader>ca` | Close all buffers |
| `<leader>co` | Close all but current |
| `<leader>ba` | **Assign buffer to group** |
| `<leader>bs` | **Switch to group buffer** |
| `<leader>vc` | Git: local changes (Neogit) |
| `<leader>vm` | Git: menu (Neogit) |
| `<leader>vl` | Git: log |
| `<leader>vp` | Git: push |
| `<leader>vf` | Git: full history |
| `<leader>sh` / `<leader>sH` | Show file history |
| `<leader>vd` | Git: preview hunk |
| `<leader>va` | Git: toggle blame |
| `<leader>vr` | Git: reset hunk |
| `<leader>vD` | Git: compare with master |
| `<leader>vs` | Git: stage hunk |
| `<leader>vu` | Git: unstage hunk |
| `<leader>vS` | Git: stage buffer |
| `<leader>ic` | Inspect code (diagnostics) |
| `<leader>id` | Document diagnostics |
| `<leader>st` | **Show TODOs** |
| `<leader>rn` | LSP: rename |
| `<leader>ed` | Show diagnostic message (float) |
| `<leader>ii` | Hover / type info |
| `<leader>;` | Pick breadcrumb symbol (dropbar) |
| `<leader>or` | Overseer: run task (pick template) |
| `<leader>ot` | Overseer: toggle task panel |
| `<leader>oa` | Overseer: task action |
| `<leader>,,` | Overseer: rerun last task |
| `<leader>=` | LSP: format |
| `<leader>si/su` | Show implementations/usages |
| `<leader>dbb/dbt` | Toggle breakpoint |
| `<leader>dbe` | Edit breakpoint |
| `<leader>du` | Debug UI toggle |
| `<leader>~` | Restore session |
| `<leader>th/tv` | Terminal horizontal/vertical |
| `<leader>u` | Toggle undotree |
| `<leader>`\`` | Pin/unpin buffer |

### Other Keys

| Keys | Action |
|------|--------|
| `jk` / `jj` | Exit insert mode |
| `H` / `L` | Start/end of line |
| `[[` / `]]` | Jump back/forward (also in Rust buffers) |
| `[q` / `]q` | Previous/next quickfix item |
| `[;` / `];` | Context start / select next context (dropbar) |
| `gd` / `gi` / `gr` | Goto definition/implementation/references |
| `[e` / `]e` | Previous/next error |
| `[m` / `]m` | Previous/next method |
| `[c` / `]c` | Previous/next git change |
| `[s` / `]s` | Move line up/down |
| `<Tab>` / `<S-Tab>` | Next/prev buffer |
| `<C-\\>` | Toggle terminal |
| `f` | Flash jump (AceJump) |
| `<leader>af/aF` | Flash forward/reverse |
| `<leader>at` | Flash treesitter node |
| `<leader>al` | Flash line starts |
| `;;g/f/d/s/a` | Harpoon slots 1-5 |
| `;ha` | Harpoon add file |
| `;hh` / `;hs` | Harpoon menu |
| `,,` / `,dd` | Debug continue (`,,` is "pick runnable" in Rust buffers) |
| `,n` / `,i` / `,o` | Step over/into/out |
| `,rc` | Debug: run to cursor |
| `,s` | **Stop everything**: all running overseer tasks + debug session |
| `,t` / `,to` | Test summary / output (neotest) |
| `,c` | Run test file (neotest) |
| `,rt` / `,rl` | Run nearest / last test (neotest) |
| `,dc` | Debug nearest test (neotest) |
| `,r` | Open terminal |
| `;sm` | String manipulation menu |
| `;sc` | Switch case |
| `;sC` | To camelCase |
| `<C-S-w>` | Incremental selection |
| `aa` / `ia` | Around/inner argument |
| `af` / `if` | Around/inner function |
| `ac` / `ic` | Around/inner class |
| `ab` / `ib` | Around/inner block |
| `gcc` | Toggle comment line |
| `gc{motion}` | Comment motion |
| `ys{motion}{char}` | Surround |
| `ds{char}` | Delete surround |
| `cs{old}{new}` | Change surround |
| `cx{motion}` | Exchange |
| `<A-j>` / `<A-k>` | Add cursor down/up |
| `<M-w>` / `<M-e>` / `<M-b>` | **Spider motion (camelCase/snake_case)** |
| `<CR><CR>` | Code actions (intentions) |
| `K` | Hover |

### Rust Buffers (override the keys above)

Set in `lua/plugins/rust.lua` when rust-analyzer attaches. IdeaVim-style run configs; everything runs as an overseer task, so output shows in the bottom panel and `,s` stops it.

| Keys | Action |
|------|--------|
| `,r` | Rerun last runnable (opens picker if none yet) |
| `,,` | Pick runnable (bins, tests, modules, doctests) |
| `,c` | Run test / module / `main` at cursor |
| `,t` | Pick test |
| `,b` | `cargo build` |
| `,s` | Stop all running tasks + debugger |
| `K` / `<leader>ii` | Hover actions (press twice to enter, `<CR>` to run an action) |
| `K` (visual) | Hover info for selected expression |
| `<CR><CR>` | Grouped code actions (visual mode uses generic LSP actions) |
| `J` (normal/visual) | Smart join lines (fixes commas, braces) |
| `<leader>rd` | Full cargo-style rendered diagnostic for current line |
| `<leader>re` | Explain error code (`rustc --explain`) |
| `<leader>rt` | Pick test |
| `<leader>ro` | Toggle RustOwl visuals |
| `<leader>rO` | RustOwl colour legend |

Because `,r` fires instantly, the neotest `,rt` / `,rl` and debug `,rc` maps can't be used in Rust buffers.

Occasionally useful: `:RustLsp expandMacro`, `:RustLsp openDocs`, `:RustLsp parentModule`, `:RustLsp openCargo`, `:RustLsp debuggables`.

### RustOwl install

Neovim runs `~/tools/rustowl/rustowl` (installed via RustOwl's own script, then moved out of `~/.rustowl`). Its toolchain lives in `~/tools/rustowl/sysroot`, next to the binary. **Don't install the AUR `rustowl-bin` package**: it creates a bare `/opt/rustowl` sysroot that RustOwl prefers and that breaks analysis ("Invalid analysis target").

---

## Autocommands (`config/autocmds.lua`)

- **Highlight yank** - Visual highlight on yank (150ms)
- **Restore cursor** - Jump to last position on file open
- **Close with q** - Help, qf, lspinfo, etc. close with `q`
- **Auto-resize splits** - On terminal resize
- **Strip whitespace** - On save for code files
- **Filetype options** - 2-space indent for lua, json, yaml, html, css, js, ts
- **Rust ftplugin** (`after/ftplugin/rust.lua`) - removes rust.vim's buffer-local `[[ ]] [] ][` so the global jump-list maps work

---

## Utilities (`config/utils.lua`)

| Function | Purpose |
|----------|---------|
| `add_wk_group(prefix, name)` | Register which-key group from any plugin |

---

## Buffer Groups (bufferline.nvim)

Buffers can be assigned to 5 color-coded groups for organization:

| Group | Color |
|-------|-------|
| Group 1 | 🔴 |
| Group 2 | 🔵 |
| Group 3 | 🟢 |
| Group 4 | 🟡 |
| Group 5 | 🟣 |

| Key | Action |
|-----|--------|
| `<leader>ba` | Assign current buffer to group |
| `<leader>bs` | Browse files in group |
| `<leader>`` | Pin/unpin buffer |


