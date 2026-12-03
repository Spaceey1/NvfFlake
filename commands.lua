local function has_another_listed_buffer()
  local current_buffer = vim.api.nvim_get_current_buf()
  for _, buffer in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
    if buffer.bufnr ~= current_buffer then
      return true
    end
  end
  return false
end

local function close_focused_window_or_buffer()
  local window = vim.api.nvim_win_get_config(0)
  if window.relative ~= "" or window.external or vim.fn.winlayout()[1] ~= "leaf" then
    vim.cmd("close")
  elseif vim.fn.tabpagenr("$") == 1 and has_another_listed_buffer() then
    require("bufdelete").bufdelete(0, false)
  else
    vim.cmd("quit")
  end
end

vim.api.nvim_create_user_command("NvfClose", function(opts)
  if opts.bang then
    vim.cmd("quit!")
  else
    close_focused_window_or_buffer()
  end
end, { bang = true })

vim.api.nvim_create_user_command("NvfWriteClose", function(opts)
  if opts.bang then
    vim.cmd("wq!")
  else
    vim.cmd("write")
    close_focused_window_or_buffer()
  end
end, { bang = true })

vim.cmd([[cnoreabbrev <expr> q getcmdtype() ==# ':' && getcmdline() ==# 'q' ? 'NvfClose' : 'q']])
vim.cmd([[cnoreabbrev <expr> wq getcmdtype() ==# ':' && getcmdline() ==# 'wq' ? 'NvfWriteClose' : 'wq']])
