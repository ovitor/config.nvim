vim.filetype.add {
  pattern = {
    ['.*/ansible/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/playbooks/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/roles/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/docker%-compose[^/]*%.ya?ml'] = 'yaml.docker-compose',
    ['.*/compose[^/]*%.ya?ml'] = 'yaml.docker-compose',
    ['.*/%.gitlab%-ci%.ya?ml'] = 'yaml.gitlab',
    ['.*/%.gitlab/ci/.*%.ya?ml'] = 'yaml.gitlab',
    ['.*/chart/templates/.*%.ya?ml'] = 'helm',
    ['.*/charts/[^/]+/templates/.*%.ya?ml'] = 'helm',
    ['.*/chart/values[^/]*%.ya?ml'] = 'yaml.helm-values',
    ['.*/charts/[^/]+/values[^/]*%.ya?ml'] = 'yaml.helm-values',
  },
  extension = {
    zsh = 'sh',
  },
}
