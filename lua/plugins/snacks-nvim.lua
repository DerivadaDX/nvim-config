return {
  'folke/snacks.nvim',

  config = function(_, opts)
    require('snacks').setup(opts)

    vim.api.nvim_create_autocmd('User', {
      pattern = 'VeryLazy',
      once = true,
      callback = function()
        local ok, picker = pcall(require, 'snacks.picker')
        if ok then
          vim.ui.select = picker.select
        end
      end,
    })
  end,

  opts = function()
    local options = {
      bigfile = { enabled = true },
      dashboard = {
        enabled = true,
        preset = {
          header = [[
██████╗ ███████╗██████╗ ██╗██╗   ██╗ █████╗ ██████╗  █████╗ ██████╗ ██╗  ██╗
██╔══██╗██╔════╝██╔══██╗██║██║   ██║██╔══██╗██╔══██╗██╔══██╗██╔══██╗╚██╗██╔╝
██║  ██║█████╗  ██████╔╝██║██║   ██║███████║██║  ██║███████║██║  ██║ ╚███╔╝ 
██║  ██║██╔══╝  ██╔══██╗██║╚██╗ ██╔╝██╔══██║██║  ██║██╔══██║██║  ██║ ██╔██╗ 
██████╔╝███████╗██║  ██║██║ ╚████╔╝ ██║  ██║██████╔╝██║  ██║██████╔╝██╔╝ ██╗
╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝  ╚═╝  ╚═╝╚═════╝ ╚═╝  ╚═╝╚═════╝ ╚═╝  ╚═╝]],
        },
      },
      explorer = { enabled = true },
      image = { enabled = false },
      indent = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true },
      picker = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      terminal = { enabled = true },
      words = { enabled = true },
    }

    local is_windows = vim.fn.has('win32') == 1
    if is_windows then
      options.terminal.shell = 'C:\\PROGRA~1\\Git\\bin\\bash.exe'
    end

    return options
  end,
}
