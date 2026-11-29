vim.filetype.add {
  pattern = {
    ['.*/ansible/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/playbooks/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/roles/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/chart/.*%.ya?ml'] = 'helm',
    ['.*/charts/.*%.ya?ml'] = 'helm',
  },
  extension = {
    zsh = 'sh',
  },
}
