local function has_multiple_listed_buffers()
  local listed_buffers = vim.tbl_filter(function(bufnr)
    return vim.api.nvim_buf_is_valid(bufnr) and vim.bo[bufnr].buflisted
  end, vim.api.nvim_list_bufs())

  return #listed_buffers > 1
end

local function close_current_buffer_or_quit()
  if has_multiple_listed_buffers() then
    require("bufdelete").bufdelete(0, true)
  else
    vim.cmd("q!")
  end
end

function _G.nvf_q()
  close_current_buffer_or_quit()
end

-- Close the current buffer with :q when more than one listed buffer is open.
-- With a single listed buffer, force-quit without prompting to save.
function _G.nvf_q_abbreviation()
  local is_q_command = vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "q"
  if not is_q_command then
    return "q"
  end

  return has_multiple_listed_buffers() and "lua _G.nvf_q()" or "q!"
end

-- Write only the current buffer with :w, then close the current buffer or quit.
function _G.nvf_wq_abbreviation()
  local is_wq_command = vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "wq"
  return is_wq_command and "lua _G.nvf_wq()" or "wq"
end

function _G.nvf_wq()
  local write_succeeded = pcall(vim.cmd, "write")
  if write_succeeded then
    close_current_buffer_or_quit()
  end
end

vim.cmd("cnoreabbrev <expr> q v:lua.nvf_q_abbreviation()")
vim.cmd("cnoreabbrev <expr> wq v:lua.nvf_wq_abbreviation()")
