-- nvim/lua/plugins/GIT.lua
-- plugins directly related to git

return {
	-- fzf-lua
	-- searchable git changes and history
	{
		"ibhagwan/fzf-lua",
		keys = {
			{ "<leader>gd", "<cmd>FzfLua git_diff<cr>", desc = "Git diff (files)" },
			{ "<leader>gs", "<cmd>FzfLua git_status<cr>", desc = "Git status" },
			{ "<leader>gl", "<cmd>FzfLua git_commits<cr>", desc = "Git log" },
			{ "<leader>gL", "<cmd>FzfLua git_bcommits<cr>", desc = "Git log current file" },
		},
	},
	-- gitsigns.nvim
	-- the one-and-only git-related plugin people must install
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			signs_staged_enable = true,
			signcolumn = true,
			numhl = true,
			on_attach = function(bufnr)
				local gitsigns = require("gitsigns")
				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc, silent = true })
				end

				map("n", "[h", function()
					if vim.wo.diff then
						vim.cmd.normal({ "[c", bang = true })
					else
						gitsigns.nav_hunk("prev")
					end
				end, "Previous hunk")
				map("n", "]h", function()
					if vim.wo.diff then
						vim.cmd.normal({ "]c", bang = true })
					else
						gitsigns.nav_hunk("next")
					end
				end, "Next hunk")
				map("n", "<leader>gb", gitsigns.blame_line, "Git blame line")
				map("n", "<leader>ghd", gitsigns.diffthis, "Diff this file")
				map("n", "<leader>ghp", gitsigns.preview_hunk_inline, "Preview hunk inline")
				map({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<cr>", "Toggle stage hunk")
				map({ "o", "x" }, "ih", ":<c-u>Gitsigns select_hunk<cr>", "Select hunk")
			end,
		},
	},
	-- lazygit.nvim
	-- open up lazygit in nvim
	{
		"kdheepak/lazygit.nvim",
		lazy = true,
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		-- optional for floating window border decoration
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		-- setting the keybinding for LazyGit with 'keys' is recommended in
		-- order to load the plugin when the command is run for the first time
		keys = {
			{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
		},
	},
}
