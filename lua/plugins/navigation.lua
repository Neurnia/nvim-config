-- nvim/lua/plugins/navigation.lua
-- plugins for searching, jumping, projects, and files

return {
	-- flash.nvim
	-- smart jump
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		---@type Flash.Config
		opts = {},
		-- stylua: ignore
		keys = {
			{ "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
			{ "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
			{ "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
			{ "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
			{ "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
		},
	},
	-- fzf-lua
	-- fuzzy finding for files, text, buffers, and Neovim features
	{
		"ibhagwan/fzf-lua",
		opts = {
			previewers = {
				codeaction = { diff_opts = { algorithm = "patience", ignore_whitespace = true } },
			},
		},
		config = function(_, opts)
			require("fzf-lua").setup(opts)
		end,
		-- stylua: ignore
		keys = {
			{ "<leader>ca", "<cmd>FzfLua lsp_code_actions silent=true<cr>", mode = { "n", "v" }, desc = "Show code actions" },
			{ "<leader>fb", "<cmd>FzfLua buffers sort_lastused=true<cr>", desc = "Find buffers" },
			{ "<leader>fB", "<cmd>FzfLua buffers show_unlisted=true show_quickfix=true<cr>", desc = "Find all buffers", },
			{ "<leader>fc", function() require("fzf-lua").files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find config files", },
			{ "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
			{ "<leader>fg", "<cmd>FzfLua git_files<cr>", desc = "Find Git files" },
			{ "<leader>fn", "<cmd>enew<cr>", desc = "New file" },
			{ "<leader>fd", "<cmd>FzfLua zoxide<cr>", desc = "Jump to directory" },
			{ "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Find recent files" },
			{ '<leader>s"', "<cmd>FzfLua registers<cr>", desc = "Registers" },
			{ "<leader>s/", "<cmd>FzfLua search_history<cr>", desc = "Search history" },
			{ "<leader>sa", "<cmd>FzfLua autocmds<cr>", desc = "Autocommands" },
			{ "<leader>sb", "<cmd>FzfLua blines<cr>", desc = "Buffer lines" },
			{ "<leader>sc", "<cmd>FzfLua command_history<cr>", desc = "Command history" },
			{ "<leader>sC", "<cmd>FzfLua commands<cr>", desc = "Commands" },
			{ "<leader>sd", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "Workspace diagnostics" },
			{ "<leader>sD", "<cmd>FzfLua diagnostics_document<cr>", desc = "Buffer diagnostics" },
			{ "<leader>sg", "<cmd>FzfLua live_grep<cr>", desc = "Live grep" },
			{ "<leader>sh", "<cmd>FzfLua helptags<cr>", desc = "Help tags" },
			{ "<leader>sH", "<cmd>FzfLua highlights<cr>", desc = "Highlight groups" },
			{ "<leader>sk", "<cmd>FzfLua keymaps<cr>", desc = "keymaps" },
			{ "<leader>sm", "<cmd>FzfLua marks<cr>", desc = "Marks" },
			{ "<leader>sM", "<cmd>FzfLua man_pages<cr>", desc = "Man pages" },
			{ "<leader>sp", "<cmd>FzfLua builtin<cr>", desc = "FzfLua pickers" },
			{ "<leader>sq", "<cmd>FzfLua quickfix<cr>", desc = "Quickfix list" },
			{ "<leader>sR", "<cmd>FzfLua resume<cr>", desc = "Resume last picker" },
			{ "<leader>ss", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Document symbols" },
			{ "<leader>sS", "<cmd>FzfLua lsp_live_workspace_symbols<cr>", desc = "Workspace symbols" },
			{ "<leader>sW", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word (cwd)" },
			{ "<leader>sW", "<cmd>FzfLua grep_visual<cr>", mode = "x", desc = "Grep selection (cwd)" },
		},
	},
	-- yazi.nvim
	-- yazi inside neovim
	{
		"mikavilpas/yazi.nvim",
		version = "*", -- use the latest stable version
		event = "VeryLazy",
		dependencies = {
			{ "nvim-lua/plenary.nvim", lazy = true },
		},
		config = function(_, opts)
			require("yazi").setup(opts)
		end,
		keys = {
			{
				"<leader>ee",
				mode = { "n", "v" },
				"<cmd>Yazi<cr>",
				desc = "Explore current file",
			},
			{
				"<leader>ed",
				"<cmd>Yazi cwd<cr>",
				desc = "Explore workspace directory",
			},
			{
				"<leader>er",
				"<cmd>Yazi toggle<cr>",
				desc = "Resume explorer",
			},
		},
		---@type YaziConfig | {}
		opts = {
			open_for_directories = false,
			keymaps = {
				show_help = "<f1>",
			},
		},
	},
}
