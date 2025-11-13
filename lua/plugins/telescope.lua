return {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.5",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "jonarrien/telescope-cmdline.nvim"
    },
    cmd = "Telescope",
    keys = {
        { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find files" },
        { "<leader>fg", function() require("telescope.builtin").live_grep() end,  desc = "Live Grep" },
        { "<leader>fb", function() require("telescope.builtin").buffers() end,    desc = "Find buffers" },
        { "<leader>fh", function() require("telescope.builtin").help_tags() end,  desc = "Help tags" },
    },
    config = function()
        require("telescope").setup({
            defaults = {
                theme = "ivy"
            },
            pickers = {
                find_files = {
                    theme = "ivy"
                },
                live_grep = {
                    theme = "ivy"
                },
                buffers = {
                    theme = "ivy"
                },
                help_tags = {
                    theme = "ivy"
                }
            },
            extensions = {
                lazy = {
                    icon = "",
                    theme = "ivy",
                    show_icon = true,
                    mappings = {
                        open_in_browser = "<C-o>",
                        open_in_file_browser = "<M-b>",
                        open_in_find_files = "<C-f>",
                        open_in_live_grep = "<C-g>",
                        open_in_terminal = "<C-t>",
                        open_plugins_picker = "<C-b>",
                        open_lazy_root_find_files = "<C-r>f",
                        open_lazy_root_live_grep = "<C-r>g",
                        change_cwd_to_plugin = "<C-c>d",
                    },
                    actions_opts = {
                        open_in_browser = {
                            auto_close = false,
                        },
                        change_cwd_to_plugin = {
                            auto_close = false,
                        },
                    },
                    custom_actions = {
                        ["<C-p>"] = function(prompt_bufnr, selected_entry)
                            dbg(selected_entry)
                            require("telescope.actions").close(prompt_bufnr)
                        end,
                    },
                    terminal_opts = {
                        relative = "editor",
                        style = "minimal",
                        border = "rounded",
                        title = "Telescope lazy",
                        title_pos = "center",
                        width = 0.5,
                        height = 0.5,
                    },
                },
                cmdline = {
                    picker   = {
                        layout_config = {
                            width  = 120,
                            height = 25,
                        }
                    },
                    mappings = {
                        complete      = '<Tab>',
                        run_selection = '<C-CR>',
                        run_input     = '<CR>',
                    },
                    overseer = {
                        enabled = true,
                    },
                },
            }
        })
        require('telescope').load_extension('cmdline')
    end,
}
