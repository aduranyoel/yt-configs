return {
  {
    'kristijanhusak/vim-dadbod-ui',
    lazy = true,
    dependencies = {
      { 'tpope/vim-dadbod', cmd = 'DB' },
      { 'kristijanhusak/vim-dadbod-completion', lazy = true },
    },
    cmd = { 'DBUI', 'DBUIToggle', 'DBUIAddConnection', 'DBUIFindBuffer' },
    keys = {
      { '<Leader>D', '<Cmd>DBUIToggle<CR>', desc = 'Toggle database client' },
      { '<Leader>df', '<Cmd>DBUIFindBuffer<CR>', desc = 'Assign or reveal query connection' },
    },
    config = function()
      -- Homebrew keeps mysql-client outside its usual bin directory.
      if vim.fn.executable('mysql') == 0 then
        for _, prefix in ipairs({ '/opt/homebrew', '/usr/local', '/home/linuxbrew/.linuxbrew' }) do
          local bin = prefix .. '/opt/mysql-client/bin'
          if vim.fn.executable(bin .. '/mysql') == 1 then
            vim.env.PATH = bin .. ':' .. (vim.env.PATH or '')
            break
          end
        end
      end

      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_winwidth = 36
      vim.g.db_ui_execute_on_save = 0
      vim.g.db_ui_auto_execute_table_helpers = 0
      -- Keep Space S for sessions and Space E for revealing the current file.
      vim.g.db_ui_disable_mappings_sql = 1

      local query_filetypes = { sql = true, mysql = true, plsql = true }
      vim.api.nvim_create_autocmd({ 'FileType', 'BufEnter' }, {
        group = vim.api.nvim_create_augroup('IdeDatabaseQueries', { clear = true }),
        callback = function(event)
          if not query_filetypes[vim.bo[event.buf].filetype] or not vim.b[event.buf].dbui_db_key_name then return end
          vim.bo[event.buf].omnifunc = 'vim_dadbod_completion#omni'
          local function map(mode, keys, action, desc)
            vim.keymap.set(mode, keys, action, { buffer = event.buf, remap = true, silent = true, desc = desc })
          end
          map('i', '<C-l>', '<C-x><C-o>', 'Complete database tables and columns')
          map({ 'n', 'x' }, '<Leader>de', '<Plug>(DBUI_ExecuteQuery)', 'Execute query or selection')
          map('n', '<Leader>dw', '<Plug>(DBUI_SaveQuery)', 'Save named database query')
          map('n', '<Leader>dp', '<Plug>(DBUI_EditBindParameters)', 'Edit query parameters')
        end,
      })
    end,
  },
}
