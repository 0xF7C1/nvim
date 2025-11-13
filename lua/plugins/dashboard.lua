return {
  "mhinz/vim-startify",
  config = function()
    vim.g.startify_custom_header = {
      ' ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗',
      ' ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║',
      ' ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║',
      ' ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║',
      ' ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║',
      ' ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝',
      '    ⚡welcome back，vimer',
    }
    vim.g.startify_files_number = 10
    vim.g.startify_session_dir = vim.fn.stdpath('data') .. '/sessions'
  end,
}
