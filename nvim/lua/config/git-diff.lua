local M = {}

local function buffer_side(name)
  if name:match('^fugitive://') then
    return ({ ['1'] = 'BASE', ['2'] = 'LOCAL', ['3'] = 'REMOTE' })[name:match('//([123])/')]
  end
  local filename = vim.fs.basename(name)
  for _, side in ipairs({ 'LOCAL', 'REMOTE', 'BASE' }) do
    if filename:match('_' .. side .. '_%d+[._]') or filename:match('_' .. side .. '_%d+$') then
      return side
    end
  end
end

local function conflict_range(buffer)
  local lines = vim.api.nvim_buf_get_lines(buffer, 0, -1, false)
  local row = vim.api.nvim_win_get_cursor(0)[1]
  local first
  for i = row, 1, -1 do
    if lines[i]:match('^<<<<<<<') then first = i; break end
    if i < row and lines[i]:match('^>>>>>>>') then return end
  end
  if not first then return end
  for i = row, #lines do
    if lines[i]:match('^>>>>>>>') then return { first, i } end
    if i > row and lines[i]:match('^<<<<<<<') then return end
  end
end

function M.take(side)
  if not vim.wo.diff then
    vim.notify('Este atajo requiere una vista diff de resolución de conflictos.', vim.log.levels.INFO)
    return
  end
  local current = vim.api.nvim_get_current_buf()
  local name = vim.api.nvim_buf_get_name(current)
  if buffer_side(name) or name:match('^fugitive://') or not vim.bo.modifiable or vim.bo.readonly then
    vim.notify('Ubicate en el archivo de trabajo donde se resuelve el conflicto.', vim.log.levels.WARN)
    return
  end

  local sources = {}
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buffer = vim.api.nvim_win_get_buf(win)
    if vim.wo[win].diff and buffer ~= current and buffer_side(vim.api.nvim_buf_get_name(buffer)) == side then
      sources[buffer] = true
    end
  end
  local buffers = vim.tbl_keys(sources)
  if #buffers ~= 1 then
    vim.notify('Se necesita un único buffer ' .. side .. ' en el diff de esta pestaña.', vim.log.levels.WARN)
    return
  end
  local ok, err = pcall(vim.cmd.diffget, { args = { tostring(buffers[1]) }, range = conflict_range(current) })
  if not ok then vim.notify(tostring(err), vim.log.levels.WARN) end
end

return M
