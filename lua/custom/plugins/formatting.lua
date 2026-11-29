require('conform').setup {
  notify_on_error = true,
  format_on_save = function(bufnr)
    local disabled = { c = true, cpp = true }
    if disabled[vim.bo[bufnr].filetype] then return end
    return { timeout_ms = 500, lsp_format = 'fallback' }
  end,
  formatters_by_ft = {
    lua = { 'stylua' },
    python = { 'black' },
    html = { 'prettier' },
  },
}
