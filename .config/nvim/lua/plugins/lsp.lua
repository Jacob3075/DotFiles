-- ============================================================
-- plugins/lsp.lua — Language Server Protocol
-- mason (installer) · mason-lspconfig · nvim-lspconfig · fidget
--
-- Keymaps are attached per-buffer on LspAttach, mirroring the
-- GoTo / Show / Refactor bindings from the IdeaVim config.
-- Rust is intentionally omitted here — configured separately.
-- ============================================================

return {

  -- ── Mason: LSP / DAP / linter installer ───────────────────
  {
    "williamboman/mason.nvim",
    cmd    = "Mason",
    build  = ":MasonUpdate",
    config = function()
      require("mason").setup({
        ui = {
          border = "rounded",
          icons  = {
            package_installed   = "✓",
            package_pending     = "➜",
            package_uninstalled = "✗",
          },
        },
      })
    end,
  },

  -- ── Mason-lspconfig: auto-install + setup bridge ───────────
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "lua_ls", -- Lua
        "gopls",  -- Go
        -- "rust_analyzer" -- configured via rustaceanvim (Rust file, not here)
      },
      automatic_enable = true,
    },
  },

  -- ── nvim-lspconfig ─────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    event        = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp", -- for capabilities
    },
    config       = function()
      -- ── Diagnostics ────────────────────────────────────────
      vim.diagnostic.config({
        severity_sort = true,
        virtual_text  = { prefix = "●", source = "if_many" },
        float         = {
          border = "rounded",
          source = true,
        },
        signs         = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.HINT]  = " ",
            [vim.diagnostic.severity.INFO]  = " ",
          },
        },
      })

      -- ── Keymaps (attached per buffer on LspAttach) ─────────
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true }),
        callback = function(event)
          local buf = event.buf
          local function map(mode, keys, func, desc)
            vim.keymap.set(mode, keys, func, { buffer = buf, desc = "LSP: " .. desc })
          end

          -- GoTo (mirrors gd/gi/gr/gs/gt from IdeaVim)
          map("n", "gd", vim.lsp.buf.definition, "Goto definition")
          map("n", "gD", vim.lsp.buf.declaration, "Goto declaration")
          map("n", "gi", vim.lsp.buf.implementation, "Goto implementation")
          map("n", "gs", vim.lsp.buf.type_definition, "Goto type / super")
          map("n", "gr", "<cmd>Telescope lsp_references<cr>", "Goto references")

          -- Show (mirrors <leader>s* from IdeaVim)
          map("n", "<leader>si", "<cmd>Telescope lsp_implementations<cr>", "Show implementations")
          map("n", "<leader>su", "<cmd>Telescope lsp_references<cr>", "Show usages")
          map("n", "<leader>fu", "<cmd>Telescope lsp_references<cr>", "Find usages")
          -- Rust buffers get rustaceanvim versions of these (lua/plugins/rust.lua).
          -- This autocmd fires once per client (rust-analyzer AND rustowl), so
          -- without this guard it would overwrite them.
          local is_rust = vim.bo[buf].filetype == "rust"
          if not is_rust then
            map("n", "<leader>ii", vim.lsp.buf.hover, "Expression type info")
          end

          -- Actions / Intentions (mirrors <CR><CR> ShowIntentionActions)
          vim.keymap.set(is_rust and "v" or { "n", "v" }, "<CR><CR>", vim.lsp.buf.code_action,
            { buffer = buf, desc = "LSP: " .. "Show intention actions", nowait = true })

          -- Format (mirrors <leader>= ReformatCode)
          map({ "n", "v" }, "<leader>=",
            function() vim.lsp.buf.format({ async = true }) end, "Reformat code")

          -- Rename (mirrors <leader>rn RenameElement)
          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename element")

          -- Signature help in insert mode
          map("i", "<C-s>", vim.lsp.buf.signature_help, "Signature help")

          -- Errors (mirrors [e / ]e from IdeaVim)
          map("n", "[e", vim.diagnostic.goto_prev, "Previous error")
          map("n", "]e", vim.diagnostic.goto_next, "Next error")
          map("n", "<leader>ed", vim.diagnostic.open_float, "Show error description")
        end,
      })

      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", { capabilities = capabilities })

      -- ── Server Configurations ──────────────────────────────

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace   = { checkThirdParty = false },
            telemetry   = { enable = false },
          },
        },
      })

      -- Go
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            gofumpt     = true,
            staticcheck = true,
            analyses    = { unusedparams = true, shadow = true },
            hints       = {
              assignVariableTypes    = true,
              compositeLiteralFields = true,
              functionTypeParameters = true,
              parameterNames         = true,
              rangeVariableTypes     = true,
            },
          },
        },
      })


      -- ── Rust ───────────────────────────────────────────────
      -- Rust LSP is configured in a separate rust.lua file (not yet created).
      -- rust-analyzer is managed by rustaceanvim rather than nvim-lspconfig
      -- directly, which gives better inlay hints, cargo integration, etc.
    end,
  },

  -- ── Fidget: LSP progress in corner ────────────────────────
  -- Shows "rust-analyzer: indexing (23%)" instead of a silent wait
  {
    "j-hui/fidget.nvim",
    opts = {
      notification = {
        window = { winblend = 0 },
      },
    },
  },

}
