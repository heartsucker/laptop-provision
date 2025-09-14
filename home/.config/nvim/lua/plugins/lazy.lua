-- bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  -- adds VSCode-like pictograms to NeoVim built-in LSP
  { "onsails/lspkind.nvim" },

  -- Deep buffer integration for Git
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require('gitsigns').setup()
    end,
  },

  -- picker for 𝑨𝕃𝚻 Font Characters, Symbols Σ, Nerd Font Icons  & Emojis ✨
  {
    "ziontee113/icon-picker.nvim",
    config = function()
      require("icon-picker").setup({ disable_legacy_commands = true })
    end,
  },

  -- file explorer
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    requires = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("nvim-tree").setup {
        sort = { sorter = "case_sensitive" },
        view = {
          width = 30,
          adaptive_size = true,
        },
        renderer = { group_empty = true },
        filters = { dotfiles = false },
      }
    end,
  },

  -- surround things with parentheses, brackets, XML tags, etc.
  { "tpope/vim-surround" },

  -- adds filetype glyphs (icons) to various vim plugins.
  { "ryanoasis/vim-devicons" },

  -- Automatically reopen the files and windows you had open
  {
    'rmagatti/auto-session',
    config = function()
      require("auto-session").setup {
        log_level = "error",
        auto_session_suppress_dirs = { "~/", "~/Downloads" },
      }
    end,
  },

--  -- previewing native LSP's goto definition, type definition, implementation, declaration and references calls in floating windows
--  {
--    'rmagatti/goto-preview',
--    config = function() require('goto-preview').setup {} end,
--  },

  -- automatically pair delimiters
  {
    "windwp/nvim-autopairs",
     config = function() require("nvim-autopairs").setup {} end,
  },

  -- toggle comments
  {
    'terrortylor/nvim-comment',
    dependencies = 'JoosepAlviste/nvim-ts-context-commentstring',
    config = function()
      require("nvim_comment").setup({
        create_mappings = false,
      })
    end
  },

  -- buffer tab styling
  {
    'akinsho/bufferline.nvim',
    dependencies = 'nvim-tree/nvim-web-devicons',
  },

  { -- LSP Configuration & Plugins
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs to stdpath for neovim
      'williamboman/mason.nvim',
      'williamboman/mason-lspconfig.nvim',

      -- Useful status updates for LSP
      'j-hui/fidget.nvim',
    }
  },

-- TODO needs LSP?
--  { -- Autocompletion
--    'hrsh7th/nvim-cmp',
--    dependencies = {
--      'hrsh7th/cmp-nvim-lsp',
--      'L3MON4D3/LuaSnip',
--      'saadparwaiz1/cmp_luasnip',
--    },
--  },
--
   -- Fancier statusline
  {
    'nvim-lualine/lualine.nvim',
     dependencies = { 'nvim-tree/nvim-web-devicons' },
  },

  -- Fuzzy Finder (files, lsp, etc)
  {
    'nvim-telescope/telescope.nvim',
    branch = '0.1.x',
    dependencies = { 'nvim-lua/plenary.nvim' },
  },
  { 'nvim-telescope/telescope-symbols.nvim' },
})
