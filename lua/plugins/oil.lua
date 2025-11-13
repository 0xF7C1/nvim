return {
    "stevearc/oil.nvim",
    enabled = true,
    opts = {},
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("oil").setup({
            view_options = {
                show_hidden = true,
            },
            columns = {
                "icon",
                --"permissions",
                --"size",
                --"mtime",
            },
            keymaps = {
                ["K"] = "actions.parent",
                ["q"] = "actions.close",
            },
        })
    end,
}
