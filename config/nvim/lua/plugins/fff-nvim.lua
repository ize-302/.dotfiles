vim.pack.add({ 'https://github.com/dmtrKovalenko/fff.nvim' })

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    if event.data.updated then
      require('fff.download').download_or_build_binary()
    end
  end,
})

-- the plugin will automatically lazy load
vim.g.fff = {
  lazy_sync = true, -- start syncing only when the picker is open
  debug = {
    enabled = false,
    show_scores = false,
  },
}

vim.keymap.set(
  'n',
  'sf',
  function() require('fff').find_files() end,
  { desc = 'FFFind files' }
)

vim.keymap.set(
  'n',
  'sg',
  function() require('fff').live_grep() end,
  { desc = 'Live fffuzy grep' }
)
