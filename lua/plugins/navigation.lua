return {
  -- Ctrl + h/j/k/l moves between nvim splits and tmux panes seamlessly
  {
    "christoomey/vim-tmux-navigator",
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Window/pane left" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Window/pane down" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Window/pane up" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Window/pane right" },
    },
  },
  -- Alt + h/j/k/l moves the split divider in that direction (tmux panes too at the edge)
  {
    "mrjones2014/smart-splits.nvim",
    lazy = false,
    opts = { resize = { amount = 3 } },
    keys = {
      { "<M-h>", function() require("smart-splits").resize_left() end, desc = "Move divider left" },
      { "<M-j>", function() require("smart-splits").resize_down() end, desc = "Move divider down" },
      { "<M-k>", function() require("smart-splits").resize_up() end, desc = "Move divider up" },
      { "<M-l>", function() require("smart-splits").resize_right() end, desc = "Move divider right" },
    },
  },
  -- Jump anywhere on screen: press <leader>j, type 2 chars, then the label that appears
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = { modes = { char = { enabled = false }, search = { enabled = false } } },
    keys = {
      { "<leader>j", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Jump anywhere (flash)" },
      { "<leader>J", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Select code block" },
    },
  },
}
