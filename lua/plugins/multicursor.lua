-- Multiple cursors (like VS Code). Esc clears all extra cursors.
return {
  "jake-stewart/multicursor.nvim",
  branch = "1.0",
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()
    local map = vim.keymap.set

    -- Add a cursor at the next match of the word / selection (VS Code Ctrl-d)
    map({ "n", "x" }, "<C-n>", function() mc.matchAddCursor(1) end, { desc = "Cursor on next match" })
    map({ "n", "x" }, "<leader>ms", function() mc.matchSkipCursor(1) end, { desc = "Skip this match" })
    map({ "n", "x" }, "<leader>ma", mc.matchAllAddCursors, { desc = "Cursors on all matches" })

    -- Add a cursor on the line above / below
    map({ "n", "x" }, "<C-Up>", function() mc.lineAddCursor(-1) end, { desc = "Cursor on line above" })
    map({ "n", "x" }, "<C-Down>", function() mc.lineAddCursor(1) end, { desc = "Cursor on line below" })

    -- Ctrl + click to add/remove a cursor
    map("n", "<C-LeftMouse>", mc.handleMouse)
    map("n", "<C-LeftDrag>", mc.handleMouseDrag)
    map("n", "<C-LeftRelease>", mc.handleMouseRelease)

    -- Only active while there are multiple cursors
    mc.addKeymapLayer(function(layer)
      layer({ "n", "x" }, "<leader>mx", mc.deleteCursor, { desc = "Remove this cursor" })
      layer("n", "<Esc>", function()
        if not mc.cursorsEnabled() then mc.enableCursors() else mc.clearCursors() end
      end)
    end)
  end,
}
