local PATH_SEPARATOR = package.config:sub(1, 1)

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

local function abrir_pdf(filepath)
  local output
  local is_windows = vim.fn.has('win32') == 1
  if is_windows then
    output = vim.fn.system({ 'cmd', '/c', 'start', '', filepath })
  else
    local opener_executable = 'xdg-open'
    if vim.fn.executable(opener_executable) ~= 1 then
      vim.notify('No se encontró el ejecutable para abrir PDF: ' .. opener_executable, vim.log.levels.ERROR)
      return
    end

    output = vim.fn.system({ opener_executable, filepath })
  end

  if vim.v.shell_error ~= 0 then
    vim.notify('No se pudo abrir el PDF: ' .. output, vim.log.levels.ERROR)
    return
  end

  vim.notify('PDF abierto: ' .. filepath, vim.log.levels.INFO)
end

local function compilar_pdf_de_archivo_actual()
  local extension = vim.fn.expand('%:e')
  if extension ~= 'tex' then
    vim.notify('El archivo actual no es un archivo .tex', vim.log.levels.WARN)
    return
  end

  local compiler_executable = 'latexmk'
  if vim.fn.executable(compiler_executable) ~= 1 then
    vim.notify('No se encontró el ejecutable para compilar PDF: ' .. compiler_executable, vim.log.levels.ERROR)
    return
  end

  local output_directory = get_output_directory()
  local fullpath = vim.fn.expand('%')
  local cmd = string.format(
    '%s -pdf -interaction=nonstopmode -outdir=%s %s',
    compiler_executable,
    vim.fn.shellescape(output_directory),
    vim.fn.shellescape(fullpath)
  )

  vim.notify('Compilando PDF...', vim.log.levels.INFO)
  vim.fn.execute('!' .. cmd)
  vim.notify('Archivo compilado en: ' .. output_directory, vim.log.levels.INFO)
end

local function ver_pdf_de_archivo_actual()
  local extension = vim.fn.expand('%:e')
  if extension ~= 'tex' then
    vim.notify('El archivo actual no es un archivo .tex', vim.log.levels.WARN)
    return
  end

  local output_directory = get_output_directory()
  local filename = vim.fn.expand('%:t:r') .. '.pdf'
  local filepath = path_join(output_directory, filename)
  if vim.fn.filereadable(filepath) ~= 1 then
    vim.notify('No existe el PDF: ' .. filepath, vim.log.levels.ERROR)
    return
  end

  abrir_pdf(filepath)
end

vim.api.nvim_create_user_command('CompilarPdf', compilar_pdf_de_archivo_actual, {})
vim.api.nvim_create_user_command('VerPdf', ver_pdf_de_archivo_actual, {})
