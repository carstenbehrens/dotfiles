-- ========================================================================== --
-- OPTIONS
-- ========================================================================== --

vim.cmd('syntax enable')
vim.opt.termguicolors = true -- enable 24-bit RGB colors

vim.opt.number = true -- line number
vim.opt.relativenumber = true -- relative line numbers
vim.opt.cursorline = true -- highlight current line
vim.opt.wrap = false -- do not wrap lines by default
vim.opt.scrolloff = 10 -- keep 10 lines above/below cursor
vim.opt.sidescrolloff = 10 -- keep 10 lines to left/right of cursor

vim.opt.tabstop = 2 -- tabwidth
vim.opt.shiftwidth = 2 -- indent width
vim.opt.softtabstop = 2 -- soft tab stop not tabs on tab/backspace
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.smartindent = true -- smart auto-indent
vim.opt.autoindent = true -- copy indent from current line

vim.opt.ignorecase = true -- case insensitive search
vim.opt.smartcase = true -- case sensitive if uppercase in string
vim.opt.hlsearch = true -- highlight search matches
vim.opt.incsearch = true -- show matches as you type

vim.opt.signcolumn = "yes" -- always show a sign column
vim.opt.colorcolumn = "100" -- show a column at 100 position chars
vim.opt.showmatch = true -- highlights matching brackets
vim.opt.cmdheight = 1 -- single line command line
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion options
vim.opt.showmode = false -- do not show the mode, instead have it in statusline
vim.opt.pumheight = 10 -- popup menu height
vim.opt.pumblend = 10 -- popup menu transparency
vim.opt.winblend = 0 -- floating window transparency
vim.opt.conceallevel = 0 -- do not hide markup
vim.opt.concealcursor = "" -- do not hide cursorline in markup
vim.opt.lazyredraw = true -- do not redraw during macros
vim.opt.synmaxcol = 300 -- syntax highlighting limit
vim.opt.fillchars = { eob = " " } -- hide "~" on empty lines

local undodir = vim.fn.expand("~/.vim/undodir")
if vim.fn.isdirectory(undodir) == 0 then
    vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false -- do not create a backup file
vim.opt.writebackup = false -- do not write to a backup file
vim.opt.swapfile = false -- do not create a swapfile
vim.opt.undofile = true -- do create an undo file
vim.opt.undodir = undodir -- set the undo directory
vim.opt.updatetime = 300 -- faster completion
vim.opt.timeoutlen = 500 -- timeout duration
vim.opt.ttimeoutlen = 50 -- key code timeout
vim.opt.autoread = true -- auto-reload changes if outside of neovim
vim.opt.autowrite = false -- do not auto-save

vim.opt.hidden = true -- allow hidden buffers
vim.opt.errorbells = false -- no error sounds
vim.opt.backspace = "indent,eol,start" -- better backspace behaviour
vim.opt.autochdir = false -- do not autochange directories
vim.opt.iskeyword:append("-") -- include - in words
vim.opt.path:append("**") -- include subdirs in search
vim.opt.selection = "inclusive" -- include last char in selection
vim.opt.mouse = "a" -- enable mouse support
vim.opt.clipboard:append("unnamedplus") -- use system clipboard
vim.opt.modifiable = true -- allow buffer modifications
vim.opt.encoding = "utf-8" -- set encoding

vim.opt.guicursor =
    "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

vim.opt.foldmethod = "expr" -- use expression for folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- use treesitter for folding
vim.opt.foldlevel = 99 -- start with all folds open

vim.opt.splitbelow = true -- horizontal splits go below
vim.opt.splitright = true -- vertical splits go right

vim.opt.wildmenu = true -- tab completion
vim.opt.wildmode = "longest:full,full" -- complete longest common match, full completion list, cycle through with Tab
vim.opt.diffopt:append("linematch:60") -- improve diff display
vim.opt.redrawtime = 10000 -- increase neovim redraw tolerance
vim.opt.maxmempattern = 20000 -- increase max memory

-- ========================================================================== --
-- AUTOCOMMANDS
-- ========================================================================== --

-- Auto-reload files changed externally (e.g., by AI agents or external tools)
vim.api.nvim_create_autocmd({"FocusGained", "BufEnter", "CmdlineLeave"}, {
    pattern = "*",
    command = "checktime"
})

-- ========================================================================== --
-- KEYMAPS
-- ========================================================================== --

-- Set Space as your Leader key (the "Mac" way to do shortcuts in Nvim)
vim.g.mapleader = " "

local map = function(mode, lhs, rhs)
    vim.keymap.set(mode, lhs, rhs, { noremap = true, silent = true })
end

-- 1. Your requested Escape shortcut
map('i', 'jk', '<Esc>')

-- 2. Save and quit with leader shortcuts (normal mode)
map('n', '<leader>s', '<cmd>w<CR>')   -- Space+s: save
map('n', '<leader>q', '<cmd>q<CR>')   -- Space+q: quit

-- 3. Stay in Visual Mode after indenting (Bonus for Mac users)
map('v', '<', '<gv')
map('v', '>', '>gv')

-- 4. Clear search highlighting with Escape in normal mode
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- 5. Window navigation with arrow keys (normal mode only)
map('n', '<Left>',  '<C-w>h')
map('n', '<Down>',  '<C-w>j')
map('n', '<Up>',    '<C-w>k')
map('n', '<Right>', '<C-w>l')

