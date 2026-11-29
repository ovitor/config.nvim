-- Load user configuration after the upstream modules have initialized.
require 'custom.plugins'

local extra_parsers = { 'terraform', 'gotmpl', 'helm', 'yaml' }
require('nvim-treesitter').install(extra_parsers)
