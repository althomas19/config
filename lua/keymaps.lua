local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })
map("n", "<leader>?", function()
  vim.cmd("tabedit " .. vim.fn.stdpath("config") .. "/CHEATSHEET.md")
end, { desc = "Cheat sheet" })

-- Ctrl + h/j/k/l moves between splits AND tmux panes (see plugins/navigation.lua)

-- Split the current window (same keys as in the file picker / tree)
map("n", "<M-v>", "<cmd>vsplit<cr>", { desc = "Split side by side" })
map("n", "<C-\\>", "<cmd>vsplit<cr>", { desc = "Split side by side (Ctrl-| / Ctrl-\\)" })
map("n", "<M-s>", "<cmd>split<cr>", { desc = "Split below" })
map("n", "<C-_>", "<cmd>split<cr>", { desc = "Split below (Ctrl-_ = Ctrl+Shift+-)" })
map("n", "<C-s>", "<cmd>split<cr>", { desc = "Split below" })
-- Open the file path under the cursor in a split
map("n", "<leader>gv", "<cmd>vertical wincmd f<cr>", { desc = "Open file under cursor in side split" })

-- System (Windows) clipboard
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to system clipboard" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })

-- Move selected lines up/down in visual mode
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Keep selection when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Keep the cursor centred when jumping half-pages / through search results
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Briefly highlight what you just yanked
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.on_yank({ timeout = 200 }) end,
})

-- Reopen files where you left off
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
