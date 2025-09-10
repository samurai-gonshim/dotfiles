-- Leader キー（スペース）
vim.g.mapleader = " "

-- 行番号
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true

-- インデント
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- 検索
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- シンタックスハイライト
vim.cmd("syntax on")
vim.opt.termguicolors = true
vim.cmd("colorscheme desert")

----- lazy.nvim 読み込み

vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")

require("lazy").setup({
  "nvim-treesitter/nvim-treesitter", -- 強力なシンタックスハイライト
  "nvim-lualine/lualine.nvim",       -- ステータスライン
  "nvim-tree/nvim-web-devicons",     -- アイコン（lualineに必要）
  "nvim-telescope/telescope.nvim",   -- ← 追加！
  "nvim-lua/plenary.nvim",           -- Telescope 依存
})

---- telescope

local telescope = require("telescope.builtin")

-- ファイル検索
vim.keymap.set("n", "<leader>ff", telescope.find_files, { desc = "Find files" })

-- ripgrep を使った全文検索
vim.keymap.set("n", "<leader>fg", telescope.live_grep, { desc = "Live grep" })

-- 開いているバッファ一覧
vim.keymap.set("n", "<leader>fb", telescope.buffers, { desc = "Find buffers" })

-- ヘルプ検索
vim.keymap.set("n", "<leader>fh", telescope.help_tags, { desc = "Help tags" })

