-- Autocomplete popup (LSP, file paths, buffer words, snippets)
-- Enter accepts, Ctrl-n / Ctrl-p (or arrows) move, Ctrl-e closes
return {
  "saghen/blink.cmp",
  version = "1.*",
  dependencies = { "rafamadriz/friendly-snippets" },
  opts = {
    keymap = { preset = "enter" },
    completion = { documentation = { auto_show = true } },
    signature = { enabled = true },
  },
}
