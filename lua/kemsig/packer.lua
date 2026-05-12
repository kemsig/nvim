-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'
  use {
	  'nvim-telescope/telescope.nvim', tag = '0.1.8',
	  -- or                            , branch = '0.1.x',
	  requires = { {'nvim-lua/plenary.nvim'} }
  }
  -- insert colorscheme here
  use { "catppuccin/nvim", as = "catppuccin" }

  use {
      "AlphaTechnolog/pywal.nvim",
      as = "pywal"
  }

  use ('nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'}) 
  use ('theprimeagen/harpoon') 
  use ('mbbill/undotree') 
  use ('tpope/vim-fugitive')

  use {
	  'VonHeikemen/lsp-zero.nvim',
	  branch = 'v4.x',
	  requires = {
		  -- LSP Support
		  {'neovim/nvim-lspconfig'},
		  {'williamboman/mason.nvim'},
		  {'williamboman/mason-lspconfig.nvim'},

		  -- Autocompletion
		  {'hrsh7th/nvim-cmp'},
		  {'hrsh7th/cmp-buffer'},
		  {'hrsh7th/cmp-path'},
		  {'saadparwaiz1/cmp_luasnip'},
		  {'hrsh7th/cmp-nvim-lsp'},
		  {'hrsh7th/cmp-nvim-lua'},

		  -- Snippets
		  {'L3MON4D3/LuaSnip'},
		  {'rafamadriz/friendly-snippets'},
	  }
  }

  use({
      "kawre/leetcode.nvim",
      run = ":TSUpdate html", -- updates treesitter for HTML if needed
      requires = {
          { "nvim-lua/plenary.nvim" },
          { "MunifTanjim/nui.nvim" },
      },
      config = function()
          require("leetcode").setup({
              -- Add your custom opts here
              -- e.g.,
              -- lang = "python3",
              -- storage = "~/leetcode", -- for saving problems locally
              arg = "leetcode.nvim",
              lang = "python3",

          })
      end,
  })



end)
