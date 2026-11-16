return {
  'folke/snacks.nvim',

  config = function(_, opts)
    require('snacks').setup(opts)

    if vim.g.is_windows then
      local terminal = require('snacks.terminal')
      local terminal_id = terminal.tid
      terminal.tid = function(cmd, terminal_opts)
        local cwd = (terminal_opts and terminal_opts.cwd) or vim.fn.getcwd(0)
        -- Relative and absolute paths must identify the same Windows terminal.
        local normalized_opts = vim.tbl_extend('force', terminal_opts or {}, {
          cwd = vim.fs.normalize(vim.fn.fnamemodify(cwd, ':p')),
        })
        return terminal_id(cmd, normalized_opts)
      end
    end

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

    if vim.g.is_windows then
      local shell = 'pwsh'
      if vim.fn.executable(shell) == 0 then
        -- Microsoft Store aliases can launch through vim.system but not jobstart.
        local ok, result = pcall(function()
          return vim
            .system({ shell, '-NoLogo', '-NoProfile', '-Command', 'Join-Path $PSHOME pwsh.exe' }, { text = true })
            :wait(10000)
        end)
        if ok and result.code == 0 then
          local executable = vim.trim(result.stdout)
          if vim.fn.executable(executable) == 1 then
            shell = executable
          end
        end
      end
      options.terminal.shell = { shell, '-NoLogo' }
    end

    return options
  end,
}
