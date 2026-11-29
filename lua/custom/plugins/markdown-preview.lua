local source = 'https://github.com/iamcco/markdown-preview.nvim'
local build_running = false

local function report_build_result(result)
  if result.code ~= 0 then
    local output = result.stderr
    if not output or output == '' then output = result.stdout end
    if not output or output == '' then output = 'No output from the build command.' end
    vim.notify('Failed to build markdown-preview.nvim:\n' .. output, vim.log.levels.ERROR)
  else
    vim.notify('markdown-preview.nvim dependencies installed', vim.log.levels.INFO)
  end
end

local function build_app(app_dir, wait_for_result)
  if build_running then
    vim.notify('markdown-preview.nvim build is already running', vim.log.levels.INFO)
    return
  end

  if vim.fn.executable 'npx' ~= 1 then
    vim.notify('Cannot build markdown-preview.nvim: npx is not available in PATH', vim.log.levels.ERROR)
    return
  end

  build_running = true
  local command = { 'npx', '--yes', 'yarn', 'install', '--frozen-lockfile' }

  if wait_for_result then
    local result = vim.system(command, { cwd = app_dir }):wait()
    build_running = false
    report_build_result(result)
    return
  end

  vim.system(command, { cwd = app_dir }, function(result)
    build_running = false
    vim.schedule(function() report_build_result(result) end)
  end)
end

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    local spec = event.data.spec
    if spec.name ~= 'markdown-preview.nvim' or (event.data.kind ~= 'install' and event.data.kind ~= 'update') then return end

    build_app(vim.fs.joinpath(event.data.path, 'app'), true)
  end,
})

vim.pack.add { source }

vim.api.nvim_create_user_command('MarkdownPreviewBuild', function()
  local package_files = vim.api.nvim_get_runtime_file('app/package.json', true)
  for _, package_file in ipairs(package_files) do
    if package_file:match('/markdown%-preview%.nvim/app/package%.json$') then
      build_app(vim.fs.dirname(package_file))
      return
    end
  end

  vim.notify('Cannot find markdown-preview.nvim app/package.json on runtimepath', vim.log.levels.ERROR)
end, { desc = 'Install markdown-preview.nvim dependencies' })

vim.g.mkdp_auto_start = 0
vim.g.mkdp_auto_close = 1
vim.g.mkdp_refresh_slow = 0
vim.g.mkdp_browser = ''

vim.keymap.set('n', '<leader>mp', '<Cmd>MarkdownPreviewToggle<CR>', { desc = 'Toggle markdown preview' })
