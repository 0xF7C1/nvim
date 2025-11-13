return {
    "nvimdev/indentmini.nvim",
    event = "BufEnter",
    config = function()
        require("indentmini").setup({
            char = "¦",
        })
        vim.cmd.highlight('IndentLine guifg=#555555')
        vim.cmd.highlight('IndentLineCurrent guifg=#555555')
    end,
}
