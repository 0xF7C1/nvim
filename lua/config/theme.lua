vim.cmd('colorscheme onedark_dark')
vim.opt.winblend = 0
vim.api.nvim_set_hl(0, "StatusLine", {
    fg = "#000000",
    bg = "#ffffff",
})

vim.api.nvim_set_hl(0, "StatusLineNC", {
    bg = "#ffffff",
    fg = "#000000",
    bold = false,
})

vim.api.nvim_set_hl(0, 'Normal', { bg = '#000000', fg = '#ffffff' })
vim.api.nvim_set_hl(0, 'LineNR', { fg = '#FFFF00', force = true })
vim.api.nvim_set_hl(0, 'CursorLineNR', {
    fg = '#FFFF00',
    bg = '#333333',
    bold = true,
    nocombine = true,
    force = true
})
vim.api.nvim_set_hl(0, 'CursorLine', {
    bg = '#333333',
})
vim.api.nvim_set_hl(0, 'Cursorcolumn', {
    bg = '#333333',
})
vim.api.nvim_set_hl(0, "EndOfBuffer", {
    fg = "#0000FF"
})

vim.api.nvim_set_hl(0, "FlashBackdrop", { fg = "#808080" })
vim.api.nvim_set_hl(0, "FlashLabel", {
    fg = "#ffffff",
    bg = "#e01b24",
    underline = true,
    bold = true
})

vim.api.nvim_set_hl(0, "Visual", {
    bg = "#FFFFFF",
    fg = "#000000",
})

vim.api.nvim_set_hl(0, "VisualNC", {
    bg = "#CCCCCC",
    fg = "#000000",
})

vim.api.nvim_set_hl(0, "Search", {
    bg = "#1b6bcb",
    fg = "#FFFFFF",
    bold = true
})

vim.api.nvim_set_hl(0, "IncSearch", {
    bg = "#FFA500",
    fg = "black"
})

vim.api.nvim_set_hl(0, "CurSearch", {
    link = "Search"
})


vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { fg = "#61afef", bold = false })
vim.api.nvim_set_hl(0, "NeoTreeDirectoryIcon", { fg = "#e8bf68" })
vim.api.nvim_set_hl(0, "NeoTreeRootName", { fg = "#e06c75", bold = true })
vim.api.nvim_set_hl(0, "NeoTreeFileName", { fg = "#9ece6a" })
vim.api.nvim_set_hl(0, "NeoTreeFileIcon", { fg = "#61afef" })
vim.api.nvim_set_hl(0, "NeoTreeModified", { fg = "#e5c07b" })
vim.api.nvim_set_hl(0, "NeoTreeGitAdded", { fg = "#98c379" })
vim.api.nvim_set_hl(0, "NeoTreeGitModified", { fg = "#e5c07b" })
vim.api.nvim_set_hl(0, "NeoTreeGitDeleted", { fg = "#e06c75" })
vim.api.nvim_set_hl(0, "NeoTreeGitUntracked", { fg = "#d19a66" })
vim.api.nvim_set_hl(0, "NeoTreeGitIgnored", { fg = "#5c6370" })
vim.api.nvim_set_hl(0, "NeoTreeIndentMarker", { fg = "#393e48" })
vim.api.nvim_set_hl(0, "NeoTreeExpander", { fg = "#abb2bf" })
vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "#000000" })
vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "#000000" })
vim.api.nvim_set_hl(0, "NeoTreeSignColumn", { bg = "#1e222a" })
vim.api.nvim_set_hl(0, "NeoTreeWinSeparator", { fg = "#393e48", bg = "#1e222a" })

vim.api.nvim_set_hl(0, 'TelescopeNormal', { bg = '#000000' })    -- 使用主题默认背景
vim.api.nvim_set_hl(0, 'TelescopeBorder', { fg = '#ffb380', bg = 'NONE' })
vim.api.nvim_set_hl(0, 'TelescopeSelection', { bg = '#333333' }) -- Tokyo Night 的选择色
