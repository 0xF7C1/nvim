-- ~/.config/nvim/lua/custom/fcitx.lua
local M = {}

M.cache = {}

function M.setup()
  -- 获取输入法状态
  local function get_im_status()
    local handle = io.popen("fcitx5-remote 2>/dev/null")
    if handle then
      local result = handle:read("*a")
      handle:close()
      return tonumber(result) or 0
    end
    return 0
  end

  -- 设置输入法状态
  local function set_im_status(status)
    if status == 1 then
      os.execute("fcitx5-remote -o >/dev/null 2>&1")
    else
      os.execute("fcitx5-remote -c >/dev/null 2>&1")
    end
  end

  -- 自动命令管理
  vim.api.nvim_create_autocmd({"InsertLeave", "BufLeave"}, {
    callback = function()
      local buf = vim.api.nvim_get_current_buf()
      M.cache[buf] = get_im_status()
      set_im_status(0)  -- 确保离开时是英文
    end
  })

  vim.api.nvim_create_autocmd({"InsertEnter", "BufEnter"}, {
    callback = function()
      local buf = vim.api.nvim_get_current_buf()
      if M.cache[buf] == 1 then
        vim.defer_fn(function()
          set_im_status(1)
        end, 50)
      end
    end
  })
end

return M
