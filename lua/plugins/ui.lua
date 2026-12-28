return {
  -- Status line at the bottom
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "gruvbox-material",
        globalstatus = true,          -- one statusline across all splits
        section_separators = { left = "", right = "" },
        component_separators = "|",
      },
    },
  },
  -- Pops up available keys after you press <leader> (Space) and wait
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>m", group = "multicursor" },
        { "<leader>g", group = "git" },
        { "<leader>s", group = "session" },
      },
    },
  },
  -- Git change markers in the sign column
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false,
      on_attach = function(buf)
        local gs = require("gitsigns")
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
        end
        map("n", "]h", function() gs.nav_hunk("next") end, "Next git change")
        map("n", "[h", function() gs.nav_hunk("prev") end, "Prev git change")
        map("n", "<leader>gp", gs.preview_hunk, "Preview change")
        map("n", "<leader>gr", gs.reset_hunk, "Undo this change")
        map("n", "<leader>gs", gs.stage_hunk, "Stage this change")
        map("n", "<leader>gb", gs.blame_line, "Blame this line")
        map("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")
        map("n", "<leader>gd", gs.diffthis, "Diff file")
      end,
    },
  },
  -- Auto-close brackets and quotes
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
}
