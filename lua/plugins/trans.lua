return {
    "bujnlc8/vim-translator",
    config = function()
        vim.g.translator_channel = 'youdao'
        vim.g.translator_outputype = 'popup'
        vim.g.translator_cache = 1
        vim.g.translator_cache_path = vim.fn.stdpath('cache') .. '/translator'
    end,
    vim.keymap.set('n', '<leader>tt', '<cmd>Tc<CR>', { desc = 'Translate cursor word' })
}
