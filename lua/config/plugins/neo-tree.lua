require('neo-tree').setup({
  source_selector = {
    winbar = true,
    sources = {
      { source = 'filesystem' },
      { source = 'buffers' },
      { source = 'git_status' },
    },
  },

  default_component_configs = {
    modified = {
      symbol = '',
      highlight = 'NeoTreeModified',
    },
    git_status = {
      symbols = {
        added = '+',
        deleted = '󰍴',
        modified = 'M',
        renamed = 'R',
        untracked = 'U',
        ignored = '',
        unstaged = '󰄱',
        staged = '',
        conflict = '',
      },
      align = 'right',
    },
  },

  window = {
    mapping_options = {
      noremap = true,
      nowait = true,
    },
    mappings = {
      ['<Space>'] = { 'toggle_node', nowait = false },
      ['<2-LeftMouse>'] = 'open',
      ['<CR>'] = 'open',
      ['<Esc>'] = 'cancel',
      ['P'] = { 'toggle_preview', config = { use_float = true, use_image_nvim = false } },
      ['<C-f>'] = { 'scroll_preview', config = { direction = -10 } },
      ['<C-b>'] = { 'scroll_preview', config = { direction = 10 } },
      ['l'] = 'focus_preview',
      ['S'] = 'open_split',
      ['s'] = 'open_vsplit',
      ['t'] = 'open_tabnew',
      ['w'] = 'open_with_window_picker',
      ['C'] = 'close_node',
      ['z'] = 'close_all_nodes',
      ['Z'] = 'expand_all_nodes',
      ['R'] = 'refresh',
      ['a'] = { 'add', config = { show_path = 'relative' } },
      ['A'] = 'add_directory',
      ['d'] = 'delete',
      ['r'] = 'rename',
      ['b'] = 'rename_basename',
      ['y'] = 'copy_to_clipboard',
      ['x'] = 'cut_to_clipboard',
      ['p'] = 'paste_from_clipboard',
      ['c'] = 'copy',
      ['m'] = 'move',
      ['e'] = 'toggle_auto_expand_width',
      ['q'] = 'close_window',
      ['?'] = 'show_help',
      ['<'] = 'prev_source',
      ['>'] = 'next_source',
    },
  },

  filesystem = {
    filtered_items = {
      visible = true,
    },
    follow_current_file = {
      enabled = true,
    },
    window = {
      mappings = {
        ['H'] = 'toggle_hidden',
        ['/'] = 'fuzzy_finder',
        ['D'] = 'fuzzy_finder_directory',
        ['#'] = 'fuzzy_sorter',
        ['f'] = 'filter_on_submit',
        ['<C-x>'] = 'clear_filter',
        ['<bs>'] = 'navigate_up',
        ['.'] = 'set_root',
        ['[g'] = 'prev_git_modified',
        [']g'] = 'next_git_modified',
        ['i'] = 'show_file_details',
        ['o'] = { 'show_help', nowait = false, config = { title = 'Order by', prefix_key = 'o' } },
        ['oc'] = { 'order_by_created', nowait = false },
        ['od'] = { 'order_by_diagnostics', nowait = false },
        ['og'] = { 'order_by_git_status', nowait = false },
        ['om'] = { 'order_by_modified', nowait = false },
        ['on'] = { 'order_by_name', nowait = false },
        ['os'] = { 'order_by_size', nowait = false },
        ['ot'] = { 'order_by_type', nowait = false },
      },
    },
  },

  buffers = {
    follow_current_file = {
      enabled = true,
    },
    window = {
      mappings = {
        ['<bs>'] = 'navigate_up',
        ['.'] = 'set_root',
        ['bd'] = 'buffer_delete',
        ['i'] = 'show_file_details',
        ['o'] = { 'show_help', nowait = false, config = { title = 'Order by', prefix_key = 'o' } },
        ['oc'] = { 'order_by_created', nowait = false },
        ['od'] = { 'order_by_diagnostics', nowait = false },
        ['om'] = { 'order_by_modified', nowait = false },
        ['on'] = { 'order_by_name', nowait = false },
        ['os'] = { 'order_by_size', nowait = false },
        ['ot'] = { 'order_by_type', nowait = false },
      },
    },
  },

  git_status = {
    window = {
      mappings = {
        ['A'] = 'git_add_all',
        ['gu'] = 'git_unstage_file',
        ['ga'] = 'git_add_file',
        ['gr'] = 'git_revert_file',
        ['gc'] = 'git_commit',
        ['gp'] = 'git_push',
        ['gg'] = 'git_commit_and_push',
        ['i'] = 'show_file_details',
        ['o'] = { 'show_help', nowait = false, config = { title = 'Order by', prefix_key = 'o' } },
        ['oc'] = { 'order_by_created', nowait = false },
        ['od'] = { 'order_by_diagnostics', nowait = false },
        ['om'] = { 'order_by_modified', nowait = false },
        ['on'] = { 'order_by_name', nowait = false },
        ['os'] = { 'order_by_size', nowait = false },
        ['ot'] = { 'order_by_type', nowait = false },
      },
    },
  },
})

