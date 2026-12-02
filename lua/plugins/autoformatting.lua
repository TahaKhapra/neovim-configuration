return {
  {
    'stevearc/conform.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local conform = require 'conform'

      conform.setup {
        formatters_by_ft = {
          lua = { 'stylua' },
          python = { 'ruff_format', 'ruff_organize_imports' },
          javascript = { 'prettier' },
          typescript = { 'prettier' },
          typescriptreact = { 'prettier' },
          astro = { 'prettier' },
          css = { 'prettier' },
          html = { 'prettier' },
          htmldjango = { 'prettier' },
          json = { 'prettier' },
          yaml = { 'prettier' },
          sh = { 'shfmt' },
          tex = { 'tex-fmt' },
          terraform = { 'terraform_fmt' },
        },
        -- formatters = {
        --   ['tex-fmt'] = {
        --     prepend_args = { '--wrap', '0' },
        --   },
        -- },
        format_on_save = {
          lsp_fallback = true,
          async = false,
          timeout_ms = 500,
        },
      }
    end,
  },
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      local lint = require 'lint'

      lint.linters_by_ft = {
        javascript = { 'eslint_d' },
        typescript = { 'eslint_d' },
        typescriptreact = { 'eslint_d' },
        makefile = { 'checkmake' },
      }

      local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = lint_augroup,
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
