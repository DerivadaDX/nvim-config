local PATH_SEPARATOR = package.config:sub(1, 1) -- Cache the separator at module level

local function path_join(...)
  local result = ''
  for i, part in ipairs({ ... }) do
    if i > 1 then
      result = result .. PATH_SEPARATOR
    end
    result = result .. part
  end

  return result
end

local function get_output_directory()
  local filename = vim.fn.expand('%:t:r')
  local current_dir = vim.fn.fnamemodify(vim.fn.getcwd(), ':p')
  local path = path_join(current_dir, 'latex', filename)
  return path
end

local function compilar_pdf_de_archivo_actual()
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
end

local function ver_pdf_de_archivo_actual()
  local extension = vim.fn.expand('%:e')
  if extension ~= 'tex' then
    print('El archivo actual no es un archivo .tex')
    return
  end

  local browser_executable = 'brave-browser'
  if vim.fn.executable(browser_executable) ~= 1 then
    browser_executable = 'brave'
  end

  local output_directory = get_output_directory()
  local filename = vim.fn.expand('%:t:r') .. '.pdf'
  local filepath = path_join(output_directory, filename)
  local cmd = string.format('%s --incognito %s', browser_executable, vim.fn.shellescape(filepath))

  vim.fn.system(cmd)
  print('PDF abierto en Brave...')
end

vim.api.nvim_create_user_command('CompilarPdf', compilar_pdf_de_archivo_actual, {})
vim.api.nvim_create_user_command('VerPdf', ver_pdf_de_archivo_actual, {})
