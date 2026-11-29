local source = 'https://github.com/iamcco/markdown-preview.nvim'

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    local spec = event.data.spec
    if spec.name ~= 'markdown-preview.nvim' or (event.data.kind ~= 'install' and event.data.kind ~= 'update') then return end

    vim.system({ 'npx', '--yes', 'yarn', 'install' }, { cwd = event.data.path .. '/app' }, function(result)
      if result.code ~= 0 then
        vim.notify('Failed to build markdown-preview.nvim:\n' .. (result.stderr or ''), vim.log.levels.ERROR)
      end
    end)
  end,
})

vim.pack.add { source }

vim.g.mkdp_auto_start = 0
vim.g.mkdp_auto_close = 1
vim.g.mkdp_refresh_slow = 0
vim.g.mkdp_browser = ''

vim.keymap.set('n', '<leader>mp', '<Cmd>MarkdownPreviewToggle<CR>', { desc = 'Toggle markdown preview' })
