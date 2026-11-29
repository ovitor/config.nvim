return {
  pyright = {},
  terraformls = {
    cmd = {
      'terraform-ls',
      'serve',
      '-log-file=' .. vim.fn.stdpath 'state' .. '/terraform-ls-{{pid}}.log',
    },
  },
  helm_ls = {},
  ansiblels = {},
  dockerls = {},
  gh_actions_ls = {},
  yamlls = {},
}
