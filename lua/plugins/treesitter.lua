-- Better syntax highlighting
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "bash", "css", "go", "gomod", "gosum", "gowork", "html", "javascript", "json", "lua", "markdown",
      "markdown_inline", "python", "query", "toml", "tsx", "typescript",
      "vim", "vimdoc", "yaml",
    })
    -- Turn on treesitter highlighting for any filetype with a parser
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args) pcall(vim.treesitter.start, args.buf) end,
    })
  end,
}
