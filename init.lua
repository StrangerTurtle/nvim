local install_path = vim.fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'

local bootstrap = false

if not vim.uv.fs_stat(install_path) then
	vim.fn.system({ 'git', 'clone', '--depth', '1',
		'https://github.com/wbthomason/packer.nvim', install_path })
	bootstrap = true
end

vim.cmd.packadd('packer.nvim')

require('packer').startup(function(use)
	use 'wbthomason/packer.nvim'

	use {
		'nvim-telescope/telescope.nvim', branch = '0.1.x',
		requires = { 'nvim-lua/plenary.nvim' },
	}

	use { 'nvim-treesitter/nvim-treesitter', branch = 'main', run = ':TSUpdate' }
	use 'xiyaowong/transparent.nvim'
	use 'EdenEast/nightfox.nvim'
	use 'nvim-tree/nvim-web-devicons'
	use 'nvim-mini/mini.files'
	use 'nvim-mini/mini.indentscope'
	use 'norcalli/nvim-colorizer.lua'
	use 'nvim-lualine/lualine.nvim'
	use 'mbbill/undotree'
end)

if bootstrap then
	-- first run: install everything, then restart nvim
	vim.api.nvim_create_autocmd('User', {
		pattern = 'PackerComplete',
		once = true,
		callback = function() vim.notify('Plugins installed, restart nvim') end,
	})
	require('packer').sync()
	return
end

require("core")
require("plugins")
