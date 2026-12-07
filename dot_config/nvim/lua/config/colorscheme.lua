vim.cmd("colorscheme tokyonight")

-- transparent background
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
-- vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
-- vim.api.nvim_set_hl(0, "Pmenu", { bg = "none" })
--
-- vim.api.nvim_set_hl(0, "WinBar", { bg = "none" })
-- vim.api.nvim_set_hl(0, "WinBarNC", { bg = "none" })

vim.api.nvim_set_hl(0, "LspInlayHint", { bg = "none", link = "Comment", italic = true })
vim.api.nvim_set_hl(0, "CursorLine", { bg = "none" })
vim.api.nvim_set_hl(0, "TreesitterContext", { bg = "#1f2233" })
vim.api.nvim_set_hl(0, "StatusLine", { bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "none" })
-- vim.api.nvim_set_hl(0, 'Search', { bg = 'NvimDarkBlue' })
