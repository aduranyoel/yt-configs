local restore_on_start = false

local function detach_tmux()
  if vim.fn.executable('tmux') ~= 1 or not vim.env.TMUX or vim.env.TMUX == '' then
    vim.notify('Abrí Neovim dentro de tmux para desconectar la sesión.', vim.log.levels.INFO)
    return
  end
  local result = vim.system({ 'tmux', 'detach-client' }, { text = true }):wait(2000)
  if result.code ~= 0 then
    local message = vim.trim(result.stderr or '')
    vim.notify(message ~= '' and message or 'No se pudo desconectar de tmux.', vim.log.levels.ERROR)
  end
end

return {
  {
    'folke/persistence.nvim',
    event = 'VimEnter',
    init = function()
      local args = vim.fn.argv()
      restore_on_start = #args == 0 or (#args == 1 and vim.fn.isdirectory(args[1]) == 1)
    end,
    -- Remember an intentionally empty workspace after Space ba as well.
    opts = { need = 0, branch = true },
    config = function(_, opts)
      -- Scripts and headless checks must not overwrite interactive sessions.
      if #vim.api.nvim_list_uis() == 0 then return end
      vim.opt.sessionoptions = { 'buffers', 'curdir', 'folds', 'tabpages', 'winsize' }
      local persistence = require('persistence')
      persistence.setup(opts)
      vim.api.nvim_create_autocmd('User', {
        group = vim.api.nvim_create_augroup('IdeSessionArguments', { clear = true }),
        pattern = 'PersistenceSavePre',
        callback = function()
          -- :mksession also saves CLI arguments, including files closed with :bd.
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            vim.api.nvim_win_call(win, function()
              for index = vim.fn.argc() - 1, 0, -1 do
                local argument = vim.fn.argv(index)
                if type(argument) == 'string' and vim.fn.buflisted(vim.fn.bufnr(argument)) == 0 then
                  vim.cmd((index + 1) .. 'argdelete')
                end
              end
            end)
          end
        end,
      })
      if restore_on_start then
        vim.schedule(function()
          local name = vim.api.nvim_buf_get_name(0)
          local empty = name == '' or vim.fn.isdirectory(name) == 1 or vim.bo.filetype == 'NvimTree'
          if empty and not vim.bo.modified and vim.v.this_session == '' then
            persistence.load()
          end
        end)
      end
    end,
    keys = {
      { '<Leader>Sr', function() require('persistence').load() end, desc = 'Restore project session' },
      { '<Leader>Sl', function() require('persistence').load({ last = true }) end, desc = 'Restore last session' },
      { '<Leader>Ss', function()
        require('telescope')
        require('persistence').select()
      end, desc = 'Select saved session' },
      { '<Leader>Sd', function() require('persistence').stop() end, desc = 'Stop saving this session' },
      { '<Leader>td', detach_tmux, desc = 'Detach tmux and keep Neovim running' },
    },
  },
}
