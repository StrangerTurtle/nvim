vim.o.winborder = "double"

function ColorFix(color)
	color = color or "carbonfox" --theme from plugin
	vim.cmd.colorscheme(color)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
	vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
	vim.api.nvim_set_hl(0, "FloatTile", { bg = "none" })
end

ColorFix()
