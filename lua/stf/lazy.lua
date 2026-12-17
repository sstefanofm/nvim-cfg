-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

return require("lazy").setup({

  -- Telescope
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "andrew-george/telescope-themes",
      "nvim-telescope/telescope-ui-select.nvim",
    },
  },

  -- Themes
  {
    "rose-pine/neovim",
    name = "rose-pine",
  },
  {
    "nyoom-engineering/oxocarbon.nvim",
    name = "oxocarbon",
  },
  {
    "shaunsingh/nord.nvim",
    name = "nord",
  },
  {
    "rebelot/kanagawa.nvim",
  },

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
  },

  -- Git
  {
    "tpope/vim-fugitive",
  },
  {
    "lewis6991/gitsigns.nvim",
  },

  -- LSP
  {
    "neovim/nvim-lspconfig",
  },
  {
    "mfussenegger/nvim-jdtls",
  },

  -- Neo-tree
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
      "3rd/image.nvim",
    },
  },

  -- Lualine
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
  },

  -- None-ls
  {
    "nvimtools/none-ls.nvim",
    dependencies = {
      "nvimtools/none-ls-extras.nvim",
    },
  },

  -- Alpha
  {
    "goolord/alpha-nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
  },

  -- Completion
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
      "hrsh7th/cmp-nvim-lsp",
    },
  },

  -- Autopairs
  {
    "windwp/nvim-autopairs",
    opts = {},
  },

  -- Terminal
  {
    "akinsho/toggleterm.nvim",
    -- tag = "*",
    opts = {},
  },

  -- Flash
  {
    "folke/flash.nvim",
    opts = {},
  },

  -- Hardtime
  {
    "m4xshen/hardtime.nvim",
    lazy = false,
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    opts = {},
  },

  -- Notifications
  {
    "rcarriga/nvim-notify",
  },

})
