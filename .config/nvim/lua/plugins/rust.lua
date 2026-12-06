return {
  -- ── 1. RUSTACEANVIM (The Core Driver) ─────────────────────────────
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    lazy = false,
    init = function()
      -- Send runnables/tests through overseer instead of a raw terminal split,
      -- so they show in the task panel and ,s can stop them.
      local overseer_executor = {
        execute_command = function(command, args, cwd, _)
          local task = require("overseer").new_task({
            name = vim.trim(command .. " " .. table.concat(args, " ")),
            cmd = vim.list_extend({ command }, args),
            cwd = cwd,
            components = { "default" },
          })
          task:start()
        end,
      }

      vim.g.rustaceanvim = {
        tools = {
          executor = overseer_executor,
          test_executor = overseer_executor,
          crate_test_executor = overseer_executor,
        },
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

            -- IdeaVim-style run configs. nowait so ,r fires instantly despite global ,rt / ,rl
            local run = function(lhs, fn, desc)
              vim.keymap.set("n", lhs, fn, { silent = true, buffer = bufnr, nowait = true, desc = desc })
            end
            run(",r", function() vim.cmd.RustLsp({ "runnables", bang = true }) end, "Rust: rerun last")
            run(",,", function() vim.cmd.RustLsp("runnables") end, "Rust: pick runnable")
            run(",c", function() vim.cmd.RustLsp("run") end, "Rust: run test/target at cursor")
            run(",t", function() vim.cmd.RustLsp("testables") end, "Rust: pick test")
            -- Build via overseer so errors land in quickfix + diagnostics
            run(",b", function() require("overseer").run_task({ name = "cargo build" }) end, "Rust: cargo build")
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
