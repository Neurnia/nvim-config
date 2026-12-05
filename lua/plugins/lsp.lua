-- nvim/lua/plugins/lsp.lua
-- plugins related to LSPs

return {
	-- mason.nvim
	-- auto management of LSPs
	-- need to be loaded first in LSP-related plugins
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
		keys = {
			-- set keymap for open mason ui
			{ "<leader>cm", "<cmd>Mason<CR>", noremap = true, silent = true, desc = "Open Mason" },
		},
	},
	-- mason-lspconfig.nvim
	-- connect mason and lspconfig to make a smoother LSP configuring experience
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = {
				-- NOTE: add new LSPs here
				-- the plugin now automatically setup LSPs with nvim-lspconfig default settings
				"lua_ls",
				"clangd",
				"texlab",
				"tinymist",
				"harper_ls",
				"qmlls",
				"marksman",
			},
			automatic_enable = {
				exclude = { "stylua" },
			},
		},
	},
	-- nvim-lspconfig
	-- enables detailed configuration for LSPs
	{
		"neovim/nvim-lspconfig",
		keys = {
			{ "<leader>cl", "<cmd>checkhealth vim.lsp<cr>", desc = "LSP info" },
			{
				"<leader>uh",
				function()
					vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
				end,
				desc = "Toggle inlay hints",
			},
		},
		config = function()
			-- NOTE: config some nvim's builtin LSP-related things here

			-- Free the normal-mode gr prefix for the references picker.
			for _, lhs in ipairs({ "gra", "gri", "grn", "grr", "grt", "grx" }) do
				pcall(vim.keymap.del, "n", lhs)
			end

			local keymaps = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true })
			vim.api.nvim_create_autocmd("LspAttach", {
				group = keymaps,
				-- stylua: ignore
				callback = function(args)
					local function map(mode, lhs, rhs, desc, nowait)
						vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc, nowait = nowait })
					end

					-- LSP keymaps
					map( "n", "gd", "<cmd>FzfLua lsp_definitions jump1=true ignore_current_line=true<cr>", "Go to definition")
					map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
					map( "n", "gr", "<cmd>FzfLua lsp_references jump1=true ignore_current_line=true<cr>", "Show references", true)
					map( "n", "gI", "<cmd>FzfLua lsp_implementations jump1=true ignore_current_line=true<cr>", "Go to implementation")
					map( "n", "gy", "<cmd>FzfLua lsp_typedefs jump1=true ignore_current_line=true<cr>", "Go to type definition")
					map("n", "K", vim.lsp.buf.hover, "Hover documentation")
					map("n", "gK", vim.lsp.buf.signature_help, "Signature help")
					map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
					map("n", "<leader>co", function()
						vim.lsp.buf.code_action({
							apply = true,
							context = { only = { "source.organizeImports" }, diagnostics = {} },
						})
					end, "Organize imports")
					map({ "n", "x" }, "<leader>cc", vim.lsp.codelens.run, "Run CodeLens")
					map("n", "<leader>cC", function()
						vim.lsp.codelens.enable(true, { bufnr = args.buf })
					end, "Show CodeLens")
				end,
			})

			-- NOTE: special settings for LSPs

			-- lua_ls for lua
			-- Thanks to lazydev.nvim, now we only need to set up this minor setting!!
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = {
							disable = { "missing-fields" },
						},
					},
				},
			})

			-- TexLab for LaTeX intelligence. Cope with VimTeX
			vim.lsp.config("texlab", {
				settings = {
					texlab = {
						build = {
							onSave = false,
							forwardSearchAfter = false,
						},
						chktex = {
							onOpenAndSave = true,
							onEdit = false,
						},
						latexFormatter = "latexindent",
						latexindent = {
							modifyLineBreaks = false,
						},
					},
				},
			})

			-- Harper for the English language
			vim.lsp.config("harper_ls", {
				settings = {
					["harper_ls"] = { isolateEnglish = true },
				},
			})

			-- Prefer Arch's Qt-matched qmlls over Mason's bundled binary.
			-- The latter currently requires libodbc.so.2, which is not otherwise
			-- needed by this system.
			local system_qmlls = "/usr/lib/qt6/bin/qmlls"
			if vim.fn.executable(system_qmlls) == 1 then
				vim.lsp.config("qmlls", {
					cmd = { system_qmlls },
				})
			end

			-- tinymist for Typst
			vim.lsp.config("tinymist", {
				settings = {
					exportPdf = "onSave",
					formatterMode = "typstyle",
					formatterIndentSize = 4,
				},
			})

			-- NOTE: set up other LSPs here
		end,
	},
	-- lazydev.nvim
	-- add VIMRUNTIME library and other 3rd party libraries to lua_ls
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
}
