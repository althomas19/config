-- Sessions: quitting saves your open files/splits for the current folder.
-- Running `nvim` or `nvim .` in that folder restores them automatically.
return {
  "folke/persistence.nvim",
  lazy = false,
  opts = {},
  keys = {
    { "<leader>sr", function() require("persistence").load() end, desc = "Restore session" },
    { "<leader>sl", function() require("persistence").select() end, desc = "Pick a saved session" },
    { "<leader>sd", function() require("persistence").stop() end, desc = "Don't save session on quit" },
  },
  init = function()
    -- Read the startup args now: nvim-tree renames the `.` buffer before VimEnter
    local argc = vim.fn.argc()
    local first_arg = vim.fn.argv(0)
    local dir_arg = argc == 1 and vim.fn.isdirectory(first_arg) == 1

    -- Auto-restore when started as `nvim` or `nvim <folder>` (e.g. `nvim .`),
    -- but not `nvim file.txt`
    vim.api.nvim_create_autocmd("VimEnter", {
      nested = true,
      callback = function()
        if vim.g.started_with_stdin then return end
        if argc ~= 0 and not dir_arg then return end

        if dir_arg then vim.cmd.cd(vim.fn.fnameescape(first_arg)) end
        local p = require("persistence")
        if vim.fn.filereadable(p.current()) == 0 then return end -- nothing saved yet: keep the tree

        if dir_arg then
          -- Clear the folder view nvim-tree opened before restoring
          pcall(vim.cmd, "NvimTreeClose")
          vim.cmd("silent! %argdelete")
          for _, b in ipairs(vim.api.nvim_list_bufs()) do
            if vim.fn.isdirectory(vim.api.nvim_buf_get_name(b)) == 1 then
              pcall(vim.api.nvim_buf_delete, b, { force = true })
            end
          end
        end
        p.load()
      end,
    })
    -- Close the file tree before saving, otherwise it restores as a broken empty buffer
    vim.api.nvim_create_autocmd("User", {
      pattern = "PersistenceSavePre",
      callback = function()
        pcall(vim.cmd, "NvimTreeClose")
        -- Don't save the `.` from `nvim .`: on restore it reopens as a folder and wipes the layout
        vim.cmd("silent! %argdelete")
        for _, b in ipairs(vim.api.nvim_list_bufs()) do
          if vim.fn.isdirectory(vim.api.nvim_buf_get_name(b)) == 1 then
            pcall(vim.api.nvim_buf_delete, b, { force = true })
          end
        end
      end,
    })
  end,
}
