return {
  {
    'navarasu/onedark.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      require('onedark').setup({ style = 'dark' })
      require('onedark').load()
    end,
  },
  {
    'akinsho/bufferline.nvim',
    cond = false, -- Set to true to restore the buffer bar; keep it installed.
    event = { 'BufReadPost', 'BufNewFile' },
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        mode = 'buffers',
        close_command = 'bdelete %d',
        right_mouse_command = false,
        buffer_close_icon = '×',
        show_buffer_close_icons = true,
        show_close_icon = false,
        always_show_bufferline = true,
        numbers = 'buffer_id',
        separator_style = 'slant',
        offsets = {
          {
            filetype = 'NvimTree',
            text = 'NvimTree',
            text_align = 'center',
            highlight = 'StatusLine',
            separator = true,
          },
        },
      },
    },
  },
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    cmd = { 'NvimTreeOpen', 'NvimTreeToggle', 'NvimTreeFindFile', 'NvimTreeFindFileToggle', 'NvimTreeFocus' },
    keys = {
      { '<Leader>e', '<Cmd>NvimTreeToggle<CR>', desc = 'Toggle file tree' },
      { '<Leader>E', '<Cmd>NvimTreeFindFile<CR>', desc = 'Reveal current file' },
    },
    init = function()
      vim.api.nvim_create_autocmd('BufEnter', {
        group = vim.api.nvim_create_augroup('IdeDirectory', { clear = true }),
        nested = true,
        callback = function(event)
          local path = vim.api.nvim_buf_get_name(event.buf)
          if vim.fn.isdirectory(path) == 1 then
            local tree = require('nvim-tree.api').tree
            vim.cmd.lcd({ args = { path }, magic = { file = false, bar = false } })
            tree.open({ path = path })
          end
        end,
      })
    end,
    config = function()
      vim.api.nvim_del_augroup_by_name('IdeDirectory')
      local filtered = {
        ['.git'] = true,
        ['.gradle'] = true,
        ['.next'] = true,
        build = true,
        coverage = true,
        dist = true,
        node_modules = true,
        target = true,
      }
      local width_file = vim.fn.stdpath('state') .. '/nvim-tree-width'
      local readable, stored = pcall(vim.fn.readfile, width_file)
      local width = readable and tonumber(stored[1]) or nil
      if not width or width < 1 or width == math.huge or width % 1 ~= 0 then width = 32 end
      width = math.min(width, math.max(1, vim.o.columns - 1))

      require('nvim-tree').setup({
        disable_netrw = true,
        hijack_netrw = false,
        view = { width = width },
        git = { enable = false },
        filters = {
          custom = function(path) return filtered[vim.fs.basename(path)] == true end,
        },
        actions = { open_file = { quit_on_open = false } },
      })
      local api = require('nvim-tree.api')
      api.events.subscribe(api.events.Event.Resize, function(size)
        if size == width then return end
        width = size
        local saved, err = pcall(function()
          vim.fn.mkdir(vim.fn.stdpath('state'), 'p')
          vim.fn.writefile({ tostring(width) }, width_file)
        end)
        if not saved then vim.notify('No se pudo guardar el ancho del explorador: ' .. tostring(err), vim.log.levels.WARN) end
      end)
      vim.api.nvim_create_autocmd({ 'WinResized', 'VimLeavePre' }, {
        group = vim.api.nvim_create_augroup('IdeTreeWidth', { clear = true }),
        callback = function()
          local win = api.tree.winid()
          if win and vim.api.nvim_win_is_valid(win) then
            local size = vim.api.nvim_win_get_width(win)
            -- A tree that is the only full-width window is not a resized sidebar.
            if size < vim.o.columns and size ~= width then api.tree.resize({ absolute = size }) end
          end
        end,
      })
      require('lazy').load({ plugins = { 'nvim-lsp-file-operations' } })
    end,
  },
}
