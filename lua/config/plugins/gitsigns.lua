local gitsigns = require('gitsigns')

local function get_visual_range()
  local first = vim.fn.line('.')
  local last = vim.fn.line('v')
  return { first, last }
end

gitsigns.setup({
  sign_priority = 6,
  update_debounce = 100,
  max_file_length = 40000,

  signs = {
    add          = { text = '│' },
    change       = { text = '│' },
    delete       = { text = '_' },
    topdelete    = { text = '‾' },
    changedelete = { text = '~' },
  },

  watch_gitdir = {
    interval = 1000,
    follow_files = true
  },

  on_attach = function(bufnr)
    local mapping_settings = { buffer = bufnr }

    vim.keymap.set('n', '<leader>gs', gitsigns.stage_hunk, mapping_settings)
    vim.keymap.set('n', '<leader>gr', gitsigns.reset_hunk, mapping_settings)
    vim.keymap.set('n', '<leader>gu', gitsigns.undo_stage_hunk, mapping_settings)
    vim.keymap.set('n', '<leader>gb', gitsigns.blame_line, mapping_settings)
    vim.keymap.set('n', '<leader>gd', gitsigns.diffthis, mapping_settings)
    vim.keymap.set('v', '<leader>gs', function() gitsigns.stage_hunk(get_visual_range()) end, mapping_settings)
    vim.keymap.set('v', '<leader>gr', function() gitsigns.reset_hunk(get_visual_range()) end, mapping_settings)
  end,
})

