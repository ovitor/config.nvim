# Personal customizations

Upstream configuration lives in `lua/kickstart/`. User-specific behavior
belongs in `lua/custom/` so future upstream merges have fewer overlapping edits.

## Load order

`init.lua` loads `custom.options` and `custom.filetypes` before plugins. It loads
`custom.init` after upstream plugin modules. Custom plugin modules are explicitly
required in `lua/custom/plugins/init.lua`; keep their order there when one
depends on another.

The small upstream integration points are:

- `lua/plugins.lua` enables the optional modules used by this configuration.
- `lua/kickstart/plugins/lspconfig.lua` merges `custom.lsp-servers` before
  Mason's installer is configured.
- `lua/kickstart/plugins/tokyonight.lua` selects the personal colorscheme.

## Updating from upstream

```sh
git fetch upstream
git switch -c update/kickstart-YYYY-MM-DD
git merge upstream/master
```

Review those integration points and validate the custom modules before merging
the update into `master`. Test Neovim with an isolated `NVIM_APPNAME` when a
change installs or updates plugins.

`nvim-pack-lock.json` is intentionally tracked in this fork. Update it after
validating plugin changes. The legacy `lazy-lock.json` remains ignored.
