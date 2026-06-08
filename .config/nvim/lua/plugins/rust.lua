return {
  -- ── 1. RUSTACEANVIM (The Core Driver) ─────────────────────────────
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    lazy = false,
    init = function()
      vim.g.rustaceanvim = {
        server = {
          capabilities = require("blink.cmp").get_lsp_capabilities(),
          on_attach = function(client, bufnr)
            if client.supports_method("textDocument/inlayHint") then
              vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
            end

            local opts = { silent = true, buffer = bufnr }
            vim.keymap.set("n", "<leader>rd", vim.diagnostic.open_float, opts)
            vim.keymap.set("n", "<leader>re", function() vim.cmd.RustLsp("explainError") end, opts)
            vim.keymap.set("n", "<leader>rt", function() vim.cmd.RustLsp("testables") end, opts)
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = { allFeatures = true },
              procMacro = { enable = true },
              checkOnSave = true,
              check = { command = "clippy" },
              inlayHints = {
                bindingModeHints = { enable = true },
                closureCaptureHints = { enable = true },
                expressionAdjustmentHints = { enable = "always" },
                lifetimeElisionHints = { enable = "always", useParameterNames = true },
                reborrowHints = { enable = "always" },
              },
            },
          },
        },
      }
    end,
  },

  -- ── 2. RUSTOWL (The Ownership/Lifetime Visualizer) ────────────────
  {
    "cordx56/rustowl",
    version = "*",
    lazy = false,
    opts = {
      auto_attach = true,
      auto_enable = true, -- Draws ownership lines instantly on clean code
      idle_time = 500,    -- Hover threshold (ms) before drawing
      client = {
        on_attach = function(_, bufnr)
          -- The new correct API method to map manual toggling
          vim.keymap.set("n", "<leader>ro", function()
            require("rustowl").toggle(bufnr)
          end, { buffer = bufnr, desc = "Rust: Toggle Owl Visuals" })
        end,
      },
    },
  },
}
