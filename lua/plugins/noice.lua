vim.pack.add {
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/folke/noice.nvim',
}

require('noice').setup {
  presets = { bottom_search = true },
  -- Blink provides the completion menu.
  popupmenu = { enabled = false },
  lsp = {
    signature = { enabled = false },
    message = { enabled = false },
    progress = {
      -- Show the message even when the server reports no percentage
      -- (e.g. rust-analyzer's "Fetching" while cargo waits on a lock).
      format = {
        '{data.progress.message} ',
        '({data.progress.percentage}%) ',
        { '{spinner} ', hl_group = 'NoiceLspProgressSpinner' },
        { '{data.progress.title} ', hl_group = 'NoiceLspProgressTitle' },
        { '{data.progress.client} ', hl_group = 'NoiceLspProgressClient' },
      },
    },
  },
  status = { progress = { event = 'lsp', kind = 'progress' } },
  routes = {
    -- Keep progress available to lualine without showing a popup.
    { filter = { event = 'lsp', kind = 'progress' }, opts = { skip = true } },
  },
}
