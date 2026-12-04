-- nvim/lua/plugins/editing.lua
-- plugins related to editing text and code

return {
	-- conform.nvim
	-- code formatter
	{
		"stevearc/conform.nvim",
		dependencies = { "mason-org/mason.nvim" },
		event = { "BufReadPost" },
		cmd = { "ConformInfo" },
		keys = {
			{
				-- Customize or remove this keymap to your liking
				"<leader>cf",
				function()
					require("conform").format({ async = true })
				end,
				mode = "",
				desc = "Format buffer",
			},
			{
				"<leader>cF",
				function()
					require("conform").format({ formatters = { "injected" }, lsp_format = "never", timeout_ms = 3000 })
				end,
				mode = { "n", "x" },
				desc = "Format injected languages",
			},
		},
		-- This will provide type hinting with LuaLS
		---@module "conform"
		---@type conform.setupOpts
		opts = {
			-- Define your formatters
			formatters_by_ft = {
				markdown = { "prettierd" },
				tex = { "latexindent" },
				plaintex = { "latexindent" },

				-- the config filetypes
				yaml = { "prettierd" },
				toml = { "taplo" },
				lua = { "stylua" },

				-- cpp and c formatting have done by LSPs
				-- cpp = { "clangd" },
				-- c = { "clangd" },
				-- python = { "isort", "black" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
			},
			-- Set default options
			default_format_opts = {
				lsp_format = "fallback",
			},
			format_on_save = function(bufnr)
				local ft = vim.bo[bufnr].filetype
				-- Manual formatting for LaTex
				if ft == "tex" or ft == "plaintex" or ft == "bib" then
					return nil
				end

				return { timeout_ms = 500 }
			end,
			-- Customize formatters
			formatters = {
				taplo = {
					command = "taplo",
					-- stylua: ignore 
					args = {
						"format",
						"--option", "align_entries=true",
						"--option", "indent_string=\t",
						"-",
					},
				},
			},
		},
		init = function()
			-- If you want the formatexpr, here is the place to set it
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
		end,
	},
	-- mason-tool-installer
	-- automatically install formatters used by conform.nvim
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				"prettier",
				"prettierd",
				"stylua",
				"taplo",
			},
		},
	},
	-- nvim-autopairs
	-- autopair for multiple characters
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
		opts = { check_ts = true },
	},
	-- mini.surround
	-- surround actions
	{
		"nvim-mini/mini.surround",
		version = "*",
		opts = {
			mappings = {
				add = "gsa", -- Add surrounding in Normal and Visual modes
				delete = "gsd", -- Delete surrounding
				find = "gsf", -- Find surrounding (to the right)
				find_left = "gsF", -- Find surrounding (to the left)
				highlight = "gsh", -- Highlight surrounding
				replace = "gsr", -- Replace surrounding
			},
		},
		config = function(_, opts)
			local surround = require("mini.surround")
			surround.setup(opts)
			vim.keymap.set("n", "gsn", surround.update_n_lines, { desc = "Update surround search range" })
		end,
	},
	-- grug-far.nvim
	-- find and replace plugin for neovim
	{
		"MagicDuck/grug-far.nvim",
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {},
		-- keymaps for grug-far
		keys = {
			{
				"<leader>sr",
				function()
					local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
					require("grug-far").open({
						transient = true,
						prefills = {
							filesFilter = ext and ext ~= "" and "*." .. ext or nil,
						},
					})
				end,
				mode = { "n", "x" },
				desc = "Search and replace",
			},
		},
	},
}
