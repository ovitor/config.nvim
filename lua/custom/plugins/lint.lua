local lint = require 'lint'

lint.linters_by_ft = {
  markdown = { 'markdownlint-cli2' },
  terraform = { 'trivy' },
  tf = { 'trivy' },
}
