return {
    'code-biscuits/nvim-biscuits',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
    },
    opts = {
        default_config = {
            max_length = 12,
            min_distance = 5,
            prefix_string = "⚡"
        },
        language_config = {
        },
        vim.cmd.highlight("BiscuitColor guifg=yellow4")
    },
}
