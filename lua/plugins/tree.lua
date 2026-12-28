-- File explorer sidebar
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false,
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
    { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Show current file in tree" },
  },
  opts = {
    on_attach = function(buf)
      local api = require("nvim-tree.api")
      api.config.mappings.default_on_attach(buf)
      local function map(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { buffer = buf, nowait = true, desc = desc })
      end
      -- Alt-v / Alt-s split (Ctrl-v is paste in Windows Terminal)
      map("<M-v>", api.node.open.vertical, "Open: side-by-side split")
      map("<C-\\>", api.node.open.vertical, "Open: side-by-side split")
      map("<M-s>", api.node.open.horizontal, "Open: split below")
      map("<C-_>", api.node.open.horizontal, "Open: split below")
      map("<C-s>", api.node.open.horizontal, "Open: split below")
    end,
  },
}
