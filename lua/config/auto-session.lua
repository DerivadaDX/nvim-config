require('auto-session').setup {
  enabled = true,
  auto_save = true,
  auto_restore = true,
  auto_restore_last_session = true,
  log_level = "info",
  suppressed_dirs = { "~/", "/" },
}
