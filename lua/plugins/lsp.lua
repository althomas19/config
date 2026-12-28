-- Language servers: errors, go-to-definition, rename, hover docs...
-- Add more with :Mason (press i on a server to install it).
return {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  },
  config = function()
    -- Teach the Lua server about the `vim` global (for editing this config)
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        },
      },
    })

    require("mason-lspconfig").setup({
      ensure_installed = { "lua_ls", "pyright", "ts_ls", "bashls", "gopls" },
    })

    -- Go: format with gopls (gofmt) on save
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = "*.go",
      callback = function() vim.lsp.buf.format({ async = false }) end,
    })

    -- Keymaps available when a language server is attached.
    -- Built in already: K hover, grn rename, gra code action,
    -- grr references, gri implementation, [d / ]d next/prev diagnostic
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
        end
        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "Code action")
        map("<leader>k", vim.diagnostic.open_float, "Show error under cursor")
      end,
    })
  end,
}
