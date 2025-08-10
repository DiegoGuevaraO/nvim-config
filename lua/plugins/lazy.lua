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
    --{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd("colorscheme gruvbox-material")
  end
},
	{
    	 'nvim-telescope/telescope.nvim', tag = '0.1.8',
      	 dependencies = { 'nvim-lua/plenary.nvim' }
    	},
	{
  	 "nvim-tree/nvim-tree.lua",
  	 version = "*",
  	 lazy = false,
  	 dependencies = {
    	 "nvim-tree/nvim-web-devicons",
  	},
   	 config = function()
    	 require("nvim-tree").setup {}
  	 end,
	},
	{'akinsho/bufferline.nvim', version = "*", dependencies = 'nvim-tree/nvim-web-devicons'},
    -- En tu archivo de configuración de lazy.nvim
{
  "neovim/nvim-lspconfig",
  dependencies = {
    -- Instalador de los servidores de lenguaje
    { "williamboman/mason.nvim" },
    -- Conexión entre mason y lspconfig
    { "williamboman/mason-lspconfig.nvim" },
  },
  config = function()
    -- Esta función se encarga de conectar los servidores instalados
    -- con lspconfig.

    -- Inicializa Mason
    require("mason").setup()

    -- Inicializa la configuración de lspconfig para los servidores instalados
    require("mason-lspconfig").setup({
      -- Aquí declaras los servidores que quieres que se configuren
      ensure_installed = { "gopls", "graphql", "yamlls", "dockerls" },
      handlers = {
        -- Una configuración simple y por defecto para todos los LSP
        function(server_name)
          require("lspconfig")[server_name].setup({})
        end,
      },
    })
  end,
},

-- Opcional: Un plugin para auto-completado
{
  "hrsh7th/nvim-cmp",
  dependencies = { "hrsh7th/cmp-nvim-lsp" },
  config = function()
    local cmp = require("cmp")
    cmp.setup({
      sources = {
        { name = "nvim_lsp" },
      },
      mapping = {
      ["<C-n>"] = cmp.mapping.select_next_item(), -- Mover a la siguiente
      ["<C-p>"] = cmp.mapping.select_prev_item(), -- Mover a la anterior
      ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirmar
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        else
          fallback()
        end
      end, { "i", "s" }),
      ["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        else
          fallback()
        end
      end, { "i", "s" }),
     },
    })
  end,
},
{
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
},
{
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('lualine').setup({
      options = {
        icons_enabled = true,
        theme = 'auto'
      }
    })
  end
},
{
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "go", "lua", "javascript", "typescript", "html", "css" },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end
}
})
