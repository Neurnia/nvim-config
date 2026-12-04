-- nvim/lua/plugins/diagnostics.lua
-- plugins for diagnostics and code annotations

return {
	-- todo-comments.nvim
	-- Highlight, list and search todo comments
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		lazy = false,
		opts = {},
		-- keymaps for todo-comments
		keys = {
			{ "<leader>st", "<cmd>TodoFzfLua<cr>", desc = "Find todos" },
			{
				"]t",
				function()
					require("todo-comments").jump_next()
				end,
				desc = "Next todo comment",
			},
			{
				"[t",
				function()
					require("todo-comments").jump_prev()
				end,
				desc = "Previous todo comment",
			},
		},
	},
	-- tiny-inline-diagnostic.nvim
	-- inline diagnostic messages displayer with customizable styles and icons
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		priority = 1000,
		keys = {
			{ "<leader>cd", vim.diagnostic.open_float, desc = "Line diagnostics" },
		},
		config = function()
			require("tiny-inline-diagnostic").setup({
				options = {
					add_messages = { display_count = true },
					multilines = { enabled = true },
					show_source = { enabled = true },
				},
			})
			vim.diagnostic.config({
				virtual_text = false, -- Disable Neovim's default virtual text diagnostics
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "●",
						[vim.diagnostic.severity.WARN] = "●",
						[vim.diagnostic.severity.INFO] = "●",
						[vim.diagnostic.severity.HINT] = "●",
					},
				},
			})
		end,
	},
}
