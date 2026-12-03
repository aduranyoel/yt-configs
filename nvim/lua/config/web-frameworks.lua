local M = {}

local function dependencies(root)
  local ok, package = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(root .. '/package.json'), '\n'))
  end)
  if not ok or type(package) ~= 'table' then return {} end
  return vim.tbl_extend('keep', package.dependencies or {}, package.devDependencies or {}, package.peerDependencies or {})
end

local function package_root(bufnr, names)
  local path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
  for _, manifest in ipairs(vim.fs.find('package.json', { path = path, upward = true, limit = math.huge })) do
    local root = vim.fs.dirname(manifest)
    local packages = dependencies(root)
    for _, name in ipairs(names) do
      if packages[name] then return root end
    end
  end
end

function M.angular_root(bufnr)
  return vim.fs.root(bufnr, 'angular.json') or package_root(bufnr, { '@angular/core' })
end

function M.setup()
  local ts_root = assert(vim.lsp.config.ts_ls.root_dir)
  vim.lsp.config('ts_ls', {
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'vue' },
    root_dir = function(bufnr, on_dir)
      local root = package_root(bufnr, { 'vue', '@vue/compat', 'next' })
      if root then on_dir(root) else ts_root(bufnr, on_dir) end
    end,
    before_init = function(_, config)
      local root = config.root_dir
      if not root then return end
      local packages = dependencies(root)
      local plugins = vim.deepcopy(config.init_options.plugins or {})
      if packages.vue or packages['@vue/compat'] then
        local location = root
        if not vim.uv.fs_stat(root .. '/node_modules/@vue/typescript-plugin/package.json') then
          location = vim.fn.stdpath('data') .. '/mason/packages/vue-language-server'
        end
        plugins[#plugins + 1] = { name = '@vue/typescript-plugin', location = location, languages = { 'vue' } }
      end
      if packages.next then
        plugins[#plugins + 1] = { name = 'next', location = root, languages = { 'typescript', 'typescriptreact' } }
      end
      config.init_options.plugins = plugins
    end,
  })
  vim.lsp.config('angularls', {
    workspace_required = true,
    root_dir = function(bufnr, on_dir)
      local root = M.angular_root(bufnr)
      if root then on_dir(root) end
    end,
  })
end

return M
