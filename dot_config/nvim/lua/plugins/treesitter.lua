-- Only the languages actually used in this config; add more with :TSInstall
-- as needed instead of installing everything (main branch compiles parsers
-- locally via tree-sitter-cli, unlike master's precompiled-style installs).
local langs = {
	"bash",
	"c",
	"comment",
	"cpp",
	"css",
	"devicetree",
	"diff",
	"dockerfile",
	"git_config",
	"gitcommit",
	"gitignore",
	"go",
	"gomod",
	"gosum",
	"gowork",
	"html",
	"javascript",
	"json",
	"kconfig",
	"lua",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"regex",
	"scss",
	"sql",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"vue",
	"yaml",
}

-- jsonc isn't a separate parser on the main branch; reuse json's.
vim.treesitter.language.register("json", "jsonc")

return {
	{
		"nvim-treesitter/nvim-treesitter",
		-- master is frozen at Nvim 0.11 compat (per its own README). Core's
		-- query capture shape changed (match[id] is now always a TSNode[]
		-- instead of a single node), which crashes master's
		-- query_predicates.lua on 0.12+. main is the maintained rewrite.
		branch = "main",
		build = ":TSUpdate",
		lazy = false,
		config = function()
			require("nvim-treesitter").setup({})
			require("nvim-treesitter").install(langs)

			-- Highlighting/folding/indentation are no longer auto-enabled by a
			-- configs.setup{} call on main; wire them up per filetype ourselves.
			vim.api.nvim_create_autocmd("FileType", {
				pattern = vim.list_extend({ "jsonc" }, langs),
				callback = function()
					vim.treesitter.start()
					vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
		dependencies = {
			{
				"nvim-treesitter/nvim-treesitter-context",
				keys = {
					{ "<leader>lC", "<cmd>TSContext toggle<cr>" },
				},
			},
			{
				"nvim-treesitter/nvim-treesitter-textobjects",
				branch = "main",
				init = function()
					-- Avoid conflicts with Neovim's built-in per-filetype textobject
					-- mappings (see :h ft-syntax) now that we define our own below.
					vim.g.no_plugin_maps = true
				end,
				config = function()
					require("nvim-treesitter-textobjects").setup({
						select = {
							lookahead = false,
							selection_modes = {
								["@parameter.outer"] = "v", -- charwise
								["@function.outer"] = "V", -- linewise
								["@class.outer"] = "<c-v>", -- blockwise
							},
							include_surrounding_whitespace = false,
						},
						move = {
							set_jumps = true,
						},
					})

					local select = require("nvim-treesitter-textobjects.select")
					local move = require("nvim-treesitter-textobjects.move")
					local swap = require("nvim-treesitter-textobjects.swap")

					local function map(modes, lhs, rhs, desc)
						vim.keymap.set(modes, lhs, rhs, { desc = desc })
					end

					-- select
					map({ "x", "o" }, "af", function()
						select.select_textobject("@function.outer", "textobjects")
					end)
					map({ "x", "o" }, "if", function()
						select.select_textobject("@function.inner", "textobjects")
					end)
					map({ "x", "o" }, "ia", function()
						select.select_textobject("@parameter.inner", "textobjects")
					end)
					map({ "x", "o" }, "aa", function()
						select.select_textobject("@parameter.outer", "textobjects")
					end)
					map({ "x", "o" }, "ac", function()
						select.select_textobject("@class.outer", "textobjects")
					end)
					map({ "x", "o" }, "ic", function()
						select.select_textobject("@class.inner", "textobjects")
					end, "Select inner part of a class region")
					map({ "x", "o" }, "as", function()
						select.select_textobject("@local.scope", "locals")
					end, "Select language scope")

					-- swap
					map("n", "<leader>a", function()
						swap.swap_next("@parameter.inner")
					end)
					map("n", "<leader>A", function()
						swap.swap_previous("@parameter.inner")
					end)

					-- move
					map({ "n", "x", "o" }, "]f", function()
						move.goto_next_start("@function.outer", "textobjects")
					end)
					map({ "n", "x", "o" }, "]]", function()
						move.goto_next_start("@class.outer", "textobjects")
					end, "Next class start")
					map({ "n", "x", "o" }, "]o", function()
						move.goto_next_start({ "@loop.inner", "@loop.outer" }, "textobjects")
					end)
					map({ "n", "x", "o" }, "]s", function()
						move.goto_next_start("@local.scope", "locals")
					end, "Next scope")
					map({ "n", "x", "o" }, "]z", function()
						move.goto_next_start("@fold", "folds")
					end, "Next fold")

					map({ "n", "x", "o" }, "]F", function()
						move.goto_next_end("@function.outer", "textobjects")
					end)
					map({ "n", "x", "o" }, "][", function()
						move.goto_next_end("@class.outer", "textobjects")
					end)

					map({ "n", "x", "o" }, "[f", function()
						move.goto_previous_start("@function.outer", "textobjects")
					end)
					map({ "n", "x", "o" }, "[[", function()
						move.goto_previous_start("@class.outer", "textobjects")
					end)

					map({ "n", "x", "o" }, "[F", function()
						move.goto_previous_end("@function.outer", "textobjects")
					end)
					map({ "n", "x", "o" }, "[]", function()
						move.goto_previous_end("@class.outer", "textobjects")
					end)

					map({ "n", "x", "o" }, "]i", function()
						move.goto_next("@conditional.outer", "textobjects")
					end)
					map({ "n", "x", "o" }, "[i", function()
						move.goto_previous("@conditional.outer", "textobjects")
					end)
				end,
			},
		},
	},
}
