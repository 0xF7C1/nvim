return{
    "rolv-apneseth/tfm.nvim",
    enabled = true,
    config = function()
        vim.api.nvim_set_keymap("n", "<leader>e", "", {
            noremap = true,
            callback = require("tfm").open,
        })
    end,
}
