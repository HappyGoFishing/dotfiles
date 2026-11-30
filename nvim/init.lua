-- Minimal Neovim configuration
-- Requires Neovim 0.12+ and Git.

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Basic options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 1000
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.scrolloff = 8

-- Built-in package manager (Neovim 0.12+)
vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/gmr458/vscode_modern_theme.nvim",
})

require("vscode_modern").setup({
    cursorline = true,
    transparent_background = true,
    nvim_tree_darker = true,
})

vim.cmd.colorscheme("vscode_modern")

-- mini.nvim: use only the picker module
require("mini.pick").setup()

vim.keymap.set("n", "<leader>sf", function()
  MiniPick.builtin.files()
end, { desc = "Search files" })

vim.keymap.set("n", "<leader>sb", function()
  MiniPick.builtin.buffers()
end, { desc = "Search buffers" })

vim.keymap.set("n", "<leader>sg", function()
  MiniPick.builtin.grep_live()
end, { desc = "Live grep" })

-- Tree-sitter setup. Install parsers with :TSInstall <language>.
require("nvim-treesitter").setup()

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Example LSP configuration for Lua (LuaLS must be installed separately).
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
    },
  },
})

vim.lsp.enable({ "lua_ls", "rust_analyzer" })

-- LSP mappings and Neovim's built-in LSP completion
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local opts = { buffer = event.buf }

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, event.buf, {
        autotrigger = true,
      })
    end
  end,
})

-- General mappings
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search" })
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit" })
vim.keymap.set("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })

