local function get_output_directory()
  local filename = vim.fn.expand('%:t:r')
  local path = vim.fn.fnamemodify(vim.fn.getcwd(), ':p') .. 'latex\\' .. filename
  return path
end

vim.api.nvim_create_user_command('CompilarPdf', function()
  local extension = vim.fn.expand('%:e')
  if extension ~= 'tex' then
    print('El archivo actual no es un archivo .tex')
    return
  end

  local output_directory = get_output_directory()
  local fullpath = vim.fn.expand('%')
  local cmd = string.format(
    'latexmk -pdf -interaction=nonstopmode -outdir=%s %s',
     vim.fn.shellescape(output_directory),
    vim.fn.shellescape(fullpath)
  )
  vim.fn.execute('!' .. cmd)
  print('Archivo compilado en: ' .. output_directory)
end, {})

vim.api.nvim_create_user_command('VerPdf', function()
  local extension = vim.fn.expand('%:e')
  if extension ~= 'tex' then
    print('El archivo actual no es un archivo .tex')
    return
  end

  local filename = vim.fn.expand('%:t:r')
  local filepath = get_output_directory() .. '\\' .. filename .. '.pdf'
  local cmd = string.format('brave --incognito %s', vim.fn.shellescape(filepath))
  vim.fn.execute('!' .. cmd)
end, {})

