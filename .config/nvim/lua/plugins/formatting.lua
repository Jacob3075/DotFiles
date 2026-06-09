-- ============================================================
-- plugins/formatting.lua — Formatting & linting
-- conform.nvim (format on save) · nvim-lint (async linting)
--
-- Replaces IdeaVim's <leader>= ReformatCode for external formatters.
-- Note: for Rust, rustfmt runs through rust-analyzer's LSP directly —
-- no conform formatter needed for .rs files.
-- ============================================================

return {

  -- ── conform.nvim ───────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd   = { "ConformInfo", "Format" },
    keys  = {
      -- Explicit format key as complement to LSP format in lsp.lua
      {
        "<leader>rf",
        function() require("conform").format({ async = true, lsp_fallback = true }) end,
        mode = { "n", "v" },
        desc = "Format file / range",
      },
    },
    opts  = {
      formatters_by_ft = {
        lua        = { "stylua" },
        go         = { "gofumpt", "goimports" },
        -- rust: handled by rust-analyzer LSP (rustfmt), not conform
        json       = { "prettier" },
        jsonc      = { "prettier" },
        yaml       = { "prettier" },
        markdown   = { "prettier" },
        html       = { "prettier" },
        css        = { "prettier" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        sh         = { "shfmt" },
        bash       = { "shfmt" },
      },
      format_on_save = {
        timeout_ms   = 500,
        lsp_fallback = true,
      },
    },
  },

  -- ── nvim-lint ──────────────────────────────────────────────
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "InsertLeave" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        go   = { "golangcilint" },
        sh   = { "shellcheck" },
        bash = { "shellcheck" },
        -- rust: handled by rust-analyzer LSP diagnostics
      }

      -- Lint on these events (not BufWritePre, to avoid blocking saves)
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("nvim_lint", { clear = true }),
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },

}
