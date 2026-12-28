local opt = vim.opt

opt.number = true          -- line numbers
opt.relativenumber = true  -- relative numbers (handy for 5j, 3k...)
opt.cursorline = true
opt.signcolumn = "yes"     -- stop text shifting when git/LSP signs appear
opt.scrolloff = 8          -- keep 8 lines visible above/below cursor
opt.mouse = "a"
opt.winborder = "rounded"  -- rounded borders on floating windows

opt.expandtab = true       -- spaces, not tabs
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.wrap = false

opt.ignorecase = true      -- case-insensitive search...
opt.smartcase = true       -- ...unless you type a capital

opt.splitright = true      -- :vsplit opens to the right
opt.splitbelow = true      -- :split opens below
opt.undofile = true        -- undo history survives closing the file
opt.updatetime = 250
opt.timeoutlen = 400

-- nvim-tree replaces the built-in file browser
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Show LSP errors/warnings inline
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
})

-- WSL: use the Windows clipboard for the "+ register
if vim.fn.has("wsl") == 1 then
  local paste = 'powershell.exe -NoLogo -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))'
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = { ["+"] = "clip.exe", ["*"] = "clip.exe" },
    paste = { ["+"] = paste, ["*"] = paste },
    cache_enabled = 0,
  }
end
