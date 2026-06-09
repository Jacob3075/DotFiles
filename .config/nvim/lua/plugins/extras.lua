-- Adding number suffix of folded lines instead of the default ellipsis
local handler = function(virtText, lnum, endLnum, width, truncate)
  local newVirtText = {}
  local suffix = (' 󰁂 %d '):format(endLnum - lnum)
  local sufWidth = vim.fn.strdisplaywidth(suffix)
  local targetWidth = width - sufWidth
  local curWidth = 0
  for _, chunk in ipairs(virtText) do
    local chunkText = chunk[1]
    local chunkWidth = vim.fn.strdisplaywidth(chunkText)
    if targetWidth > curWidth + chunkWidth then
      table.insert(newVirtText, chunk)
    else
      chunkText = truncate(chunkText, targetWidth - curWidth)
      local hlGroup = chunk[2]
      table.insert(newVirtText, { chunkText, hlGroup })
      chunkWidth = vim.fn.strdisplaywidth(chunkText)
      -- str width returned from truncate() may less than 2nd argument, need padding
      if curWidth + chunkWidth < targetWidth then
        suffix = suffix .. (' '):rep(targetWidth - curWidth - chunkWidth)
      end
      break
    end
    curWidth = curWidth + chunkWidth
  end
  table.insert(newVirtText, { suffix, 'MoreMsg' })
  return newVirtText
end

return {

  -- ── 2. NVIM AUTOPAIRS (Automatic Bracket/Quote Closing) ────────────
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true, -- Use treesitter to check for pairs (prevents closing inside strings/comments)
    },
  },

  -- ── 3. TODO COMMENTS (Highlight & Search Project TODOs) ────────────
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
      { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find project TODOs" },
    },
  },

  -- ── 4. VIM ILLUMINATE (Highlight Words Under Cursor) ────────────────
  {
    "RRethy/vim-illuminate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("illuminate").configure({
        delay = 150, -- Quick response delay in milliseconds (matches IntelliJ speed)
        under_cursor = true,
      })
    end,
  },

  -- ── 5. UNDOTREE (Visual Git-Like Undo History) ──────────────────────
  {
    "mbbill/undotree",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Toggle UndoTree panel" },
    },
  },

  -- ── 6. NVIM UFO (Modern High-Performance Code Folding) ──────────────
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    event = "BufReadPost",
    init = function()
      -- CRITICAL: Neovim folding options must be configured before UFO loads
      vim.o.foldcolumn = "1"
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true
    end,
    opts = {
      -- Forces UFO to use modern Treesitter syntax blocks instead of clumsy regex fallback
      fold_virt_text_handler = handler,
      provider_selector = function(_, _, _)
        return { "treesitter", "indent" }
      end,
    },
  },

  -- ── 7. MARKS.NVIM (Visual Marks Display & Navigation) ──────────────
  {
    "chentoast/marks.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      builtin_marks = { ".", "<", ">", "^" }, -- Track last edit, last visual selection boundaries
      refresh_interval = 150,
      sign_priority = { lower = 10, upper = 15, builtin = 8, bookmark = 20 },
    },
    bookmark_0 = {
      sign = "⚑",
      virt_text = "📍 Bookmark",
      annotate = true, -- Change to true if you want a prompt to type a note next to it
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" }, -- or nvim-web-devicons
    ft = { "markdown", "codecompanion" },                                           -- loads only when opening markdown files
    opts = {
      heading = {
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      },
      pipe_table = {
        style = "full", -- gives you clean GitHub-style table borders
      },
    },
  },
  {
    "stevearc/oil.nvim",
    dependencies = { "echasnovski/mini.icons" },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open Parent Directory" },
    },
    opts = {},
  },
}
