return {
  {
    'antosha417/nvim-lsp-file-operations',
    main = 'lsp-file-operations',
    -- Loaded after nvim-tree.setup(), before its first FileType event.
    opts = { auto_save = false },
  },
  {
    'mason-org/mason.nvim',
    cmd = { 'Mason', 'MasonInstall', 'MasonUninstall', 'MasonUninstallAll', 'MasonUpdate', 'MasonLog' },
    opts = { ui = { border = 'rounded' } },
  },
  {
    'neovim/nvim-lspconfig',
    ft = {
      'javascript', 'javascriptreact', 'typescript', 'typescriptreact',
      'html', 'css', 'scss', 'less', 'json', 'jsonc', 'sql', 'mysql',
      'python', 'go', 'gomod', 'gowork', 'gotmpl', 'lua',
      'markdown', 'markdown.mdx', 'sh', 'bash',
      'vue', 'htmlangular',
    },
    dependencies = { 'mason-org/mason.nvim' },
    config = function()
      vim.lsp.config('ts_ls', {
        init_options = {
          preferences = {
            includeInlayParameterNameHints = 'literals',
            includeInlayVariableTypeHints = true,
            includeInlayFunctionLikeReturnTypeHints = true,
          },
        },
      })
      vim.lsp.config('pyright', {
        settings = {
          python = { analysis = { diagnosticMode = 'openFilesOnly', typeCheckingMode = 'basic' } },
        },
      })
      vim.lsp.config('lua_ls', {
        settings = { Lua = { workspace = { checkThirdParty = false } } },
        on_init = function(client)
          local root = client.root_dir or vim.fn.getcwd()
          if vim.uv.fs_realpath(root) ~= vim.uv.fs_realpath(vim.fn.stdpath('config')) then return end
          -- Add Neovim types only for this config, without indexing every plugin.
          client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
            runtime = { version = 'LuaJIT', path = { 'lua/?.lua', 'lua/?/init.lua' } },
            workspace = { library = { vim.env.VIMRUNTIME } },
          })
        end,
      })
      require('config.web-frameworks').setup()
      vim.lsp.enable({
        'ts_ls', 'html', 'cssls', 'jsonls', 'eslint', 'sqls',
        'pyright', 'gopls', 'lua_ls', 'marksman', 'bashls',
        'angularls', 'vue_ls',
      })
    end,
  },
  {
    'stevearc/conform.nvim',
    cmd = 'ConformInfo',
    dependencies = { 'mason-org/mason.nvim' },
    keys = {
      { '<Leader>f', function() require('conform').format({ lsp_format = 'fallback' }) end,
        mode = { 'n', 'x' }, desc = 'Format buffer or selection' },
    },
    opts = {
      formatters_by_ft = {
        javascript = { 'prettier' },
        javascriptreact = { 'prettier' },
        typescript = { 'prettier' },
        typescriptreact = { 'prettier' },
        html = { 'prettier' },
        htmlangular = { 'prettier' },
        vue = { 'prettier' },
        css = { 'prettier' },
        scss = { 'prettier' },
        less = { 'prettier' },
        json = { 'prettier' },
        jsonc = { 'prettier' },
        java = { 'google-java-format' },
        sql = { 'sql_formatter' },
        mysql = { 'sql_formatter' },
        python = { 'ruff_format' },
        go = { 'goimports', 'gofmt', stop_after_first = true },
        lua = { 'stylua' },
        markdown = { 'prettier' },
        ['markdown.mdx'] = { 'prettier' },
        sh = { 'shfmt' },
        bash = { 'shfmt' },
      },
      formatters = {
        prettier = { options = { ft_parsers = { htmlangular = 'angular' } } },
        sql_formatter = {
          append_args = function(_, ctx)
            return vim.bo[ctx.buf].filetype == 'mysql' and { '--language', 'mysql' } or {}
          end,
        },
      },
    },
  },
  {
    'zbirenbaum/copilot.lua',
    cmd = 'Copilot',
    opts = {
      server = { type = 'nodejs' },
      panel = { enabled = false },
      suggestion = {
        auto_trigger = true,
        hide_during_completion = true,
      },
    },
  },
}
