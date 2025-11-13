return {
    'gelguy/wilder.nvim',
    event = 'CmdlineEnter',
    enabled = false,
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        local wilder = require('wilder')
        wilder.setup {
            modes = { ':' },
            next_key = '<Tab>',
            previous_key = '<S-Tab>',
        }
        wilder.set_option('renderer', wilder.popupmenu_renderer(
            wilder.popupmenu_palette_theme({
                highlights = {
                    border = 'Normal',
                },
                left = { 'a', wilder.popupmenu_devicons() },
                right = { 'a', wilder.popupmenu_scrollbar() },
                border = 'rounded',
                max_height = '75%',
                min_height = 0,
                prompt_position = 'bottom',
                reverse = 0, 
            })
        ))
        wilder.set_option('pipeline', {
            wilder.branch(
                wilder.cmdline_pipeline({
                    language = 'vim',
                    fuzzy = 1,
                }), wilder.search_pipeline()
            ),
        })
    end
}
