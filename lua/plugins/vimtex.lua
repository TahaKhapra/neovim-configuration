return {
  'lervag/vimtex',
  lazy = false,
  init = function()
    vim.g.maplocalleader = ','
    vim.g.vimtex_view_method = 'skim'
    vim.g.vimtex_view_skim_sync = 1
    vim.g.vimtex_view_skim_activate = 1
    vim.g.vimtex_quickfix_mode = 0
    vim.g.vimtex_quickfix_open_on_warning = 0
    vim.g.vimtex_compiler_latexmk = {
      executable = 'latexmk',
      out_dir = '',
      options = { '-pdf', '-synctex=1', '-interaction=nonstopmode' },
    }
  end,

  -- Remapping ,lc to properly delete these files
  config = function()
    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'tex',
      callback = function()
        vim.keymap.set('n', '<localleader>lc', function()
          local root = vim.b.vimtex.root
          local exts = { '*.aux', '*.fdb_latexmk', '*.fls', '*.log', '*.synctex.gz' }
          for _, ext in ipairs(exts) do
            for _, f in ipairs(vim.fn.glob(root .. '/' .. ext, false, true)) do
              vim.fn.delete(f)
              print('Deleted: ' .. f)
            end
          end
        end, { buffer = true, desc = 'Clean aux files' })
      end,
    })
  end,
}
