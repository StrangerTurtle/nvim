require('mini.indentscope').setup({
    symbol = '│',
    options = { try_as_border = true },
	draw = {
		--delay = 200,
	}
})

vim.api.nvim_set_hl(0, 'MiniIndentscopeSymbol', {
	link = 'Comment',
    bold = true,
})

vim.keymap.set('n', '<leader>mt', function()
	vim.g.miniindentscope_disable = not vim.g.miniindentscope_disable

	if vim.g.miniindentscope_disable then
		MiniIndentscope.undraw()
	else
		MiniIndentscope.draw()
	end
end)

vim.g.miniindentscope_disable = true
