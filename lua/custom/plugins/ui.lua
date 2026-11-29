require('neo-tree').setup {
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
        ['<space>'] = 'none',
        s = 'none',
        o = 'none',
        ['<C-v>'] = 'open_vsplit',
      },
    },
  },
}

vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>', { desc = 'N[e]oTree toggle', silent = true })
