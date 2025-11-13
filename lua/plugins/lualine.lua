return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
        "neovim/nvim-lspconfig"
    },
    enabled = true,
    config = function()
        local vimer = {
            normal = {
                a = { bg = "#1a1b26", fg = "#7aa2f7", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            insert = {
                a = { bg = "#1a1b26", fg = "#9ece6a", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            visual = {
                a = { bg = "#1a1b26", fg = "#bb9af7", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            replace = {
                a = { bg = "#1a1b26", fg = "#f7768e", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            command = {
                a = { bg = "#1a1b26", fg = "#e0af68", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
        }
        local nvimer = {
            normal = {
                a = { bg = "#7aa2f7", fg = "#1a1b26", gui = "bold" }, 
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            insert = {
                a = { bg = "#9ece6a", fg = "#1a1b26", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            visual = {
                a = { bg = "#bb9af7", fg = "#1a1b26", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            replace = {
                a = { bg = "#f7768e", fg = "#1a1b26", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
            command = {
                a = { bg = "#e0af68", fg = "#1a1b26", gui = "bold" },
                b = { bg = "#16161e", fg = "#a9b1d6" },
                c = { bg = "#16161e", fg = "#c0caf5" }
            },
        }
        local lsp_status = {
            function()
                local clients = vim.lsp.get_clients()
                if #clients == 0 then
                    return " LSP"
                end

                local buf_clients = {}
                for _, client in ipairs(clients) do
                    if client.name ~= "null-ls" then
                        local is_attached = false
                        for _, bufnr in ipairs(client.attached_buffers or {}) do
                            if bufnr == vim.api.nvim_get_current_buf() then
                                is_attached = true
                                break
                            end
                        end

                        if is_attached then
                            table.insert(buf_clients, client.name)
                        end
                    end
                end

                if #buf_clients == 0 then
                    for _, client in ipairs(clients) do
                        if client.name ~= "null-ls" then
                            table.insert(buf_clients, client.name)
                        end
                    end
                end

                if #buf_clients > 0 then
                    return " " .. #buf_clients
                end
                return " LSP"
            end,
            color = { fg = "#7aa2f7", bg = "#16161e" }
        }
        local lsp_diagnostics = {
            "diagnostics",
            sources = { "nvim_diagnostic" },
            symbols = {
                error = "",
                warn = "",
                info = "",
                hint = ""
            },
            colored = true,
            update_in_insert = false,
        }

        require("lualine").setup({
            options = {
                theme = nvimer,
                component_separators = { left = '|', right = '|' },
                section_separators = { left = '', right = '' },
                globalstatus = true,
                disabled_filetypes = { "alpha", "dashboard" },
                refresh = {
                    statusline = 1000,
                    winbar = 1000
                }
            },
            sections = {
                lualine_a = { "mode",
            },
            lualine_b = {
                {
                    "branch",
                }
            },

            lualine_c = {
                {
                    "filename",
                    path = 2,
                    symbols = {
                        modified = "●",
                        readonly = "",
                        unnamed = ""
                    },
                    color = { fg = "#9ece6a", gui = "bold" }
                }
            },
            lualine_x = {
                {
                    "filetype",
                    color = { fg = "#f7768e" }
                },
                {
                    "encoding",
                    function()
                        if vim.bo.fileformat:upper() == nil
                            then
                                return "idk"
                            else
                                return "" .. vim.bo.fileformat:upper()
                            end
                        end,
                        color = { fg = "#e0af68" }
                    },
                    {
                        function()
                            local file = vim.api.nvim_buf_get_name(0)
                            if file == '' or vim.fn.filereadable(file) == 0 then
                                return 'empty'
                            end

                            local f = io.open(file, "r")
                            if not f then
                                return ''
                            end
                            local size = f:seek("end")
                            f:close()

                            local suffixes = { 'B', 'KB', 'MB', 'GB' }
                            local i = 1
                            while size > 1024 and i < #suffixes do
                                size = size / 1024
                                i = i + 1
                            end

                            return string.format('%0.1f%s', size, suffixes[i])
                        end,
                        color = { fg = "#7aa2f7" },
                    },
                    {
                        "location",
                        color = { fg = "#bb9af7", bg = "#1a1b26", gui = "bold" }
                    },
                },
                lualine_z = {
                    {
                        function() return os.date("%H:%M") end,
                        icon = "",
                        theme = nvimer,
                    }
                }
            },
            extensions = { "nvim-tree", "fugitive" }
        })
    end
}
