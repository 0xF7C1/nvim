return {
    "lilydjwg/fcitx.vim",
    event = { "InsertEnter", "InsertLeave" },
    init = function()
        vim.g.fcitx5_remote = "/usr/bin/fcitx5-remote"

        vim.g.fcitx_restore_state = 1
        vim.g.fcitx_restore_per_buffer = 1
    end
}
