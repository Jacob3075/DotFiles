-- ── Bufferline ─────────────────────────────────────────────
-- Shows open buffers as tabs; replaces IntelliJ's tab bar

-- =========================================================================
-- 2. Custom Telescope Grouping Logic (Kept local to this file)
-- =========================================================================
local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")

local group_slots = {
  { id = 1, name = "🔴 Group 1" },
  { id = 2, name = "🔵 Group 2" },
  { id = 3, name = "🟢 Group 3" },
  { id = 4, name = "🟡 Group 4" },
  { id = 5, name = "🟣 Group 5" },
}

-- Picker 1: Assign current buffer to a slot
local function assign_buffer_to_group()
  local current_buf = vim.api.nvim_get_current_buf()
  local options = { { id = 0, name = "⚪ Remove from Group" } }
  for _, g in ipairs(group_slots) do table.insert(options, g) end

  pickers.new({}, {
    prompt_title = "Assign Current Buffer to Group",
    finder = finders.new_table({
      results = options,
      entry_maker = function(entry)
        return { value = entry, display = entry.name, ordinal = entry.name }
      end,
    }),
    sorter = conf.generic_sorter({}),
    attach_mappings = function(prompt_bufnr, _)
      actions.select_default:replace(function()
        local selection = action_state.get_selected_entry()
        actions.close(prompt_bufnr)
        if not selection then return end

        if selection.value.id == 0 then
          vim.b[current_buf].group_slot = nil
        else
          vim.b[current_buf].group_slot = selection.value.id
        end
        vim.cmd("redrawtabline")
      end)
      return true
    end,
  }):find()
end

-- Picker 2: Switch to a group or find files inside it
local function switch_to_group_buffer()
  pickers.new({}, {
    prompt_title = "Select Group to Browse",
    finder = finders.new_table({
      results = group_slots,
      entry_maker = function(entry)
        return { value = entry, display = entry.name, ordinal = entry.name }
      end,
    }),
    sorter = conf.generic_sorter({}),
    attach_mappings = function(prompt_bufnr, _)
      actions.select_default:replace(function()
        local selection = action_state.get_selected_entry()
        actions.close(prompt_bufnr)
        if not selection then return end

        local target_id = selection.value.id
        local target_name = selection.value.name

        local matching_buffers = {}
        for _, b in ipairs(vim.api.nvim_list_bufs()) do
          if vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted then
            if vim.b[b].group_slot == target_id then
              table.insert(matching_buffers, b)
            end
          end
        end

        if #matching_buffers == 0 then
          vim.notify("No open files assigned to " .. target_name, vim.log.levels.WARN)
          return
        end

        pickers.new({}, {
          prompt_title = "Files inside " .. target_name,
          finder = finders.new_table({
            results = matching_buffers,
            entry_maker = function(buf)
              local path = vim.api.nvim_buf_get_name(buf)
              local display_name = path ~= "" and vim.fn.fnamemodify(path, ":.") or "[No Name]"
              return { value = buf, display = display_name, ordinal = display_name }
            end,
          }),
          sorter = conf.generic_sorter({}),
          attach_mappings = function(buf_prompt_bufnr, _)
            actions.select_default:replace(function()
              local final_selection = action_state.get_selected_entry()
              actions.close(buf_prompt_bufnr)
              if final_selection then
                vim.api.nvim_set_current_buf(final_selection.value)
              end
            end)
            return true
          end,
        }):find()
      end)
      return true
    end,
  }):find()
end

return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons", "nvim-telescope/telescope.nvim" },
    event = "VeryLazy",
    keys = {
      { "<Tab>",      "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
      { "<S-Tab>",    "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
      { "<C-Tab>",    "<cmd>BufferLineMoveNext<cr>",  desc = "Move buffer right" },
      { "<C-S-Tab>",  "<cmd>BufferLineMovePrev<cr>",  desc = "Move buffer left" },
      { "<leader>`",  "<cmd>BufferLineTogglePin<cr>", desc = "Pin/unpin buffer" },
      { "<leader>ba", assign_buffer_to_group,         desc = "Bufferline: Assign file to group" },
      { "<leader>bs", switch_to_group_buffer,         desc = "Bufferline: Switch/Find files in group" },
    },
    init = function()
      require("config.utils").add_wk_group("<leader>b", "󰓩 Buffers")
    end,
    opts = {
      options = {
        mode                    = "buffers",
        color_icons             = true,
        show_buffer_close_icons = true,
        show_close_icon         = true,
        show_tab_indicators     = true,
        diagnostics             = "nvim_lsp",
        diagnostics_indicator   = function(count, level, _, _)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end,
        offsets                 = {
          {
            filetype   = "NvimTree",
            text       = "File Explorer",
            text_align = "center",
            separator  = true,
          },
        },
        groups                  = {
          options = {
            toggle_hidden_on_enter = true, -- Reveals the group tabs when entering a file inside it
          },
          items = {
            { name = "🔴 Group 1", matcher = function(buf) return vim.b[buf.id].group_slot == 1 end },
            { name = "🔵 Group 2", matcher = function(buf) return vim.b[buf.id].group_slot == 2 end },
            { name = "🟢 Group 3", matcher = function(buf) return vim.b[buf.id].group_slot == 3 end },
            { name = "🟡 Group 4", matcher = function(buf) return vim.b[buf.id].group_slot == 4 end },
            { name = "🟣 Group 5", matcher = function(buf) return vim.b[buf.id].group_slot == 5 end },
          },
        }
      },
    },
  }
}
