-- Fuzzy finder for files, text, buffers...
return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = "FzfLua",
  keys = {
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
    { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Grep in project" },
    { "<leader>fw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word under cursor" },
    { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Open buffers" },
    -- Space Space: open files, most recent first (current file hidden, so Enter = previous file)
    { "<leader><leader>", "<cmd>FzfLua buffers ignore_current_buffer=true sort_lastused=true<cr>", desc = "Switch open file" },
    { "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recent files" },
    { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help" },
    { "<leader>fd", "<cmd>FzfLua diagnostics_document<cr>", desc = "Diagnostics" },
    { "<leader>/", "<cmd>FzfLua blines<cr>", desc = "Search in current file" },
    { "<leader>fk", "<cmd>FzfLua keymaps<cr>", desc = "Search keymaps" },
  },
  -- Alt-v / Alt-s split (Ctrl-v is paste in Windows Terminal); Ctrl-s / Ctrl-t still work too
  opts = function()
    local a = require("fzf-lua").actions
    return {
      actions = {
        files = {
          true, -- keep the default keys
          ["alt-v"] = a.file_vsplit,
          ["alt-s"] = a.file_split,
        },
      },
      winopts = {
        -- Ctrl-| (terminals send it as Ctrl-\) = side-by-side split.
        -- nvim swallows Ctrl-\ in the picker's terminal, so forward it to fzf as Alt-v.
        on_create = function()
          vim.keymap.set("t", "<C-\\>", function()
            vim.api.nvim_chan_send(vim.b.terminal_job_id, "\27v")
          end, { buffer = true, nowait = true })
          -- Ctrl-_ (Ctrl+Shift+-) = split below, forwarded as Alt-s
          for _, key in ipairs({ "<C-_>", "<C-/>" }) do
            vim.keymap.set("t", key, function()
              vim.api.nvim_chan_send(vim.b.terminal_job_id, "\27s")
            end, { buffer = true, nowait = true })
          end
        end,
      },
    }
  end,
}
