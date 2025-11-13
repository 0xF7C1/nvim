return {
    'saghen/blink.cmp',
    enabled = true,
    -- optional: provides snippets for the snippet source
    dependencies = {
        'xzbdmw/colorful-menu.nvim',
        'rafamadriz/friendly-snippets'
    },
    version = '1.*',
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
        keymap = {
            preset = "none",
            ["<CR>"] = { "accept", "fallback" },
            ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
            ["<Tab>"] = { "snippet_forward", "select_next", "fallback" },


            ["<C-b>"] = { "scroll_documentation_up", "fallback" },
            ["<C-f>"] = { "scroll_documentation_down", "fallback" },

            ["<C-e>"] = { "snippet_forward", "select_next", "fallback" },
            ["<C-u>"] = { "snippet_backward", "select_prev", "fallback" },
        },
        appearance = {
            nerd_font_variant = 'mono'
        },
        signature = {
            enabled = true,
            window = { border = 'rounded' }
        },
        completion = {
            ghost_text = { enabled = true },
            documentation = { auto_show = true },
            list = { selection = { preselect = false, auto_insert = true } },
            menu = {
                border = 'rounded',
                draw = {
                    components = {
                    }
                },
            },
            documentation = { window = { border = 'rounded' } },
        },
        cmdline = {
            enabled = true,
            keymap = { preset = 'cmdline' },
            sources = { 'buffer', 'cmdline' },
            completion = {
                trigger = {
                    show_on_blocked_trigger_characters = {},
                    show_on_x_blocked_trigger_characters = {},
                },
                list = {
                    selection = {
                        preselect = false,
                        auto_insert = true,
                    },
                },
                menu = { auto_show = function(ctx, _) return ctx.mode == 'cmdwin' end },
                ghost_text = { enabled = true },
            }
        },
        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
        fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    opts_extend = { "sources.default" }
}
