return {
  'neovim/nvim-lspconfig',
  enabled = true,
  dependencies = { 'saghen/blink.cmp' },
  vim.diagnostic.disable(),
  vim.diagnostic.config({
    underline = false,
    signs = false,
    update_in_insert = false,
    virtual_text = { spacing = 2, prefix = "●" },
    severity_sort = false,
    float = {
      border = "rounded",
    },
  }),
  opts = {
    servers = {
      lua_ls = {
        settings = {
          Lua = {
            runtime = { version = 'LuaJIT' },
            diagnostics = { globals = { 'vim' } },
            workspace = {
              library = {
                vim.api.nvim_get_runtime_file("", true),
                "${3rd}/love2d/library",
              }
            },
          }
        }
      },
      zls = {
      },
      clangd = {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=never"
        },
        init_options = {
          clangdFileStatus = true
        }
      },
      gdscript = {
        cmd = { 'socat', '-,ignoreeof', 'TCP:localhost:6008' },
        filetypes = { "gd", "gdscript", "gdscript3" },
      }
    }
  },
  config = function(_, opts)
    for server, config in pairs(opts.servers) do
      config.capabilities = require('blink.cmp').get_lsp_capabilities(config.capabilities)
      vim.lsp.config(server, config)
      vim.lsp.enable(server)
    end
  end,
}

