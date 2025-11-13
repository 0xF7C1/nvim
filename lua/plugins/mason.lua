return{
   "williamboman/mason.nvim",
   --"mason-org/mason-registry",
   enabled = true,
  dependencies = { "mason-org/mason-registry" },
   opts = {
      ensure_installed = {
        "lua-language-server",
        "html-lsp",
        "prettier",
        "stylua"
      },
      automatic_enable = {
          exclude = {},
      },
    },
  }
