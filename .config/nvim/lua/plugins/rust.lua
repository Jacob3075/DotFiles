local function show_rustowl_legend()
  local lines = {
    " 🦉 RustOwl Visual Guide ",
    " ─────────────────────────────────────────────────────────────",
    "  🟩 Green  -> Variable Lifetime (Solid = Live, Wavy = Maybe)",
    "  🟦 Blue   -> Immutable / Shared Borrow (&T)",
    "  🟪 Purple -> Mutable / Exclusive Borrow (&mut T)",
    "  🟧 Orange -> Value Moved / Function Ownership Transfer",
    "  🟥 Red    -> Lifetime Error / Illegal Overlapping References",
  }
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  local width = 62
  local height = #lines
  local ui = vim.api.nvim_list_uis()[1]

  if ui then
    vim.api.nvim_open_win(buf, true, {
      relative = "editor",
      width = width,
      height = height,
      col = math.floor((ui.width - width) / 2),
      row = math.floor((ui.height - height) / 2),
      style = "minimal",
      border = "rounded",
    })
    -- Close the window cleanly by pressing any key or q
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, silent = true })
  end
end

vim.keymap.set("n", "<leader>rO", show_rustowl_legend, { desc = "RustOwl Legend" })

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
            if client:supports_method("textDocument/inlayHint") then
              vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
            end

            local opts = { silent = true, buffer = bufnr }
            vim.keymap.set("n", "<leader>rd", function() vim.cmd.RustLsp({ "renderDiagnostic", "current" }) end,
              { silent = true, buffer = bufnr, desc = "Rust: full cargo-style diagnostic" })

            -- Scheduled so these run after the generic LspAttach maps in lsp.lua (and
            -- Neovim's default K), which would otherwise overwrite them.
            vim.schedule(function()
              if not vim.api.nvim_buf_is_valid(bufnr) then return end
              -- Grouped code actions (normal mode only; it has no range support, so visual
              -- <CR><CR> keeps the generic LSP version from lsp.lua)
              vim.keymap.set("n", "<CR><CR>", function() vim.cmd.RustLsp("codeAction") end,
                { silent = true, buffer = bufnr, nowait = true, desc = "Rust: code actions" })
              -- Hover with actions (run/debug/go to impl). Explicit because the built-in
              -- vim.lsp.buf.hover no longer goes through rustaceanvim's handler.
              vim.keymap.set("n", "K", function() vim.cmd.RustLsp({ "hover", "actions" }) end,
                { silent = true, buffer = bufnr, desc = "Rust: hover actions" })
              vim.keymap.set("n", "<leader>ii", function() vim.cmd.RustLsp({ "hover", "actions" }) end,
                { silent = true, buffer = bufnr, desc = "Rust: hover actions" })
              -- Visual K: type/info of the selected expression.
              vim.keymap.set("x", "K", function() vim.cmd.RustLsp({ "hover", "range" }) end,
                { silent = true, buffer = bufnr, desc = "Rust: hover selection" })
            end)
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
            vim.keymap.set("n", "J", function() vim.cmd.RustLsp("joinLines") end,
              { silent = true, buffer = bufnr, desc = "Rust: smart join lines" })
            vim.keymap.set("x", "J", ":RustLsp joinLines<cr>",
              { silent = true, buffer = bufnr, desc = "Rust: smart join lines" })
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
        -- Self-installed copy in ~/tools/rustowl: its sysroot (found next to the binary) has the full 1.95 toolchain.
        -- The AUR rustowl-bin puts a bare /opt/rustowl sysroot (no librustc_driver)
        -- which rustowl prefers over any other location, breaking analysis. Do not reinstall it.
        cmd = { vim.fn.expand("~/tools/rustowl/rustowl") },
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
