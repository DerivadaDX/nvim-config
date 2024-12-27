require('auto-session').setup({
  enabled = true,
  auto_save = false,
  auto_restore = false,
  auto_restore_last_session = false,
  log_level = 'info',
  suppressed_dirs = { '~/', '/' },
})

