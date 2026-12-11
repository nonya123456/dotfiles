-- Autoformat
return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format({ async = true, lsp_format = 'fallback' })
      end,
      mode = '',
      desc = '[F]ormat buffer',
    },
  },
  ---@module 'conform'
  ---@type conform.setupOpts
  opts = {
    notify_on_error = false,
    format_on_save = {
      timeout_ms = 500,
      lsp_format = 'fallback',
    },
    formatters = {
      gdscript_formatter = {
        command = 'gdscript-formatter',
        args = { '--reorder-code' },
        stdin = true,
      },
    },
    formatters_by_ft = {
      lua = { 'stylua' },
      ruby = { 'rubyfmt' },
      cmake = { 'cmake_format' },
      gdscript = { 'gdscript_formatter' },
      odin = { 'odinfmt', 'trim_newlines' },
      toml = { 'taplo' },
      json = { 'jq' },
    },
  },
}
