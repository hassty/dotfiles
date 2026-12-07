return {
	{
		"ray-x/go.nvim",
		-- master (go.nvim's default branch) requires Neovim 0.12+ and no longer
		-- depends on nvim-treesitter at all; the v0.11 tag is the frozen release
		-- for Nvim 0.11 (https://github.com/ray-x/go.nvim/blob/master/README.md).
		dependencies = {
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
		},
		opts = {
			-- gopls is already managed via after/lsp/gopls.lua + mason-lspconfig
			-- auto-enable, so don't let go.nvim run its own gopls setup.
			lsp_cfg = false,
			-- Formatting on save is already handled by the conform.nvim + goimports
			-- pipeline in lua/config/lsp.lua; don't add a second formatter here.
			-- Avoid requiring nvim-dap, which isn't installed in this config.
			dap_debug = false,
			-- go.nvim calls vim.lsp.inlay_hint.enable(true) globally regardless of
			-- lsp_cfg; keep hints off by default like the rest of this config
			-- (toggle with <leader>lh, see lua/config/lsp.lua).
			lsp_inlay_hints = { enable = false },
		},
		event = { "CmdlineEnter" },
		ft = { "go", "gomod" },
		build = ':lua require("go.install").update_all_sync()',
	},
}
