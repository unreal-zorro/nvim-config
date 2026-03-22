return {
	'stevearc/dressing.nvim',
	config = function()
		require('dressing').setup({
			input = {
				win_options = {
					winhighlight = 'Normal:CmpPmeny,FloatBorder:CmpPmenyBorder,CursorLine:PmenySel,Search:None'
				},
			}
		})
	end
}
