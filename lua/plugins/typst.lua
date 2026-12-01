-- nvim/lua/plugins/typst.lua
-- Live Typst preview in the browser

return {
	{
		"chomosuke/typst-preview.nvim",
		version = "1.*",
		cmd = { "TypstPreview", "TypstPreviewToggle" },
		opts = {},
		keys = {
			{
				"<leader>cp",
				"<cmd>TypstPreviewToggle<cr>",
				ft = "typst",
				desc = "Toggle Typst browser preview",
			},
		},
	},
}