-- ========================================================================== --
-- PLUGINS (vim.pack — native, Neovim 0.12+)
-- ========================================================================== --

-- Disable netrw before nvim-tree loads (strongly advised by nvim-tree docs)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add({
    "https://github.com/olimorris/onedarkpro.nvim",
    "https://github.com/nvim-lua/plenary.nvim",           -- dependency of telescope
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/Saghen/blink.cmp",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/windwp/nvim-ts-autotag",
    "https://github.com/kylechui/nvim-surround",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/stevearc/conform.nvim",
    "https://github.com/folke/which-key.nvim",
    "https://github.com/sindrets/diffview.nvim",
})

-- ========================================================================== --
-- COLORSCHEME
-- ========================================================================== --

require("onedarkpro").setup({
	options = {
		transparency = true, -- let Ghostty's translucent background show through
	},
})

-- Follow the terminal: Neovim updates 'background' when Ghostty switches
-- between light and dark (DEC mode 2031), so pick the matching variant.
local function apply_colorscheme()
	vim.cmd.colorscheme(vim.o.background == "light" and "onelight" or "onedark")
end

apply_colorscheme()
vim.api.nvim_create_autocmd("OptionSet", {
	pattern = "background",
	callback = apply_colorscheme,
})
-- OptionSet doesn't fire during startup, so catch a background detected
-- before VimEnter too.
vim.api.nvim_create_autocmd("VimEnter", { callback = apply_colorscheme })

-- ========================================================================== --
-- COMPLETION (blink.cmp)
-- ========================================================================== --

require("blink.cmp").setup({
    fuzzy = { implementation = "lua" },
    keymap = { preset = "super-tab" },
    sources = {
        default = { "lsp", "buffer", "path" },
    },
    completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },
})

-- ========================================================================== --
-- EDITING COMFORT
-- ========================================================================== --

require("nvim-autopairs").setup()

local ok, tsconfigs = pcall(require, "nvim-treesitter.configs")
if ok then
    tsconfigs.setup({
        ensure_installed = { "typescript", "tsx", "javascript", "json", "html", "css", "lua", "vim", "markdown" },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        incremental_selection = {
            enable = true,
            keymaps = {
                init_selection = "<C-space>",
                node_incremental = "<C-space>",
                scope_incremental = "<C-s>",
                node_decremental = "<C-S-space>",
            },
        },
    })
end

require("nvim-ts-autotag").setup()

require("nvim-surround").setup()

-- Enable Treesitter-based indentation (for languages with treesitter parsers)
vim.opt.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

-- ========================================================================== --
-- FORMATTING (conform.nvim)
-- ========================================================================== --

require("conform").setup({
    formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        markdown = { "prettier" },
        yaml = { "prettier" },
    },
    format_on_save = { timeout_ms = 2000, lsp_format = "fallback" },
})

-- ========================================================================== --
-- WHICH-KEY
-- ========================================================================== --

require("which-key").setup()

-- ========================================================================== --
-- TELESCOPE
-- ========================================================================== --

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep,  { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers,    { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags,  { desc = "Telescope help tags" })

-- ========================================================================== --
-- LSP (native vim.lsp.config / vim.lsp.enable — Neovim 0.11+)
-- ========================================================================== --

-- TypeScript + JavaScript (single server handles both, incl. JSX/TSX)
-- Requires the server binary:  npm i -g typescript typescript-language-server
-- Semantic tokens are automatically enabled by Neovim 0.11+ if the server supports them
vim.lsp.config("ts_ls", {
    cmd = { "typescript-language-server", "--stdio" },
    filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx",
    },
    root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
})
vim.lsp.enable("ts_ls")

-- Familiar LSP keymaps (overload vanilla Vim commands with LSP-aware versions)
vim.keymap.set("n", "gd", vim.lsp.buf.definition,          { desc = "LSP: go to definition" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration,         { desc = "LSP: go to declaration" })
vim.keymap.set("n", "gi", vim.lsp.buf.implementation,      { desc = "LSP: go to implementation" })
vim.keymap.set("n", "gr", vim.lsp.buf.references,          { desc = "LSP: references" })
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,      { desc = "LSP: rename" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP: code action" })
-- K (hover) is already a Neovim default, nothing to add

-- ========================================================================== --
-- NVIM-TREE (file explorer sidebar)
-- ========================================================================== --

require("nvim-tree").setup()
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })

-- ========================================================================== --
-- DIFFVIEW (git diff viewer)
-- ========================================================================== --

require("diffview").setup({ use_icons = false })

vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewOpen<CR>",            { desc = "Diffview: open" })
vim.keymap.set("n", "<leader>gD", "<cmd>DiffviewClose<CR>",           { desc = "Diffview: close" })
vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory<CR>",     { desc = "Diffview: repo history" })
vim.keymap.set("n", "<leader>gf", "<cmd>DiffviewFileHistory %<CR>",   { desc = "Diffview: current file history" })
vim.keymap.set("n", "<leader>gt", "<cmd>DiffviewToggleFiles<CR>",     { desc = "Diffview: toggle file panel" })
