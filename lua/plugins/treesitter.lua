local ts = require('nvim-treesitter')

-- installs missing parsers in the background, skips ones already installed
ts.install({
	"bash",
	"c",
	"css",
	"java",
	"python",
	"lua",
	"javascript",
	"typescript",
	"html",
	"json",
	"toml",
	"go",
	"cpp",
	"markdown",
	"markdown_inline",
	"rust",
	"matlab",
})

-- highlighting per file auto command
vim.api.nvim_create_autocmd('FileType', {
	callback = function(args)
		-- pcall: silently skips filetypes with no parser installed
		if pcall(vim.treesitter.start, args.buf) then
			vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
