-- [[ Setting custom-options ]]

-- adding filetype configuration
vim.filetype.add {
  pattern = {
    ['.*/ansible/.*%.yaml'] = 'yaml.ansible',
    ['.*/ansible/.*%.yml'] = 'yaml.ansible',
    ['.*/playbooks/.*%.yaml'] = 'yaml.ansible',
    ['.*/playbooks/.*%.yml'] = 'yaml.ansible',
    ['.*/roles/.*%.yaml'] = 'yaml.ansible',
    ['.*/roles/.*%.yml'] = 'yaml.ansible',
  },
}

vim.filetype.add {
  pattern = {
    ['.*/chart/.*%.yml'] = 'helm',
    ['.*/chart/.*%.yaml'] = 'helm',
    ['.*/charts/.*%.yml'] = 'helm',
    ['.*/charts/.*%.yaml'] = 'helm',
  },
}

vim.filetype.add {
  extension = {
    zsh = 'sh',
  },
}

-- tab/indent
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.smartindent = true
vim.o.wrap = false

-- vim: ts=2 sts=2 sw=2 et
