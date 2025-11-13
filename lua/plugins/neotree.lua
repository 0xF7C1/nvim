return {
  "nvim-neo-tree/neo-tree.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- 可选，用于显示图标
    "MunifTanjim/nui.nvim",
  },
  enabled = true,
  opts = {
    close_if_last_window = true, -- 如果最后一个窗口是neo-tree则关闭
    filesystem = {
      filtered_items = {
        hide_dotfiles = false,   -- 显示隐藏文件
        hide_gitignored = true,  -- 隐藏git忽略的文件
      },
    },
    window = {
      width = 20, -- 设置窗口宽度
      mappings = {
        ["<C-h>"] = "toggle_hidden", -- 映射Ctrl+h来切换隐藏文件显示
      }
    },
    event_handlers = {
      {
        event = "file_opened",
        handler = function(file_path)
          require("neo-tree.command").execute({ action = "close" })
        end,
      },
    },
  },
  keys = { -- 设置快捷键
    { "<leader>i", "<cmd>Neotree toggle<cr>", desc = "NeoTree" },
  },
}
