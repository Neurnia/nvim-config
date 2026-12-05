-- nvim/lua/plugins/typst.lua
-- Live Typst preview in the browser

return {
	-- typst-preview.nvim
	-- real time preview for Typst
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
	-- imselect.nvim
	-- auto IM switcher for Typst
	{
		"Neurnia/imselect.nvim",
		branch = "main",
		lazy = false,
		config = function()
			local imselect = require("imselect")
			imselect.set_inspector(require("imselect.inspector.typst"), { filetype = "typst" })
			imselect.setup({ filetypes = { "typst" } })

			-- replace Chinese marks with English ones
			local group = vim.api.nvim_create_augroup("TypstPunctuation", { clear = true })
			local ascii = {
				["¥"] = "$",
				["【"] = "[",
				["】"] = "]",
				["（"] = "(",
				["）"] = ")",
				["「"] = "{",
				["」"] = "}",
				["、"] = "\\",
			}
			vim.api.nvim_create_autocmd("InsertCharPre", {
				group = group,
				callback = function(ev)
					if vim.bo[ev.buf].filetype == "typst" then
						vim.v.char = ascii[vim.v.char] or vim.v.char
					end
				end,
			})

			-- snippets for replaced marks
			local function add_snippets()
				local ls = require("luasnip")
				ls.add_snippets("typst", {
					ls.snippet("人民币", ls.text_node("¥")),
					ls.snippet("顿号", ls.text_node("、")),
					ls.snippet("括号", { ls.text_node("（"), ls.insert_node(1), ls.text_node("）") }),
					ls.snippet("方括号", { ls.text_node("【"), ls.insert_node(1), ls.text_node("】") }),
					ls.snippet("直角引号", { ls.text_node("「"), ls.insert_node(1), ls.text_node("」") }),
				}, { key = "typst-punctuation" })
			end

			if vim.bo.filetype == "typst" then
				add_snippets()
			else
				vim.api.nvim_create_autocmd("FileType", {
					group = group,
					pattern = "typst",
					once = true,
					callback = add_snippets,
				})
			end
		end,
	},
}
